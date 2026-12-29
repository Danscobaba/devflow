import 'package:devflow/core/constants/app_assets.dart';
import 'package:devflow/core/constants/app_strings.dart';
import 'package:devflow/core/theme/app_themes.dart';
import 'package:devflow/features/auth/presentation/widgets/onboarding_progress_bar.dart';
import 'package:flutter/material.dart';

class OnboardScreen extends StatefulWidget {
  const OnboardScreen({super.key});

  @override
  State<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends State<OnboardScreen> {
  late int _currentStep = 0;
  final int _totalSlide = 3;

  void skipStep() {
    setState(() {
      _currentStep = 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  OnboardingProgressBar(
                    currentStep: _currentStep,
                    totalSteps: 3,
                  ),
                  const SizedBox(height: 3),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "Step ${_currentStep + 1} / ${_totalSlide}",
                        style: context.text.bodySmall?.copyWith(
                          color: context.colors.primary,
                          fontWeight: FontWeight(800),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        spacing: 5,
                        children: [
                          Image.asset(
                            AppAssets.logoTransparent,
                            width: 36,
                            height: 36,
                          ),
                          Text(
                            AppStrings.appName,
                            style: context.text.titleLarge,
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: skipStep,
                        child: Text(
                          "Skip",
                          style: context.text.labelMedium?.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 10.0),
              _buildCurrentStep(),
              SizedBox(height: 10.0),
              Row(
                spacing: 10,
                children: [
                  if (_currentStep != 0)
                    BackButton(
                      onPressed: () {
                        setState(() {
                          _currentStep -= 1;
                        });
                      },
                    ),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        if (_currentStep < _totalSlide - 1) {
                          setState(() {
                            _currentStep += 1;
                          });
                        }
                      },
                      iconAlignment: IconAlignment.end,
                      icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                      label: Text(
                        _currentStep == _totalSlide - 1
                            ? 'Get Started'
                            : 'Next Step',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return stepOne();

      case 1:
        return stepTwo();

      case 2:
        return stepThree();

      default:
        return const SizedBox.shrink();
    }
  }

  Widget stepOne() {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            "assets/images/onboard-03.png",
            width: double.infinity,
            height: MediaQuery.sizeOf(context).height * 0.36,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 10.0),
          Text(
            "01 - Task Queue",
            style: context.text.titleLarge?.copyWith(
              letterSpacing: 1.2,
              color: context.colors.primary,
              fontWeight: FontWeight(500),
            ),
          ),
          SizedBox(height: 8.0),
          Text(
            "Ship on time, every sprint",
            style: context.text.titleLarge?.copyWith(
              color: context.colors.onSurface,
              fontWeight: FontWeight(500),
              fontSize: 22.0,
            ),
          ),
          SizedBox(height: 8.0),
          Text(
            "Organize pending tasks by client repo with live timers and subtask checklists.",
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
              fontWeight: FontWeight(500),
            ),
          ),
          SizedBox(height: 8.0),
          Row(
            spacing: 8.0,
            children: [
              Image.asset(
                context.isDark
                    ? "assets/icons/timer_dark.png"
                    : "assets/icons/timer.png",
                width: 30.0,
                height: 30.0,
              ),
              Text(
                'One-tap play/pause timers per task',
                style: context.text.bodyMedium,
              ),
            ],
          ),
          SizedBox(height: 10.0),
          Row(
            spacing: 10.0,
            children: [
              Image.asset("assets/icons/folder.png", width: 30.0, height: 30.0),
              Text(
                'Auto-grouped by active client codebase',
                style: context.text.bodyMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget stepTwo() {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            "assets/images/onboard-02.png",
            width: double.infinity,
            height: MediaQuery.sizeOf(context).height * 0.36,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 10.0),
          Text(
            "02 - CHANGE DIARY",
            style: context.text.titleLarge?.copyWith(
              letterSpacing: 1.2,
              color: AppColors.amber,
              fontWeight: FontWeight(500),
            ),
          ),
          SizedBox(height: 8.0),
          Text(
            "Protect every billable hour",
            style: context.text.titleLarge?.copyWith(
              color: context.colors.onSurface,
              fontWeight: FontWeight(500),
              fontSize: 22.0,
            ),
          ),
          SizedBox(height: 8.0),
          Text(
            "Document scope creep with Before/After diffs, spec links, and dispute-ready ZIP backups.",
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
              fontWeight: FontWeight(500),
            ),
          ),
          SizedBox(height: 8.0),
          Row(
            spacing: 8.0,
            children: [
              Image.asset(
                context.isDark
                    ? "assets/icons/timestamp-dark.png"
                    : "assets/icons/timestamp.png",
                width: 30.0,
                height: 30.0,
              ),
              Text(
                'Timestamped Before/After spec diffs',
                style: context.text.bodyMedium,
              ),
            ],
          ),
          SizedBox(height: 10.0),
          Row(
            spacing: 10.0,
            children: [
              Image.asset(
                context.isDark
                    ? "assets/icons/zip-dark.png"
                    : "assets/icons/zip.png",
                width: 30.0,
                height: 30.0,
              ),
              Text(
                'Offline ZIP proof bundles with chat exports',
                style: context.text.bodyMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget stepThree() {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            "assets/images/onboard-01.png",
            width: double.infinity,
            height: MediaQuery.sizeOf(context).height * 0.36,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 10.0),
          Text(
            "03 · NOTES & SCHEDULE",
            style: context.text.titleLarge?.copyWith(
              letterSpacing: 1.2,
              color: context.colors.primary,
              fontWeight: FontWeight(500),
            ),
          ),
          SizedBox(height: 8.0),
          Text(
          "Code notes meet your calendar",
            style: context.text.titleLarge?.copyWith(
              color: context.colors.onSurface,
              fontWeight: FontWeight(500),
              fontSize: 22.0,
            ),
          ),
          SizedBox(height: 8.0),
          Text(
            "Turn Markdown scratchpads into tasks in one tap and guard deep-work coding blocks.",
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
              fontWeight: FontWeight(500),
            ),
          ),
          SizedBox(height: 8.0),
          Row(
            spacing: 8.0,
            children: [
              Image.asset(
                context.isDark
                    ? "assets/icons/code-dark.png"
                    : "assets/icons/code.png",
                width: 30.0,
                height: 30.0,
              ),
              Text(
                'Pin code snippets & convert to tasks',
                style: context.text.bodyMedium,
              ),
            ],
          ),
          SizedBox(height: 10.0),
          Row(
            spacing: 10.0,
            children: [
              Image.asset("assets/icons/calender.png", width: 30.0, height: 30.0),
              Text(
                'Client calls & focus blocks in one timeline',
                style: context.text.bodyMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
