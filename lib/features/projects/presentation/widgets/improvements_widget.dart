import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/features/projects/data/DTOs/response/content_improvements_dto.dart';

class ImprovementsDataModel {
  final int id;
  final String title;
  final String description;
  final IconData iconName;

  ImprovementsDataModel({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
  });
}

class ImprovementsWidget extends StatefulWidget {
  final List<ContentImprovementsDto> improvements;
  const ImprovementsWidget({required this.improvements, super.key});

  @override
  State<ImprovementsWidget> createState() => _ImprovementsWidgetState();
}

class _ImprovementsWidgetState extends State<ImprovementsWidget> with TickerProviderStateMixin {
  late List<bool> _expandedStates;

  final List<ImprovementsDataModel> detailContentMockData = [
    ImprovementsDataModel(
      id: 1,
      title: 'Discovery',
      description: 'Enhance visual appearance through editing, colors, or movement',
      iconName: LucideIcons.sparkles400,
    ),
    ImprovementsDataModel(
      id: 2,
      title: 'Engagement',
      description: 'Encourage the viewer to take action',
      iconName: LucideIcons.bookHeart400,
    ),
    ImprovementsDataModel(
      id: 3,
      title: 'Sharing & Reach',
      description: 'Identify the presence of a clear story',
      iconName: LucideIcons.share2400,
    ),
    ImprovementsDataModel(
      id: 4,
      title: 'Retention',
      description: 'Identify the presence of a clear story',
      iconName: LucideIcons.magnet400,
    ),
    ImprovementsDataModel(
      id: 5,
      title: 'Conversion',
      description: 'Identify the presence of a clear story',
      iconName: LucideIcons.mousePointerClick400,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _expandedStates = List<bool>.filled(widget.improvements.length, false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        24.verticalSpace,
        Text(
          'Improve your Content',
          style: AppFonts.medium20(font: AppFontFamily.poppins),
        ),
        12.verticalSpace,
        ...List.generate(widget.improvements.length, (index) {
          final item = detailContentMockData[index];
          final isExpanded = _expandedStates[index];

          // return
          // AnimatedSize(
          //   duration: const Duration(milliseconds: 300),
          //   curve: Curves.easeInOut,
          //   alignment: Alignment.topCenter,
          //   child: Container(
          //     padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          //     margin: EdgeInsets.only(bottom: 10.h),
          //     decoration: BoxDecoration(
          //       color: AppColors.deepPurple,
          //       borderRadius: BorderRadius.circular(8.r),
          //     ),
          //     child: Column(
          //       crossAxisAlignment: CrossAxisAlignment.start,
          //       children: [
          //         GestureDetector(
          //           onTap: () {
          //             setState(() {
          //               _expandedStates[index] = !_expandedStates[index];
          //             });
          //           },
          //           child: Row(
          //             crossAxisAlignment: CrossAxisAlignment.start,
          //             children: [
          //               Container(
          //                 width: 70.w,
          //                 height: 70.h,
          //                 padding: EdgeInsets.all(12.w),
          //                 decoration: BoxDecoration(
          //                   color: AppColors.darkGreen,
          //                   borderRadius: BorderRadius.circular(8.r),
          //                 ),
          //                 child: Icon(
          //                   item.iconName,
          //                   size: 34.sp,
          //                   color: AppColors.lightGreen,
          //                 ),
          //               ),
          //               12.horizontalSpace,
          //               Expanded(
          //                 child: Column(
          //                   crossAxisAlignment: CrossAxisAlignment.start,
          //                   children: [
          //                     Text(
          //                       item.title,
          //                       style: AppFonts.medium16(
          //                         font: AppFontFamily.poppins,
          //                       ),
          //                       maxLines: 1,
          //                       overflow: TextOverflow.ellipsis,
          //                     ),
          //                     4.verticalSpace,
          //                     Text(
          //                       item.description,
          //                       style: AppFonts.medium12(
          //                         font: AppFontFamily.poppins,
          //                         color: AppColors.greyText,
          //                       ),
          //                       maxLines: 2,
          //                       overflow: TextOverflow.ellipsis,
          //                     ),
          //                   ],
          //                 ),
          //               ),
          //               Icon(
          //                 isExpanded ? LucideIcons.chevronUp : LucideIcons.chevronDown,
          //                 size: 24.sp,
          //               ),
          //             ],
          //           ),
          //         ),
          //         if (isExpanded) ...[
          //           8.verticalSpace,
          //           Text(
          //             widget.improvements.isNotEmpty
          //                 ? widget.improvements[index].value
          //                 : 'Sorry , We have not data',
          //             style: AppFonts.medium12(
          //               font: AppFontFamily.poppins,
          //               color: AppColors.greyText,
          //             ),
          //           ),
          //         ],
          //       ],
          //     ),
          //   ),
          // );
          return AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _expandedStates[index] = !_expandedStates[index];
                });
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                margin: EdgeInsets.only(bottom: 10.h),
                decoration: BoxDecoration(
                  color: AppColors.deepPurple,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 70.w,
                          height: 70.h,
                          padding: EdgeInsets.all(12.w),
                          decoration: BoxDecoration(
                            color: AppColors.darkGreen,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Icon(
                            item.iconName,
                            size: 34.sp,
                            color: AppColors.lightGreen,
                          ),
                        ),
                        12.horizontalSpace,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: AppFonts.medium16(
                                  font: AppFontFamily.poppins,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              4.verticalSpace,
                              Text(
                                item.description,
                                style: AppFonts.medium12(
                                  font: AppFontFamily.poppins,
                                  color: AppColors.greyText,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          isExpanded ? LucideIcons.chevronUp : LucideIcons.chevronDown,
                          size: 24.sp,
                        ),
                      ],
                    ),
                    if (isExpanded) ...[
                      8.verticalSpace,
                      Text(
                        widget.improvements.isNotEmpty
                            ? widget.improvements[index].value
                            : 'Sorry , We have not data',
                        style: AppFonts.medium12(
                          font: AppFontFamily.poppins,
                          color: AppColors.greyText,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
