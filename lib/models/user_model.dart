import 'package:speakora/core/utils/time_utils.dart';

class UserModel {
  final String id;
  final String username;
  final String email;
  int xp;
  int streak;
  DateTime lastActive;
  final DateTime createdAt;
  int totalSessions;
  int totalMinutes;
  double averageScore;

  UserModel({
    required this.id,
    required this.username,
    required this.email,
    this.xp = 0,
    this.streak = 0,
    required this.lastActive,
    required this.createdAt,
    this.totalSessions = 0,
    this.totalMinutes = 0,
    this.averageScore = 0.0,
  });

  int get level {
    int level = 1;
    int totalXp = 0;
    while (totalXp <= xp) {
      totalXp += 100 * level;
      level++;
    }
    return level - 1;
  }

  String get formattedLastActive {
    return TimeUtils.formatDateTime(lastActive);
  }

  String get formattedCreatedAt {
    return TimeUtils.formatDate(createdAt);
  }

  bool get isStreakActive {
    final daysSinceLast = TimeUtils.daysSinceLastActive(lastActive);
    return daysSinceLast <= 1;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'username': username,
        'email': email,
        'xp': xp,
        'streak': streak,
        'lastActive': lastActive.toIso8601String(),
        'createdAt': createdAt.toIso8601String(),
        'totalSessions': totalSessions,
        'totalMinutes': totalMinutes,
        'averageScore': averageScore,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] as String,
        username: json['username'] as String,
        email: json['email'] as String,
        xp: json['xp'] as int,
        streak: json['streak'] as int,
        lastActive: DateTime.parse(json['lastActive'] as String),
        createdAt: DateTime.parse(json['createdAt'] as String),
        totalSessions: json['totalSessions'] as int,
        totalMinutes: json['totalMinutes'] as int,
        averageScore: (json['averageScore'] as num).toDouble(),
      );
}
