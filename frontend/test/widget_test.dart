import 'package:devflow/app.dart';
import 'package:devflow/core/theme/app_themes.dart';
import 'package:devflow/features/auth/presentation/onboard_screen.dart';
import 'package:devflow/features/auth/presentation/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('SplashScreen animates in and navigates to OnboardScreen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const DevFlowApp(initialThemeMode: ThemeMode.dark),
    );

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('DevFlow'), findsOneWidget);

    final ctx = tester.element(find.byType(Scaffold));
    expect(ctx.isDark, isTrue);
    expect(ctx.background, AppColors.darkCanvas);

    // Advance past the 3-second splash timer and fade transition
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardScreen), findsOneWidget);
  });
}
