import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/constant/generated/assets.gen.dart';
import 'package:zoom_boom/core/theme/fonts.dart';

class OnboardingWelcomePage extends StatefulWidget {
  const OnboardingWelcomePage({super.key});

  @override
  State<OnboardingWelcomePage> createState() => _OnboardingWelcomePageState();
}

class _OnboardingWelcomePageState extends State<OnboardingWelcomePage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Assets.images.onbordingScreenImage.image(height: 340.h),
        72.verticalSpace,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Assets.images.logoName.image(height: 32.h, width: 165.w),
              32.verticalSpace,
              Text(
                'Easiest way to get your video viral',
                style: AppFonts.bold40(
                  height: 1.1,
                  font: AppFontFamily.poppins,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
