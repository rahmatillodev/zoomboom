import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/theme/colors.dart';

class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({
    super.key,
    this.thickness,
    this.constraints,
    this.centerIndicator = true,
  });

  final bool centerIndicator;
  final double? thickness;
  final BoxConstraints? constraints;

  AppLoadingIndicator.small()
      : thickness = 2,
        centerIndicator = false,
        constraints = BoxConstraints(
          minWidth: 20.h,
          minHeight: 20.h,
          maxWidth: 20.h,
          maxHeight: 20.h,
        );

  @override
  Widget build(BuildContext context) {
    return centerIndicator
        ? const Center(
            child: CircularProgressIndicator(
              color: AppColors.deepPurple,
            ),
          )
        : CircularProgressIndicator(
            color: AppColors.deepPurple,
            strokeWidth: thickness,
            constraints: constraints,
          );
  }
}
