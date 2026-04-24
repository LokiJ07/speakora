import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:speakora/models/user_model.dart';
import 'package:speakora/services/local_storage_service.dart';
import 'package:speakora/core/utils/time_utils.dart';

final userProvider = StateNotifierProvider<UserNotifier, UserModel?>((ref) {
  return UserNotifier();
});

class UserNotifier extends StateNotifier<UserModel?> {
  UserNotifier() : super(null) {
    loadUser();
  }

  Future<void> loadUser() async {
    final user = await LocalStorageService.getUser();
    state = user;
  }

  Future<void> updateUser(UserModel user) async {
    state = user;
    await LocalStorageService.saveUser(user);
  }

  Future<void> addXp(int amount) async {
    if (state != null) {
      final updatedUser = UserModel(
        id: state!.id,
        username: state!.username,
        email: state!.email,
        xp: state!.xp + amount,
        streak: state!.streak,
        lastActive: TimeUtils.nowInPhilippines,
        createdAt: state!.createdAt,
        totalSessions: state!.totalSessions,
        totalMinutes: state!.totalMinutes,
        averageScore: state!.averageScore,
      );
      state = updatedUser;
      await LocalStorageService.saveUser(updatedUser);
    }
  }

  Future<void> updateStreak() async {
    if (state != null) {
      final now = TimeUtils.nowInPhilippines;
      final lastActive = state!.lastActive;

      final difference = now.difference(lastActive).inDays;

      int newStreak = state!.streak;
      if (difference == 1) {
        newStreak++;
      } else if (difference > 1) {
        newStreak = 0;
      }

      final updatedUser = UserModel(
        id: state!.id,
        username: state!.username,
        email: state!.email,
        xp: state!.xp,
        streak: newStreak,
        lastActive: now,
        createdAt: state!.createdAt,
        totalSessions: state!.totalSessions,
        totalMinutes: state!.totalMinutes,
        averageScore: state!.averageScore,
      );
      state = updatedUser;
      await LocalStorageService.saveUser(updatedUser);
    }
  }

  Future<void> incrementSession(int minutes, double score) async {
    if (state != null) {
      final newTotalSessions = state!.totalSessions + 1;
      final newTotalMinutes = state!.totalMinutes + minutes;
      final newAverageScore =
          ((state!.averageScore * state!.totalSessions) + score) /
              newTotalSessions;

      final updatedUser = UserModel(
        id: state!.id,
        username: state!.username,
        email: state!.email,
        xp: state!.xp,
        streak: state!.streak,
        lastActive: TimeUtils.nowInPhilippines,
        createdAt: state!.createdAt,
        totalSessions: newTotalSessions,
        totalMinutes: newTotalMinutes,
        averageScore: newAverageScore,
      );
      state = updatedUser;
      await LocalStorageService.saveUser(updatedUser);
    }
  }

  String getPhilippinesGreeting() {
    return TimeUtils.getPhilippinesGreeting();
  }

  String getCurrentPhilippinesDate() {
    return TimeUtils.getPhilippinesDateString();
  }

  String getCurrentPhilippinesTime() {
    return TimeUtils.getPhilippinesTimeString();
  }
}
