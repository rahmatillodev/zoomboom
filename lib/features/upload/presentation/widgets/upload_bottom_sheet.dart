import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:zoom_boom/core/constant/generated/assets.gen.dart';
import 'package:zoom_boom/core/navigation/routes.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/core/widgets/app_buttons.dart';

class UploadBottomSheet extends StatelessWidget {
  const UploadBottomSheet(
      {this.title, this.description, this.buttonText, this.onPressed, super.key});
  final String? title;
  final String? description;
  final String? buttonText;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 48.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: Icon(
                LucideIcons.x,
                size: 24.w,
                color: AppColors.greyText,
              ),
            ),
          ),
          Assets.illustrations.cosmos.image(width: 160.w, height: 160.h, fit: BoxFit.cover),
          24.verticalSpace,
          Text(
            title ?? 'Just a Bit Too Long',
            style: AppFonts.medium16(font: AppFontFamily.poppins),
          ),
          12.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Text(
              description ??
                  "Looks like your video is over the 1-minute mark. Let's trim it down so it fits perfectly—short, sweet, and ready to share.",
              style: AppFonts.medium12(color: AppColors.darkGrey),
              textAlign: TextAlign.center,
            ),
          ),
          24.verticalSpace,
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: AppPrimaryButton(
              onPressed: () {
                onPressed?.call();
                context.popRoute<void>();
              },
              text: buttonText ?? 'Choose a Shorter Clip',
            ),
          ),
        ],
      ),
    );
  }
}
