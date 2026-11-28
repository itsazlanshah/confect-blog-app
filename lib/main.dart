import 'package:flutter/material.dart';
import 'package:confect_app/core/theme/app_display_settings.dart';
import 'package:confect_app/core/theme/app_theme.dart';
import 'package:confect_app/feature/onboarding/presentation/splash_screen.dart';

void main() {
  runApp(const ConfectApp());
}

class ConfectApp extends StatelessWidget {
  const ConfectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Confect',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      home: const SplashScreen(),
      builder: (context, child) => ValueListenableBuilder<bool>(
        valueListenable: AppDisplaySettings.nightLightNotifier,
        child: child,
        builder: (context, nightLightEnabled, app) {
          final content = app ?? const SizedBox.shrink();
          if (!nightLightEnabled) return content;
          return ColorFiltered(
            colorFilter: const ColorFilter.mode(
              Color(0x10FFF1DC),
              BlendMode.srcATop,
            ),
            child: content,
          );
        },
      ),
    );
  }
}
