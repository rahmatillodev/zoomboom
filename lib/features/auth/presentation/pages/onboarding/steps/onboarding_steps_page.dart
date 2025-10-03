import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
import 'package:zoom_boom/features/auth/presentation/widgets/onboarding/onboarding_step_widget.dart';

class OnboardingFeature {
  final int id;
  final String title;
  final String description;

  OnboardingFeature({
    required this.id,
    required this.title,
    required this.description,
  });
}

class OnboardingStepsPage extends StatefulWidget {
  const OnboardingStepsPage({super.key});

  @override
  State<OnboardingStepsPage> createState() => _OnboardingStepsPageState();
}

class _OnboardingStepsPageState extends State<OnboardingStepsPage> with TickerProviderStateMixin {
  late AnimationController _controller;
  final List<Animation<Offset>> _textAnimations = [];
  final List<Animation<double>> _fadeAnimations = [];
  int currentStep = 0;

  final List<OnboardingFeature> onboardingFeatures = [
    OnboardingFeature(
      id: 1,
      title: 'Understands Your Content',
      description: 'Analyzes your draft videos to detect tone, style, and structure.',
    ),
    OnboardingFeature(
      id: 2,
      title: 'Knows Your Audience',
      description: 'Figures out what your viewers love — and what they ignore.',
    ),
    OnboardingFeature(
      id: 3,
      title: 'Gives Data-Driven Tips',
      description: 'Best times & hooks — backed by data.',
    ),
    OnboardingFeature(
      id: 4,
      title: 'Recommends What to Say',
      description: 'Need better captions or hooks? Get smart suggestions in your voice.',
    ),
    OnboardingFeature(
      id: 5,
      title: 'Personal Growth Plan',
      description: 'ZoomBoom creates a plan tailored to your goals, niche, and pace.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mixpanel = DependenciesScope.of(context).analyticsReporter;
      mixpanel.logEvent(event: const OnBoardingHowItWorksPageVisited());
    });

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    );

    for (var i = 0; i < onboardingFeatures.length; i++) {
      final slide = Tween<Offset>(begin: const Offset(-1, 0), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(0.2 * i, 0.2 * (i + 1), curve: Curves.easeOut),
        ),
      );

      final fade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(0.2 * i, 0.2 * (i + 1), curve: Curves.easeIn),
        ),
      );

      _textAnimations.add(slide);
      _fadeAnimations.add(fade);
    }

    _controller.forward();

    _controller.addListener(() {
      final progress = _controller.value;
      final step = (progress / 0.2).floor().clamp(
            0,
            onboardingFeatures.length - 1,
          );
      if (step != currentStep) {
        setState(() => currentStep = step);
      }
    });

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() => currentStep = onboardingFeatures.length);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          24.verticalSpace,
          Text(
            'How ZoomBoom AI Works?',
            style: AppFonts.semibold26(font: AppFontFamily.poppins),
          ),
          4.verticalSpace,
          Text(
            'Learns from you — your content, your \naudience, your vibe.',
            style: AppFonts.medium14(
              font: AppFontFamily.poppins,
              color: AppColors.greyText,
            ),
            textAlign: TextAlign.center,
          ),
          32.verticalSpace,
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              physics: const NeverScrollableScrollPhysics(),
              itemCount: onboardingFeatures.length,
              separatorBuilder: (_, __) => 5.verticalSpace,
              itemBuilder: (context, index) {
                final feature = onboardingFeatures[index];
                return OnboardingStepWidget(
                  index: index,
                  isCompleted: index < currentStep,
                  isLast: index == onboardingFeatures.length - 1,
                  title: feature.title,
                  description: feature.description,
                  textAnimation: _textAnimations[index],
                  fadeAnimation: _fadeAnimations[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
