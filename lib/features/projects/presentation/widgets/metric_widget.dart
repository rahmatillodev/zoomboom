import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/constant/generated/assets.gen.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/core/utils/extensions.dart';
import 'package:zoom_boom/features/projects/data/DTOs/response/content_analytics_dto.dart';

class MetricWidget extends StatelessWidget {
  final List<ContentAnalyticsDto> metrics;

  const MetricWidget({required this.metrics, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Engagement',
          style: AppFonts.medium20(font: AppFontFamily.poppins),
        ),
        12.verticalSpace,
        SizedBox(
          width: double.infinity,
          height: 170,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                left: 0,
                right: 0,
                child: Container(
                  height: 1,
                  decoration: const BoxDecoration(
                    gradient: AppColors.borderGradient,
                  ),
                ),
              ),
              Positioned(
                top: 0,
                bottom: 0,
                left: context.width * 0.44,
                child: Container(
                  width: 1,
                  decoration: const BoxDecoration(
                    gradient: AppColors.borderGradient,
                  ),
                ),
              ),
              Assets.icons.activity.image(width: 24.w, height: 24.h),
              GridView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: metrics.length,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 2,
                  crossAxisSpacing: 0.w,
                  mainAxisSpacing: 0.h,
                ),
                itemBuilder: (context, index) {
                  final item = metrics[index];

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ShaderMask(
                        shaderCallback: (bounds) => AppColors.textGradient.createShader(bounds),
                        child: Text(
                          formatCompact(item.value),
                          style: AppFonts.semibold32(
                            font: AppFontFamily.kumbhSans,
                          ),
                        ),
                      ),
                      Text(
                        item.key.capitalizeFirst(),
                        style: AppFonts.regular20(font: AppFontFamily.poppins),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
