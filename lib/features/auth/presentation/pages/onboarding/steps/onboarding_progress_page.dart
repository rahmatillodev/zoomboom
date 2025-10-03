import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/constant/generated/assets.gen.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';

class OnboardingProgressPage extends StatefulWidget {
  final VoidCallback onNext;

  const OnboardingProgressPage({required this.onNext, super.key});

  @override
  State<OnboardingProgressPage> createState() => _OnboardingProgressPageState();
}

class _OnboardingProgressPageState extends State<OnboardingProgressPage> {
  late final int _delaySeconds;
  bool _showFirstText = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mixpanel = DependenciesScope.of(context).analyticsReporter;
      mixpanel.logEvent(event: const OnBoardingAnalyzingProfile());
    });

    _delaySeconds = Random().nextInt(6) + 10;

    // 1. Halfway text switch
    Future.delayed(Duration(seconds: _delaySeconds ~/ 2), () {
      if (mounted) {
        setState(() {
          _showFirstText = false;
        });
      }
    });

    // 2. Proceed to next screen
    Future.delayed(Duration(seconds: _delaySeconds), () {
      if (mounted) widget.onNext();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.black,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 52.w,
                height: 52.h,
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: AppColors.almostBlack,
                  borderRadius: BorderRadius.circular(40.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.lightGreen,
                      blurRadius: 2.r,
                    ),
                  ],
                ),
                child: Assets.icons.pen.image(fit: BoxFit.contain),
              ),
              12.verticalSpace,
              Text(
                'Analyzing Your Profile',
                style: AppFonts.semibold32(font: AppFontFamily.kumbhSans),
                textAlign: TextAlign.center,
              ),
              8.verticalSpace,
              Text(
                'Setting up your AI content assistant',
                style: AppFonts.medium14(
                  color: AppColors.greyText,
                  font: AppFontFamily.poppins,
                ),
                textAlign: TextAlign.center,
              ),
              24.verticalSpace,
              Image.asset(
                Assets.videos.loading.path,
                fit: BoxFit.contain,
                height: 240.h,
              ),
              24.verticalSpace,
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                transitionBuilder: (child, animation) =>
                    FadeTransition(opacity: animation, child: child),
                child: Text(
                  _showFirstText ? 'Crunching some serious data...' : 'Halfway to brilliance ✨',
                  key: ValueKey(_showFirstText),
                  style: AppFonts.medium14(
                    color: AppColors.greyText,
                    font: AppFontFamily.poppins,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
