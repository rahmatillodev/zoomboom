import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';

class InputFieldWidget extends StatelessWidget {
  const InputFieldWidget({
    required this.label,
    required this.hint,
    required this.icon,
    required this.controller,
    // this.onChanged,
    super.key,
  });
  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController controller;
  // final void Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.deepPurple,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppFonts.regular16()),
          8.verticalSpace,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6.r),
              border: Border.all(color: AppColors.charcoal, width: 0.5),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 2.h),
                  child: Icon(icon, color: AppColors.greyText, size: 20.sp),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: TextField(
                    maxLines: 4,
                    controller: controller,
                    // onChanged: onChanged,
                    style: const TextStyle(color: AppColors.white),
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                      hintText: hint,
                      hintStyle: AppFonts.semibold12(color: AppColors.darkGrey),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
