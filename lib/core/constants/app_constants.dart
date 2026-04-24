class AppConstants {
  static const String appName = 'Speakora';
  static const String appVersion = '1.0.0';

  // Timezone settings
  static const String timezone = 'Asia/Manila';
  static const int timezoneOffsetHours = 8;

  // Storage keys
  static const String userBox = 'user_box';
  static const String settingsBox = 'settings_box';
  static const String analyticsBox = 'analytics_box';
  static const String keyUserId = 'user_id';
  static const String keyUsername = 'username';
  static const String keyXp = 'xp';
  static const String keyLevel = 'level';
  static const String keyStreak = 'streak';
  static const String keyLastActive = 'last_active';

  // Speech analysis
  static const List<String> fillerWords = [
    'um',
    'uh',
    'like',
    'actually',
    'basically',
    'literally',
    'you know',
    'i mean',
    'sort of',
    'kind of'
  ];

  static const Map<String, String> grammarPatterns = {
    r'\b(I\s+is)\b': 'Use "I am" instead of "I is"',
    r'\b(they\s+was)\b': 'Use "they were" instead of "they was"',
    r'\b(he\s+don\t)\b': 'Use "he doesn\'t" instead of "he don\'t"',
    r'\b(she\s+don\t)\b': 'Use "she doesn\'t" instead of "she don\'t"',
    r'\b(we\s+was)\b': 'Use "we were" instead of "we was"',
  };

  static const List<int> xpPerLevel = [
    0,
    100,
    250,
    450,
    700,
    1000,
    1350,
    1750,
    2200,
    2700,
  ];

  static const int dailyGoalMinutes = 10;
  static const int dailyGoalSessions = 3;
}
