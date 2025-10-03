import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';

class PricingOptionWidget extends StatefulWidget {
  final String title;
  final String price;
  final String? oldPrice;
  final String? tag;
  final bool isSelected;
  final VoidCallback? onTap;
  final bool lineThrough;
  final String? text;

  const PricingOptionWidget({
    required this.title,
    required this.price,
    required this.oldPrice,
    required this.onTap,
    super.key,
    this.tag,
    this.isSelected = false,
    this.lineThrough = true,
    this.text,
  });

  @override
  State<PricingOptionWidget> createState() => _PricingOptionWidgetState();
}

class _PricingOptionWidgetState extends State<PricingOptionWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Column(
        children: [
          if (widget.text != null)
            Container(
              width: double.infinity,
              // height: 30.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.lightGreen,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8.r),
                  topRight: Radius.circular(8.r),
                ),
              ),
              child: widget.text != null
                  ? Text(
                      widget.text!,
                      style: AppFonts.bold16(color: AppColors.black),
                    )
                  : null,
            )
          else
            const SizedBox.shrink(),
          Container(
            height: 70.h,
            decoration: BoxDecoration(
              borderRadius: widget.text != null
                  ? BorderRadius.only(
                      bottomLeft: Radius.circular(8.r),
                      bottomRight: Radius.circular(8.r),
                    )
                  : BorderRadius.circular(8.r),
              color: AppColors.greyColor,
              border: widget.isSelected ? Border.all(color: AppColors.lightGreen, width: 2) : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        spacing: 8.w,
                        children: [
                          Container(
                            width: 24.w,
                            height: 24.h,
                            decoration: BoxDecoration(
                              color: AppColors.greyColor,
                              borderRadius: BorderRadius.circular(20.r),
                              border: Border.all(color: AppColors.lightGreen),
                            ),
                            alignment: Alignment.center,
                            child: widget.isSelected
                                ? Container(
                                    width: 16.w,
                                    height: 16.h,
                                    decoration: BoxDecoration(
                                      color: AppColors.lightGreen,
                                      borderRadius: BorderRadius.circular(20.r),
                                    ),
                                  )
                                : null,
                          ),
                          Text(
                            widget.title,
                            style: AppFonts.regular20(
                              font: AppFontFamily.poppins,
                            ),
                          ),
                          if (widget.tag != null)
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 2.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.lightGreen,
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              child: Text(
                                widget.tag ?? '',
                                style: AppFonts.semibold10(
                                  color: AppColors.black,
                                ),
                              ),
                            ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.price,
                            style: AppFonts.regular20(
                              font: AppFontFamily.poppins,
                            ),
                          ),
                          Text('/', style: AppFonts.regular20(color: AppColors.greyText)),
                          Text(
                            '${widget.oldPrice}',
                            style: AppFonts.regular16(
                              color: AppColors.greyText,
                              decoration: TextDecoration.lineThrough,
                              decorationColor: AppColors.greyText,
                              font: AppFontFamily.poppins,
                            ),
                          ),
                        ],
                      ),
                    ],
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
