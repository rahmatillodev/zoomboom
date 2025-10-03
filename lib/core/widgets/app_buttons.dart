import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:zoom_boom/core/navigation/routes.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';

class AppBackButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const AppBackButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onPressed != null ? onPressed!() : context.popRoute<void>();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColors.deepPurple,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: const [
            BoxShadow(
              color: AppColors.white,
              blurRadius: 0.5,
              spreadRadius: 0.1,
            ),
          ],
        ),
        child: const Icon(LucideIcons.chevronLeft400),
      ),
    );
  }
}

class AppPrimaryButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color? color;
  final bool disabled;

  const AppPrimaryButton({
    required this.onPressed,
    required this.text,
    super.key,
    this.color,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 58.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40.h),
          ),
          backgroundColor: disabled ? AppColors.greyColor : color ?? AppColors.lightGreen,
        ),
        onPressed: disabled ? () {} : onPressed,
        child: Text(
          text,
          style: AppFonts.medium16(
            color: disabled ? AppColors.disabledTextColor : AppColors.black,
            font: AppFontFamily.poppins,
          ),
        ),
      ),
    );
  }
}

class AppSecondaryButton extends StatelessWidget {
  const AppSecondaryButton({
    required this.onPressed,
    required this.text,
    required this.icon,
    super.key,
    this.color,
    this.textColor,
    this.borderColor,
    this.iconLeft = false,
    this.isLoading = false,
  });

  final VoidCallback onPressed;
  final String text;
  final Widget icon;
  final Color? color;
  final Color? textColor;
  final Color? borderColor;
  final bool? iconLeft;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        width: double.infinity,
        height: 50.h,
        decoration: BoxDecoration(
          color: color ?? AppColors.deepPurple,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: borderColor ?? AppColors.greyColor),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconLeft! && !isLoading) icon else const SizedBox.shrink(),
            12.horizontalSpace,
            if (isLoading)
              SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    textColor ?? AppColors.white,
                  ),
                  strokeWidth: 2,
                ),
              )
            else
              Text(
                text,
                style: AppFonts.medium14(color: textColor ?? AppColors.white),
              ),
            12.horizontalSpace,
            if (!iconLeft! && !isLoading) icon else const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}

class AppPrimarySwipeButton extends StatefulWidget {
  final VoidCallback onPressed;

  const AppPrimarySwipeButton({required this.onPressed, super.key});

  @override
  State<AppPrimarySwipeButton> createState() => _AppPrimarySwipeButtonState();
}

class _AppPrimarySwipeButtonState extends State<AppPrimarySwipeButton> {
  double dragOffset = 0.0;
  final double dragThreshold = 10.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100.h,
      child: GestureDetector(
        onHorizontalDragUpdate: (details) {
          setState(() {
            dragOffset += details.delta.dx;
            dragOffset = dragOffset.clamp(0.0, 260.w);
          });
        },
        onHorizontalDragEnd: (details) {
          if (dragOffset > dragThreshold) {
            widget.onPressed();
          }
          setState(() {
            dragOffset = 0.0;
          });
        },
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: double.infinity,
              height: 72.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(38.r),
                color: AppColors.darkBackground,
              ),
            ),
            Positioned(
              left: 12.w,
              child: AnimatedContainer(
                alignment: Alignment.centerRight,
                duration: const Duration(milliseconds: 100),
                width: 56.w + dragOffset,
                height: 56.h,
                padding: EdgeInsets.only(right: 16.w),
                decoration: BoxDecoration(
                  color: AppColors.lightGreen,
                  borderRadius: BorderRadius.circular(50.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.boxShadowBase.withAlpha(70),
                      blurRadius: 45,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  LucideIcons.chevronRight,
                  color: AppColors.black,
                ),
              ),
            ),
            Center(
              child: Text(
                "Let's ZoomBoom",
                style: AppFonts.regular20(
                  font: AppFontFamily.k2d,
                  color: dragOffset > dragThreshold ? AppColors.black : AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
