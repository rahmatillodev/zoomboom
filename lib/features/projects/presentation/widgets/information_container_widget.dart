import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/core/utils/extensions.dart';

class InformationContainerWidget extends StatelessWidget {
  final String title;
  final String description;
  final String value;
  final String valueType;
  const InformationContainerWidget({
    required this.title,
    required this.description,
    required this.value,
    required this.valueType,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 18.h),
      decoration: BoxDecoration(
        color: AppColors.deepPurple,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title.capitalizeWords(), style: AppFonts.medium14(font: AppFontFamily.poppins)),
          4.verticalSpace,
          Text(
            description,
            style: AppFonts.medium12(
              font: AppFontFamily.poppins,
              color: AppColors.greyText,
            ),
          ),
          4.verticalSpace,
          if (valueType == 'isTime') ...[
            Text(value,
                style: AppFonts.bold14(font: AppFontFamily.poppins, color: AppColors.lightGreen)),
          ] else ...[
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                valueType == 'isPercent'
                    ? '$value%'
                    : valueType == 'isTen'
                        ? '$value/10'
                        : valueType == 'isHundered'
                            ? '$value/100'
                            : valueType == 'isThousand'
                                ? '$value/1000'
                                : valueType == 'isMillion'
                                    ? '$value/10000'
                                    : value,
                style: AppFonts.bold14(
                  font: AppFontFamily.poppins,
                  color: AppColors.lightGreen,
                ),
              ),
            ),
            8.verticalSpace,
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(
                  begin: 0.0,
                  end: valueType == 'isPercent'
                      ? double.parse(onlyDigits(value)) / 100
                      : valueType == 'isTen'
                          ? double.parse(onlyDigits(value)) / 10
                          : double.parse(onlyDigits(value)),
                ),
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOut,
                builder: (context, animatedValue, child) {
                  return LinearProgressIndicator(
                    value: animatedValue,
                    backgroundColor: AppColors.darkBackground,
                    color: AppColors.lightGreen,
                    minHeight: 8.h,
                    borderRadius: BorderRadius.circular(10.r),
                  );
                },
              ),
            ),
          ]
        ],
      ),
    );
  }
}
