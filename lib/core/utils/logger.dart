import 'package:logger/logger.dart';
import 'package:virtual_try_on/core/config/firebase_config.dart';

class AppLogger {
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
  );

  static void info(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.i(message);
  }

  static void debug(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.d(message);
  }

  static void warning(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.w(message, error: error, stackTrace: stackTrace);
  }

  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
    FirebaseConfig.recordException(error ?? message, stackTrace ?? StackTrace.current);
  }

  static void wtf(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.wtf(message, error: error, stackTrace: stackTrace);
    FirebaseConfig.recordException(error ?? message, stackTrace ?? StackTrace.current);
  }

  static void logApiCall({
    required String endpoint,
    required String method,
    dynamic requestBody,
    dynamic responseBody,
    required int statusCode,
  }) {
    _logger.i(
      '''
API Call:
Method: $method
Endpoint: $endpoint
Status: $statusCode
Request: $requestBody
Response: $responseBody
''',
    );
  }

  static void logException(
    Object exception,
    StackTrace stackTrace, {
    String? reason,
  }) {
    _logger.e(
      'Exception: $exception',
      error: exception,
      stackTrace: stackTrace,
    );
    FirebaseConfig.recordException(exception, stackTrace, reason: reason);
  }
}
