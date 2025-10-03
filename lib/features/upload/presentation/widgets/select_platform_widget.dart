import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';

class SelectPlatformWidget extends StatefulWidget {
  final String selectedPlatform;
  final ValueChanged<String> onPlatformSelected;

  const SelectPlatformWidget({
    required this.selectedPlatform,
    required this.onPlatformSelected,
    super.key,
  });

  @override
  State<SelectPlatformWidget> createState() => _SelectPlatformWidgetState();
}

class _SelectPlatformWidgetState extends State<SelectPlatformWidget> {
  @override
  Widget build(BuildContext context) {
    final platforms = ['Instagram', 'TikTok', 'YouTube Shorts'];
    final icons = [LucideIcons.instagram, Icons.tiktok, LucideIcons.youtube400];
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
          Text(
            'Select Platform',
            style: AppFonts.semibold16(font: AppFontFamily.kumbhSans),
          ),
          12.verticalSpace,
          ...List.generate(platforms.length, (index) {
            return Column(
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      widget.onPlatformSelected(platforms[index]);
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.all(6.w),
                    decoration: BoxDecoration(
                      color: AppColors.deepPurple,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: widget.selectedPlatform == platforms[index]
                            ? AppColors.lightGreen
                            : AppColors.charcoal,
                        width: widget.selectedPlatform == platforms[index] ? 1 : 0.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          icons[index],
                          color: widget.selectedPlatform == platforms[index]
                              ? AppColors.lightGreen
                              : AppColors.greyText,
                          size: 24.r,
                        ),
                        8.horizontalSpace,
                        Text(
                          platforms[index],
                          style: AppFonts.semibold12(
                            color: widget.selectedPlatform == platforms[index]
                                ? AppColors.lightGreen
                                : AppColors.greyText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (index < platforms.length - 1) 8.verticalSpace,
              ],
            );
          })
        ],
      ),
    );
  }
}
