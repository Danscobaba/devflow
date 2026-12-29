/// Centralized asset path constants for DevFlow.
///
/// Add new image and icon asset paths here so widgets never hardcode raw
/// path strings.
abstract final class AppAssets {
  // Base directories registered in pubspec.yaml
  static const imagesDir = 'assets/images';
  static const iconsDir = 'assets/icons';
  static const fontsDir = 'assets/fonts';

  // Inter font files
  static const interRegular = '$fontsDir/inter/Inter-Regular.ttf';
  static const interMedium = '$fontsDir/inter/Inter-Medium.ttf';
  static const interSemiBold = '$fontsDir/inter/Inter-SemiBold.ttf';
  static const interBold = '$fontsDir/inter/Inter-Bold.ttf';

  // JetBrains Mono font files
  static const jetBrainsMonoRegular =
      '$fontsDir/jetbrains_mono/JetBrainsMono-Regular.ttf';
  static const jetBrainsMonoMedium =
      '$fontsDir/jetbrains_mono/JetBrainsMono-Medium.ttf';
  static const jetBrainsMonoSemiBold =
      '$fontsDir/jetbrains_mono/JetBrainsMono-SemiBold.ttf';
  static const jetBrainsMonoBold =
      '$fontsDir/jetbrains_mono/JetBrainsMono-Bold.ttf';

  // Images
  static const logo = '$imagesDir/logo.png';
  static const logoTransparent = '$imagesDir/logo-trans.png';
}
