import 'package:devflow/core/theme/app_themes.dart';
import 'package:flutter/material.dart';

/// Segmented horizontal progress bar for onboarding steps.
class OnboardingProgressBar extends StatelessWidget {
  const OnboardingProgressBar({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.height = 4,
    this.spacing = 8,
    this.onStepTap,
  }) : assert(totalSteps > 0, 'totalSteps must be greater than 0');

  /// Zero-based index of the active step.
  final int currentStep;

  /// Total number of onboarding steps.
  final int totalSteps;

  final double height;
  final double spacing;
  final ValueChanged<int>? onStepTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: spacing,
      children: List.generate(totalSteps, (index) {
        final isActive = index <= currentStep;
        final bar = AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          height: height,
          decoration: BoxDecoration(
            color: isActive ? context.colors.primary : context.colors.outline,
            borderRadius: BorderRadius.circular(height),
          ),
        );

        return Expanded(
          child: onStepTap == null
              ? bar
              : GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onStepTap!(index),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: bar,
                  ),
                ),
        );
      }),
    );
  }
}
