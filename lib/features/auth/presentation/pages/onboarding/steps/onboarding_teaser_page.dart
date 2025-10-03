import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/constant/generated/assets.gen.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';

class OnboardingTeaserPage extends StatefulWidget {
  const OnboardingTeaserPage({super.key});

  @override
  State<OnboardingTeaserPage> createState() => _OnboardingTeaserPageState();
}

class _OnboardingTeaserPageState extends State<OnboardingTeaserPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mixpanel = DependenciesScope.of(context).analyticsReporter;
      mixpanel.logEvent(event: const OnBoardingTeaserLetsGo());
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('⚡ Stick around!', style: AppFonts.semibold40()),
          8.verticalSpace,
          Assets.illustrations.gift.image(height: 130.h, width: 130.w),
          48.verticalSpace,
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: AppFonts.semibold16(),
              children: [
                const TextSpan(text: "🤫 There's a"),
                TextSpan(
                  text: ' sweet surprise \n',
                  style: AppFonts.heavy16(
                    color: AppColors.lightGreen,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const TextSpan(text: ' waiting at the end!'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
