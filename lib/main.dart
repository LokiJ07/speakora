import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:speakora/core/theme/app_theme.dart';
import 'package:speakora/core/routes/app_router.dart';
import 'package:speakora/core/constants/app_constants.dart';
import 'package:speakora/services/local_storage_service.dart';
import 'package:speakora/providers/settings_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await LocalStorageService.init();

  runApp(const ProviderScope(child: SpeakoraApp()));
}

class SpeakoraApp extends ConsumerStatefulWidget {
  const SpeakoraApp({super.key});

  @override
  ConsumerState<SpeakoraApp> createState() => _SpeakoraAppState();
}

class _SpeakoraAppState extends ConsumerState<SpeakoraApp> {
  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
