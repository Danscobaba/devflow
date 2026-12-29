import 'dart:convert';

import 'package:devflow/core/constants/app_assets.dart';
import 'package:devflow/core/theme/app_themes.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('dark theme uses dark palette', () {
    final theme = AppThemes.dark;

    expect(theme.brightness, Brightness.dark);
    expect(theme.scaffoldBackgroundColor, AppColors.darkCanvas);
    expect(theme.colorScheme.primary, AppColors.indigo);
    expect(theme.colorScheme.surface, AppColors.darkSurface);
  });

  test('light theme uses light palette', () {
    final theme = AppThemes.light;

    expect(theme.brightness, Brightness.light);
    expect(theme.scaffoldBackgroundColor, AppColors.lightCanvas);
    expect(theme.colorScheme.primary, AppColors.indigoDark);
    expect(theme.colorScheme.surface, AppColors.lightSurface);
  });

  testWidgets('Inter and JetBrains Mono fonts are bundled', (
    WidgetTester tester,
  ) async {
    final manifestRaw = await rootBundle.loadString('FontManifest.json');
    final manifest = jsonDecode(manifestRaw) as List<dynamic>;
    final families = manifest
        .cast<Map<String, dynamic>>()
        .map((entry) => entry['family'] as String)
        .toSet();

    expect(families, contains(AppTypography.uiFont));
    expect(families, contains(AppTypography.monoFont));

    for (final path in const [
      AppAssets.interRegular,
      AppAssets.interMedium,
      AppAssets.interSemiBold,
      AppAssets.interBold,
      AppAssets.jetBrainsMonoRegular,
      AppAssets.jetBrainsMonoMedium,
      AppAssets.jetBrainsMonoSemiBold,
      AppAssets.jetBrainsMonoBold,
    ]) {
      final data = await rootBundle.load(path);
      expect(data.lengthInBytes, greaterThan(0), reason: 'Missing $path');
    }
  });
}
