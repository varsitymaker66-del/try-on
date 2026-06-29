import 'dart:io';
import 'package:image/image.dart' as img;
import 'package:virtual_try_on/core/constants/app_constants.dart';

class ImageUtils {
  static Future<bool> isValidImage(File imageFile) async {
    try {
      final bytes = await imageFile.readAsBytes();
      if (bytes.length > AppConstants.maxImageSize) {
        return false;
      }

      final image = img.decodeImage(bytes);
      if (image == null) {
        return false;
      }

      if (image.width < AppConstants.minImageDimension ||
          image.height < AppConstants.minImageDimension ||
          image.width > AppConstants.maxImageDimension ||
          image.height > AppConstants.maxImageDimension) {
        return false;
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<File?> compressImage(File imageFile) async {
    try {
      final bytes = await imageFile.readAsBytes();
      final image = img.decodeImage(bytes);

      if (image == null) return null;

      // Resize image if needed
      img.Image? resized = image;
      if (image.width > AppConstants.maxImageDimension ||
          image.height > AppConstants.maxImageDimension) {
        resized = img.copyResize(
          image,
          width: AppConstants.maxImageDimension.toInt(),
          height: AppConstants.maxImageDimension.toInt(),
        );
      }

      // Compress image
      final compressed = img.encodeJpg(resized, quality: 85);

      final tempFile = File(imageFile.path);
      await tempFile.writeAsBytes(compressed);

      return tempFile;
    } catch (e) {
      return null;
    }
  }

  static String getImageExtension(File imageFile) {
    final path = imageFile.path.toLowerCase();
    if (path.endsWith('.jpg') || path.endsWith('.jpeg')) {
      return 'jpg';
    } else if (path.endsWith('.png')) {
      return 'png';
    } else if (path.endsWith('.gif')) {
      return 'gif';
    } else if (path.endsWith('.webp')) {
      return 'webp';
    }
    return 'jpg';
  }

  static Future<Size?> getImageDimensions(File imageFile) async {
    try {
      final bytes = await imageFile.readAsBytes();
      final image = img.decodeImage(bytes);
      if (image == null) return null;

      return Size(image.width.toDouble(), image.height.toDouble());
    } catch (e) {
      return null;
    }
  }

  static String formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(2)} KB';
    } else if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    } else {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
  }
}

class Size {
  final double width;
  final double height;

  Size(this.width, this.height);
}
