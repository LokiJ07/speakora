import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:speakora/screens/splash/splash_screen.dart';
import 'package:speakora/screens/onboarding/onboarding_screen.dart';
import 'package:speakora/screens/auth/auth_screen.dart';
import 'package:speakora/screens/home/dashboard_screen.dart';
import 'package:speakora/screens/analyzer/live_speech_analyzer.dart';
import 'package:speakora/screens/grammar/grammar_detector.dart';
import 'package:speakora/screens/challenge/challenges_screen.dart';
import 'package:speakora/screens/analytics/analytics_screen.dart';
import 'package:speakora/screens/leaderboard/leaderboard_screen.dart';
import 'package:speakora/screens/profile/profile_screen.dart';
import 'package:speakora/screens/settings/settings_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/auth',
        name: 'auth',
        builder: (context, state) => const AuthScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        name: 'dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/analyzer',
        name: 'analyzer',
        builder: (context, state) => const LiveSpeechAnalyzer(),
      ),
      GoRoute(
        path: '/grammar',
        name: 'grammar',
        builder: (context, state) => const GrammarDetector(),
      ),
      GoRoute(
        path: '/challenges',
        name: 'challenges',
        builder: (context, state) => const ChallengesScreen(),
      ),
      GoRoute(
        path: '/analytics',
        name: 'analytics',
        builder: (context, state) => const AnalyticsScreen(),
      ),
      GoRoute(
        path: '/leaderboard',
        name: 'leaderboard',
        builder: (context, state) => const LeaderboardScreen(),
      ),
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});
