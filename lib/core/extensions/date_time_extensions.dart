import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  String toFormattedString() {
    return DateFormat('MMM dd, yyyy').format(this);
  }

  String toFormattedTimeString() {
    return DateFormat('hh:mm a').format(this);
  }

  String toFormattedDateTimeString() {
    return DateFormat('MMM dd, yyyy • hh:mm a').format(this);
  }

  String toIso8601StringWithZ() {
    return toIso8601String().replaceFirst(RegExp(r'\+00:00$'), 'Z');
  }

  bool isToday() {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool isYesterday() {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  bool isThisMonth() {
    final now = DateTime.now();
    return year == now.year && month == now.month;
  }

  bool isThisYear() {
    return year == DateTime.now().year;
  }

  String getTimeAgo() {
    final now = DateTime.now();
    final duration = now.difference(this);

    if (duration.inSeconds < 60) {
      return 'Just now';
    } else if (duration.inMinutes < 60) {
      final minutes = duration.inMinutes;
      return '$minutes minute${minutes > 1 ? 's' : ''} ago';
    } else if (duration.inHours < 24) {
      final hours = duration.inHours;
      return '$hours hour${hours > 1 ? 's' : ''} ago';
    } else if (duration.inDays < 7) {
      final days = duration.inDays;
      return '$days day${days > 1 ? 's' : ''} ago';
    } else if (duration.inDays < 30) {
      final weeks = (duration.inDays / 7).floor();
      return '$weeks week${weeks > 1 ? 's' : ''} ago';
    } else if (duration.inDays < 365) {
      final months = (duration.inDays / 30).floor();
      return '$months month${months > 1 ? 's' : ''} ago';
    } else {
      final years = (duration.inDays / 365).floor();
      return '$years year${years > 1 ? 's' : ''} ago';
    }
  }
}
