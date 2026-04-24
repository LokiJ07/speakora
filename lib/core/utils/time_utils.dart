import 'package:intl/intl.dart';

class TimeUtils {
  static const String philippinesTimeZone = 'Asia/Manila';

  static DateTime get nowInPhilippines {
    final now = DateTime.now();
    return now.toUtc().add(const Duration(hours: 8));
  }

  static String formatDate(DateTime date, {String pattern = 'MMM dd, yyyy'}) {
    final phDate = _convertToPhilippinesTime(date);
    final formatter = DateFormat(pattern);
    return formatter.format(phDate);
  }

  static String formatTime(DateTime time, {String pattern = 'hh:mm a'}) {
    final phTime = _convertToPhilippinesTime(time);
    final formatter = DateFormat(pattern);
    return formatter.format(phTime);
  }

  static String formatDateTime(DateTime datetime,
      {String pattern = 'MMM dd, yyyy - hh:mm a'}) {
    final phDateTime = _convertToPhilippinesTime(datetime);
    final formatter = DateFormat(pattern);
    return formatter.format(phDateTime);
  }

  static String getPhilippinesDayOfWeek(DateTime date) {
    final phDate = _convertToPhilippinesTime(date);
    switch (phDate.weekday) {
      case 1:
        return 'Monday';
      case 2:
        return 'Tuesday';
      case 3:
        return 'Wednesday';
      case 4:
        return 'Thursday';
      case 5:
        return 'Friday';
      case 6:
        return 'Saturday';
      case 7:
        return 'Sunday';
      default:
        return '';
    }
  }

  static bool isToday(DateTime date) {
    final phNow = nowInPhilippines;
    final phDate = _convertToPhilippinesTime(date);
    return phNow.year == phDate.year &&
        phNow.month == phDate.month &&
        phNow.day == phDate.day;
  }

  static bool isConsecutiveDay(DateTime lastActive, DateTime current) {
    final phLast = _convertToPhilippinesTime(lastActive);
    final phCurrent = _convertToPhilippinesTime(current);
    final difference = phCurrent.difference(phLast).inDays;
    return difference == 1;
  }

  static int daysSinceLastActive(DateTime lastActive) {
    final phLast = _convertToPhilippinesTime(lastActive);
    final phNow = nowInPhilippines;
    return phNow.difference(phLast).inDays;
  }

  static DateTime _convertToPhilippinesTime(DateTime date) {
    if (date.isUtc) {
      return date.add(const Duration(hours: 8));
    }
    final utcTime = date.toUtc();
    return utcTime.add(const Duration(hours: 8));
  }

  static String getPhilippinesDateString() {
    final now = nowInPhilippines;
    return formatDate(now);
  }

  static String getPhilippinesTimeString() {
    final now = nowInPhilippines;
    return formatTime(now);
  }

  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '$hours hr ${minutes} min';
    } else if (minutes > 0) {
      return '$minutes min ${seconds} sec';
    } else {
      return '${seconds} sec';
    }
  }

  static String getPhilippinesGreeting() {
    final hour = nowInPhilippines.hour;
    if (hour >= 5 && hour < 12) {
      return 'Good Morning';
    } else if (hour >= 12 && hour < 18) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }
}
