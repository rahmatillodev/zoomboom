import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';

class OnboardingAnalysisCompletePage extends StatefulWidget {
  final Map<String, Map<int, String>> selectedAnswers;
  const OnboardingAnalysisCompletePage({
    required this.selectedAnswers,
    super.key,
  });

  @override
  State<OnboardingAnalysisCompletePage> createState() => _OnboardingAnalysisCompletePageState();
}

class _OnboardingAnalysisCompletePageState extends State<OnboardingAnalysisCompletePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleYAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mixpanel = DependenciesScope.of(context).analyticsReporter;
      mixpanel.logEvent(event: const OnBoardingAnalysysCompletePageVisited());
    });
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _scaleYAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _animatedBar({
    required Color color,
    required double height,
    required String label,
    required String value,
    required Alignment alignment,
    EdgeInsets? padding,
  }) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacityAnimation.value,
          child: Transform(
            alignment: Alignment.bottomCenter,
            transform: Matrix4.diagonal3Values(1, _scaleYAnimation.value, 1),
            child: Container(
              width: 80.w,
              height: height,
              alignment: alignment,
              padding: padding,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12.r),
                  topRight: Radius.circular(12.r),
                ),
              ),
              child: Opacity(
                opacity: _opacityAnimation.value,
                child: Text(
                  value,
                  style: AppFonts.semibold26(
                    font: AppFontFamily.poppins,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final rawValue = widget.selectedAnswers['3']?.values.first ?? '500-1K';
    var before = '100';
    var after = '1000';
    var difference = '900';
    if (rawValue == '<100') {
      before = '100';
      after = '1K';
      difference = '900';
    } else if (rawValue == '100-500') {
      before = '500';
      after = '5K';
      difference = '4.5K';
    } else if (rawValue == '500-1K') {
      before = '1K';
      after = '10K';
      difference = '9K';
    } else if (rawValue == '1K-10K') {
      before = '10K';
      after = '100K';
      difference = '90K';
    } else if (rawValue == '10K+') {
      before = '10K';
      after = '100K';
      difference = '90K';
    }

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            8.verticalSpace,
            Text(
              'Analysis Complete',
              style: AppFonts.semibold32(font: AppFontFamily.kumbhSans),
            ),
            SizedBox(
              height: 400.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    spacing: 12.h,
                    children: [
                      Row(
                        children: [
                          _animatedBar(
                            color: AppColors.deepPurple,
                            height: 80.h,
                            label: 'Before',
                            value: before,
                            alignment: Alignment.center,
                          ),
                        ],
                      ),
                      Text(
                        'Before',
                        style: AppFonts.semibold16(font: AppFontFamily.poppins),
                      ),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    spacing: 12.h,
                    children: [
                      Row(
                        children: [
                          _animatedBar(
                            color: AppColors.lightGreen,
                            height: 300.h,
                            label: 'After',
                            value: after,
                            alignment: Alignment.topCenter,
                            padding: EdgeInsets.only(top: 12.h),
                          ),
                        ],
                      ),
                      Text(
                        'After',
                        style: AppFonts.semibold16(font: AppFontFamily.poppins),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Text(
            //   selectedAnswers['3']?[1] ?? '1',
            //   style: AppFonts.semibold26(font: AppFontFamily.poppins),
            // ),
            Text(
              'We’ve identified a high-impact \nopportunity to increase your views by \n$difference+',
              style: AppFonts.medium14(
                font: AppFontFamily.poppins,
                color: AppColors.greyText,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
