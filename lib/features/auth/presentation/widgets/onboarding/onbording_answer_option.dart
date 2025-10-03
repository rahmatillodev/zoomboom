import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/features/auth/presentation/bloc/onboarding/onboarding_bloc.dart';

class OnbordingAnswerOption extends StatelessWidget {
  final String option;
  final int index;
  final bool isSelected;
  final bool isCorrect;
  final bool isWrong;
  final bool isChecked;
  final bool hasSelectedCorrectAnswer;
  // final bool isResetting;

  const OnbordingAnswerOption({
    required this.option,
    required this.index,
    required this.isSelected,
    required this.isCorrect,
    required this.isWrong,
    required this.isChecked,
    required this.hasSelectedCorrectAnswer,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var borderColor = AppColors.greyColor;
    var backgroundColor = AppColors.deepPurple;
    var textColor = AppColors.white;

    if (isSelected && !isChecked) {
      borderColor = AppColors.white;
    } else if (isCorrect) {
      borderColor = AppColors.lightGreen;
      backgroundColor = AppColors.lightGreen.withValues(alpha: 0.2);
      textColor = AppColors.lightGreen;
    } else if (isWrong) {
      borderColor = AppColors.redBase;
      backgroundColor = AppColors.redBase.withValues(alpha: 0.2);
      textColor = AppColors.redBase;
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: GestureDetector(
        onTap: hasSelectedCorrectAnswer
            ? null
            : () {
                context
                    .read<OnboardingBloc>()
                    .add(OnboardingEvent.selectQuizAnswer(answerIndex: index));
              },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          height: 50.h,
          alignment: Alignment.centerLeft,
          decoration: BoxDecoration(
            border: Border.all(color: borderColor, width: 2.r),
            borderRadius: BorderRadius.circular(8),
            color: backgroundColor,
          ),
          child: Text(
            option,
            style: AppFonts.medium14(
              color: textColor,
              font: AppFontFamily.poppins,
            ),
          ),
        ),
      ),
    );
  }
}
