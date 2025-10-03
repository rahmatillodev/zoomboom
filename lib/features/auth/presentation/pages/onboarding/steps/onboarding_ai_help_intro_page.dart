import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';

class OnboardingAiHelpIntroPage extends StatefulWidget {
  const OnboardingAiHelpIntroPage({super.key});

  @override
  State<OnboardingAiHelpIntroPage> createState() => _OnboardingAiHelpIntroPageState();
}

class _OnboardingAiHelpIntroPageState extends State<OnboardingAiHelpIntroPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mixpanel = DependenciesScope.of(context).analyticsReporter;
      mixpanel.logEvent(event: const OnBoardingOfferForStrugglesPageVisited());
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: AppFonts.semibold24(),
                children: [
                  const TextSpan(
                    text: 'What if an AI could break down exactly what’s holding you back… \n and ',
                  ),
                  TextSpan(
                    text: 'show you how to fix it?',
                    style: AppFonts.heavy24(
                      color: AppColors.lightGreen,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
