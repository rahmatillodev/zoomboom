import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/constant/generated/assets.gen.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';

class GiftContainerWidget extends StatelessWidget {
  const GiftContainerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140.w,
      height: 140.h,
      decoration: BoxDecoration(
        color: AppColors.deepPurple,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.lightGreen, width: 1.w),
        boxShadow: [
          BoxShadow(
            color: AppColors.lightGreen.withAlpha(50),
            blurRadius: 45,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Assets.illustrations.giftBox.image(
            height: 70.h,
            width: 70.w,
            fit: BoxFit.contain,
          ),
          8.verticalSpace,
          Text('25% OFF', style: AppFonts.bold20()),
        ],
      ),
    );
  }
}
