import 'package:speakora/core/utils/time_utils.dart';

class Helpers {
  static String formatDate(DateTime date) {
    return TimeUtils.formatDate(date);
  }

  static String formatTime(DateTime time) {
    return TimeUtils.formatTime(time);
  }

  static String formatDateTime(DateTime datetime) {
    return TimeUtils.formatDateTime(datetime);
  }

  static String formatDuration(Duration duration) {
    return TimeUtils.formatDuration(duration);
  }

  static int calculateLevel(int xp) {
    int level = 1;
    int totalXp = 0;
    while (totalXp <= xp) {
      totalXp += 100 * level;
      level++;
    }
    return level - 1;
  }

  static int xpForNextLevel(int currentLevel) {
    return currentLevel * 100;
  }

  static int progressToNextLevel(int xp, int currentLevel) {
    int xpForCurrent = 0;
    for (int i = 1; i < currentLevel; i++) {
      xpForCurrent += i * 100;
    }
    int xpForNext = xpForCurrent + (currentLevel * 100);
    return ((xp - xpForCurrent) / (xpForNext - xpForCurrent) * 100).toInt();
  }

  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  static String getPhilippinesGreeting() {
    return TimeUtils.getPhilippinesGreeting();
  }
}
