import 'package:devflow/core/constants/app_strings.dart';
import 'package:devflow/features/auth/presentation/splash_screen.dart';
import 'package:flutter/material.dart';

import 'core/theme/app_themes.dart';

class DevFlowApp extends StatelessWidget {
  const DevFlowApp({super.key, this.initialThemeMode = ThemeMode.system});

  final ThemeMode initialThemeMode;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppThemes.light,
      darkTheme: AppThemes.dark,
      themeMode: initialThemeMode,
      home: const SplashScreen(),
    );
  }
}
