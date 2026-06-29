# Virtual Try-On API Integration Guide

## Overview

This document describes the API integration layer for the Virtual Try-On application, including Virtual Try-On AI endpoints, authentication, error handling, and best practices.

## AI Virtual Try-On API Integration

### Supported AI Providers

1. **FASHN AI** (Recommended)
   - High-quality virtual try-ons
   - Fast processing (15-30 seconds)
   - Pricing: $0.05-0.10 per try-on
   - Website: https://fashn.ai

2. **Kling AI**
   - Advanced cloth simulation
   - Processing time: 20-40 seconds
   - Pricing: $0.08-0.15 per try-on

3. **CatVTON**
   - Open-source solution
   - Self-hosted option available
   - Lower latency

4. **IDM-VTON**
   - Professional-grade results
   - Higher processing time
   - Enterprise pricing

### FASHN AI Integration Example

#### 1. API Endpoint
```
POST https://api.fashn.ai/v1/virtual-try-on
```

#### 2. Request Format
```json
{
  "image_url": "https://storage.googleapis.com/user-image.jpg",
  "garment_url": "https://storage.googleapis.com/garment-image.jpg",
  "garment_description": "Blue casual jacket",
  "model_type": "realistic"
}
```

#### 3. Response Format
```json
{
  "status": "success",
  "result": {
    "image_url": "https://result-cdn.fashn.ai/result-123.jpg",
    "process_time": 25,
    "confidence": 0.95
  },
  "request_id": "req-123-abc"
}
```

#### 4. Flutter Implementation
```dart
class VirtualTryOnService {
  final Dio _dio;
  final String _fashnApiKey = 'your-api-key';

  Future<String> generateTryOn({
    required String userImageUrl,
    required String garmentImageUrl,
    required String garmentDescription,
  }) async {
    try {
      final response = await _dio.post(
        'https://api.fashn.ai/v1/virtual-try-on',
        options: Options(
          headers: {
            'Authorization': 'Bearer $_fashnApiKey',
            'Content-Type': 'application/json',
          },
        ),
        data: {
          'image_url': userImageUrl,
          'garment_url': garmentImageUrl,
          'garment_description': garmentDescription,
          'model_type': 'realistic',
        },
      );

      if (response.statusCode == 200) {
        return response.data['result']['image_url'];
      } else {
        throw ApiException('Try-on generation failed');
      }
    } catch (e) {
      throw ApiException('API call failed: $e');
    }
  }
}
```

## Authentication Flow

### 1. User Registration
```
POST /auth/register
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "secure_password",
  "full_name": "John Doe"
}

Response: 201 Created
{
  "user_id": "usr_123",
  "access_token": "jwt_token",
  "expires_in": 3600
}
```

### 2. User Login
```
POST /auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "secure_password"
}

Response: 200 OK
{
  "user_id": "usr_123",
  "access_token": "jwt_token",
  "refresh_token": "refresh_token",
  "expires_in": 3600
}
```

### 3. Token Refresh
```
POST /auth/refresh
Content-Type: application/json
Authorization: Bearer refresh_token

Response: 200 OK
{
  "access_token": "new_jwt_token",
  "expires_in": 3600
}
```

## Image Upload API

### Multipart Upload
```
POST /v1/images/upload
Content-Type: multipart/form-data
Authorization: Bearer {access_token}

image: {binary_file}
image_type: user_photo|garment

Response: 201 Created
{
  "image_id": "img_123",
  "url": "https://cdn.virtualtry-on.com/images/img_123.jpg",
  "size": 2048576,
  "dimensions": {
    "width": 1024,
    "height": 1536
  }
}
```

### Chunked Upload (for large files)
```dart
Future<String> uploadLargeImage(File imageFile) async {
  const chunkSize = 5 * 1024 * 1024; // 5MB chunks
  final fileSize = imageFile.lengthSync();
  final totalChunks = (fileSize / chunkSize).ceil();

  String? uploadId;

  for (int i = 0; i < totalChunks; i++) {
    final start = i * chunkSize;
    final end = min(start + chunkSize, fileSize);
    final bytes = imageFile.readAsBytesSync().sublist(start, end);

    final formData = FormData.fromMap({
      'chunk': MultipartFile.fromBytes(bytes),
      'chunk_index': i,
      'total_chunks': totalChunks,
      'upload_id': uploadId ?? '',
    });

    final response = await _dio.post(
      'https://api.virtualtry-on.com/v1/images/upload-chunk',
      data: formData,
    );

    uploadId = response.data['upload_id'];
  }

  return uploadId!;
}
```

## Virtual Try-On Workflow

### 1. Upload User Image
```dart
final userImageUrl = await uploadImage(userPhotoFile, 'user_photo');
```

### 2. Select Garment (from catalog)
```dart
final garment = await fetchGarment(garmentId);
```

### 3. Generate Try-On
```dart
final resultImageUrl = await generateTryOn(
  userImageUrl: userImageUrl,
  garmentImageUrl: garment.imageUrl,
  garmentDescription: garment.name,
);
```

### 4. Save to Firestore
```dart
await FirebaseFirestore.instance
    .collection('try_on_history')
    .add({
  'userId': userId,
  'originalImageUrl': userImageUrl,
  'garmentImageUrl': garment.imageUrl,
  'generatedImageUrl': resultImageUrl,
  'createdAt': Timestamp.now(),
  'category': garment.category,
  'garmentName': garment.name,
  'status': 'completed',
});
```

