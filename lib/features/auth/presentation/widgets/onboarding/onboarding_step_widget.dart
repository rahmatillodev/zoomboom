import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';

class OnboardingStepWidget extends StatelessWidget {
  final int index;
  final bool isCompleted;
  final bool isLast;
  final String title;
  final String description;
  final Animation<Offset> textAnimation;
  final Animation<double> fadeAnimation;

  const OnboardingStepWidget({
    required this.index,
    required this.isCompleted,
    required this.isLast,
    required this.title,
    required this.description,
    required this.textAnimation,
    required this.fadeAnimation,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 50.w,
                height: 50.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isCompleted ? AppColors.lightGreen : AppColors.almostBlack,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.greyText.withAlpha(150),
                    width: 1.w,
                  ),
                ),
                child: isCompleted
                    ? Icon(
                        LucideIcons.check500,
                        color: AppColors.black,
                        size: 24.w,
                      )
                    : Text(
                        '${index + 1}',
                        style: AppFonts.semibold24(
                          font: AppFontFamily.poppins,
                        ),
                      ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 1.w,
                    margin: EdgeInsets.only(top: 5.h),
                    color: isCompleted ? AppColors.lightGreen : AppColors.greyText,
                  ),
                ),
            ],
          ),
          12.horizontalSpace,
          Expanded(
            child: ClipRect(
              child: SlideTransition(
                position: textAnimation,
                child: FadeTransition(
                  opacity: fadeAnimation,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: AppFonts.semibold20()),
                      4.verticalSpace,
                      Text(
                        description,
                        style: AppFonts.semibold16(color: AppColors.greyText),
                      ),
                      12.verticalSpace,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