## Error Handling

### API Exception Class
```dart
class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic originalException;

  ApiException(
    this.message, {
    this.statusCode,
    this.originalException,
  });

  @override
  String toString() => 'ApiException: $message (Code: $statusCode)';
}
```

### Retry Logic with Exponential Backoff
```dart
Future<T> retryWithBackoff<T>(
  Future<T> Function() operation, {
  int maxRetries = 3,
  Duration initialDelay = const Duration(seconds: 1),
}) async {
  Duration delay = initialDelay;

  for (int i = 0; i < maxRetries; i++) {
    try {
      return await operation();
    } catch (e) {
      if (i == maxRetries - 1) rethrow;
      await Future.delayed(delay);
      delay *= 2;
    }
  }

  throw Exception('Operation failed after $maxRetries retries');
}
```

## Rate Limiting

### Free Plan: 5 try-ons per day
```dart
Future<bool> checkRateLimit(String userId) async {
  final today = DateTime.now();
  final startOfDay = DateTime(today.year, today.month, today.day);

  final snapshot = await FirebaseFirestore.instance
      .collection('try_on_history')
      .where('userId', isEqualTo: userId)
      .where('createdAt',
          isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
      .get();

  return snapshot.docs.length < 5; // Free plan limit
}
```

### Premium Plan: Unlimited
```dart
Future<bool> checkRateLimitPremium(String userId) async {
  final user = await getUserProfile(userId);
  return user.subscriptionPlan == 'premium';
}
```

## WebSocket Integration (Optional)

For real-time try-on status updates:

```dart
class TryOnStreamService {
  late WebChannel _channel;

  Future<void> connectToStream(String userId, String requestId) async {
    _channel = WebChannel(
      'wss://api.virtualtry-on.com/ws/try-on/$requestId',
      onOpen: () => print('Connected'),
      onMessage: (message) {
        final data = jsonDecode(message);
        handleStatusUpdate(data);
      },
      onClose: () => print('Disconnected'),
    );

    _channel.connect();
  }

  void handleStatusUpdate(Map<String, dynamic> data) {
    switch (data['status']) {
      case 'processing':
        updateProgressUI(data['progress'] as double);
        break;
      case 'completed':
        displayResultImage(data['image_url'] as String);
        break;
      case 'failed':
        showErrorMessage(data['error'] as String);
        break;
    }
  }

  void disconnect() {
    _channel.close();
  }
}
```

## Caching Strategy

### Image Caching
```dart
final imageCache = CachedNetworkImage(
  imageUrl: imageUrl,
  placeholder: (context, url) => ShimmerLoading(),
  errorWidget: (context, url, error) => Icon(Icons.error),
  cacheManager: CustomCacheManager.instance,
);
```

### API Response Caching
```dart
class CachedApiClient {
  final Map<String, CachedResponse> _cache = {};

  Future<T> getCached<T>(
    String key,
    Future<T> Function() fetcher, {
    Duration cacheDuration = const Duration(hours: 1),
  }) async {
    if (_cache.containsKey(key)) {
      final cached = _cache[key]!;
      if (DateTime.now().difference(cached.timestamp) < cacheDuration) {
        return cached.data as T;
      }
    }

    final data = await fetcher();
    _cache[key] = CachedResponse(data, DateTime.now());
    return data;
  }
}

class CachedResponse {
  final dynamic data;
  final DateTime timestamp;

  CachedResponse(this.data, this.timestamp);
}
```

## API Versioning

### Header-based Versioning
```dart
const Map<String, String> apiHeaders = {
  'Accept': 'application/json',
  'Content-Type': 'application/json',
  'API-Version': 'v1',
  'User-Agent': 'VirtualTryOn/1.0.0',
};
```

## Testing API Endpoints

### Mock API Service
```dart
class MockVirtualTryOnService implements VirtualTryOnService {
  @override
  Future<String> generateTryOn({
    required String userImageUrl,
    required String garmentImageUrl,
    required String garmentDescription,
  }) async {
    // Simulate API delay
    await Future.delayed(Duration(seconds: 2));
    return 'https://mock-cdn.example.com/result.jpg';
  }
}
```

### Unit Tests
```dart
test('Virtual try-on generation succeeds', () async {
  final service = MockVirtualTryOnService();
  final result = await service.generateTryOn(
    userImageUrl: 'user.jpg',
    garmentImageUrl: 'garment.jpg',
    garmentDescription: 'Jacket',
  );

  expect(result, isNotEmpty);
});
```

## Security Best Practices

1. **API Key Management**
   - Store API keys in environment variables
   - Never commit keys to version control
   - Rotate keys regularly

2. **HTTPS Enforcement**
   - Use HTTPS for all API calls
   - Implement certificate pinning

3. **Input Validation**
   - Validate image dimensions
   - Validate image size
   - Sanitize user inputs

4. **Rate Limiting**
   - Implement per-user rate limits
   - Use exponential backoff for retries

5. **Error Handling**
   - Never expose sensitive data in errors
   - Log errors securely
   - Implement graceful degradation

---

For API documentation updates, refer to the specific AI provider's documentation.
