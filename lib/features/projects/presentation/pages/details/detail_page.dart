import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:zoom_boom/core/navigation/routes.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/core/widgets/app_animations.dart';
import 'package:zoom_boom/core/widgets/app_buttons.dart';
import 'package:zoom_boom/features/projects/presentation/bloc/content_bloc.dart';
import 'package:zoom_boom/features/projects/presentation/widgets/analytics_widget.dart';
import 'package:zoom_boom/features/projects/presentation/widgets/improvements_widget.dart';
import 'package:zoom_boom/features/projects/presentation/widgets/video_preview_box_widget.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({required this.id, this.isFromProgressPage = false, super.key});
  final String id;
  final bool isFromProgressPage;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isAnalyticsSelected = true;

  @override
  void initState() {
    super.initState();
    context.read<ContentBloc>().add(ContentEvent.getFullContentById(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.almostBlack,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.almostBlack,
        surfaceTintColor: AppColors.transparent,
        title: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: AppBackButton(
                onPressed: () {
                  if (widget.isFromProgressPage) {
                    context.pushAndRemoveUntilRoute(AppRoutes.mainPage(context));
                  } else {
                    context.popRoute<void>();
                  }
                },
              ),
            ),
            Text(
              'ZoomBoom',
              style: AppFonts.semibold32(font: AppFontFamily.kumbhSans),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: BlocBuilder<ContentBloc, ContentState>(
            builder: (context, state) {
              final content = state.fullContent?.content;
              final videoUrl = content?.videoUrl;
              final videoCaption = content?.videoCaption;
              final videoHashtags = content?.videoHashtags;
              final aiCaption = content?.aiCaption;
              final aiHashtags = content?.aiHashtags;
              final aiViralityScore = content?.aiViralityScore;

              if (state.isLoading) {
                return SizedBox(
                  height: 100.h,
                  child: const Center(child: AppLoadingIndicator()),
                );
              }
              if (state.errorMessage != null) {
                return Center(
                  child: Text(
                    state.errorMessage!,
                    style: AppFonts.regular16(font: AppFontFamily.poppins),
                  ),
                );
              }
              return Column(
                children: [
                  24.verticalSpace,
                  Container(
                    width: 100.w,
                    height: 150.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(color: AppColors.lightGreen, width: 0.5),
                    ),
                    child: videoUrl == null
                        ? const Center(
                            child: CircularProgressIndicator(color: AppColors.lightGreen),
                          )
                        : VideoPreviewBoxWidget(videoUrl: videoUrl),
                  ),
                  24.verticalSpace,
                  if (videoCaption != null && videoCaption.isNotEmpty)
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.deepPurple,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      padding: EdgeInsets.all(12.w),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Original Video Caption',
                                style: AppFonts.regular16(
                                  font: AppFontFamily.poppins,
                                ),
                              ),
                              IconButton(
                                padding: EdgeInsets.zero,
                                icon: Icon(
                                  LucideIcons.copy,
                                  color: AppColors.darkGrey,
                                  size: 20.r,
                                ),
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: videoCaption));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      duration: Duration(milliseconds: 500),
                                      content: Text('Copied to clipboard'),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                          12.verticalSpace,
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 10.h,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                color: AppColors.charcoal,
                                width: 0.5,
                              ),
                            ),
                            child: Text(
                              videoCaption,
                              style: AppFonts.semibold12(color: AppColors.whiteText),
                            ),
                          ),
                        ],
                      ),
                    ),
                  8.verticalSpace,
                  if (aiCaption != null && aiCaption.isNotEmpty)
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.lightGreen.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: AppColors.lightGreen, width: 0.5),
                      ),
                      padding: EdgeInsets.all(12.w),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'AI-Generated Caption',
                                style: AppFonts.regular16(
                                  font: AppFontFamily.poppins,
                                  color: AppColors.lightGreen,
                                ),
                              ),
                              IconButton(
                                padding: EdgeInsets.zero,
                                icon: Icon(
                                  LucideIcons.copy,
                                  color: AppColors.lightGreen,
                                  size: 20.r,
                                ),
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: aiCaption));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      duration: Duration(milliseconds: 500),
                                      content: Text('AI caption copied to clipboard'),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                          12.verticalSpace,
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 10.h,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                color: AppColors.lightGreen,
                                width: 0.5,
                              ),
                            ),
                            child: Text(
                              aiCaption,
                              style: AppFonts.semibold12(color: AppColors.lightGreen),
                            ),
                          ),
                        ],
                      ),
                    ),
                  8.verticalSpace,
                  if (videoHashtags != null && videoHashtags.isNotEmpty)
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.deepPurple,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      padding: EdgeInsets.all(12.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Original Hashtags',
                                style: AppFonts.regular16(
                                  font: AppFontFamily.poppins,
                                ),
                              ),
                              IconButton(
                                padding: EdgeInsets.zero,
                                icon: Icon(
                                  LucideIcons.copy,
                                  color: AppColors.darkGrey,
                                  size: 20.r,
                                ),
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: videoHashtags));

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      duration: Duration(milliseconds: 500),
                                      content: Text('Copied to clipboard'),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                          12.verticalSpace,
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 10.h,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                color: AppColors.charcoal,
                                width: 0.5,
                              ),
                            ),
                            child: Text(
                              videoHashtags,
                              style: AppFonts.semibold12(color: AppColors.darkGrey),
                            ),
                          ),
                        ],
                      ),
                    ),
                  8.verticalSpace,
                  if (aiHashtags != null && aiHashtags.isNotEmpty)
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.lightGreen.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: AppColors.lightGreen, width: 0.5),
                      ),
                      padding: EdgeInsets.all(12.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'AI-Generated Hashtags',
                                style: AppFonts.regular16(
                                  font: AppFontFamily.poppins,
                                  color: AppColors.lightGreen,
                                ),
                              ),
                              IconButton(
                                padding: EdgeInsets.zero,
                                icon: Icon(
                                  LucideIcons.copy,
                                  color: AppColors.lightGreen,
                                  size: 20.r,
                                ),
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: aiHashtags));

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      duration: Duration(milliseconds: 500),
                                      content: Text('AI hashtags copied to clipboard'),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                          12.verticalSpace,
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 10.h,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                color: AppColors.lightGreen,
                                width: 0.5,
                              ),
                            ),
                            child: Text(
                              aiHashtags,
                              style: AppFonts.semibold12(color: AppColors.lightGreen),
                            ),
                          ),
                        ],
                      ),
                    ),
                  8.verticalSpace,
                  if (aiViralityScore != null)
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.lightGreen.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: AppColors.lightGreen, width: 0.5),
                      ),
                      padding: EdgeInsets.all(12.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AI Virality Score',
                            style: AppFonts.regular16(
                              font: AppFontFamily.poppins,
                              color: AppColors.lightGreen,
                            ),
                          ),
                          12.verticalSpace,
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 10.h,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                color: AppColors.lightGreen,
                                width: 0.5,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  LucideIcons.trendingUp,
                                  color: AppColors.lightGreen,
                                  size: 20.r,
                                ),
                                8.horizontalSpace,
                                Text(
                                  '$aiViralityScore%',
                                  style: AppFonts.semibold16(
                                    color: AppColors.lightGreen,
                                    font: AppFontFamily.poppins,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  64.verticalSpace,
                  Container(
                    height: 60.h,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.darkBackground,
                      borderRadius: BorderRadius.circular(38.r),
                    ),
                    child: Stack(
                      children: [
                        AnimatedAlign(
                          duration: const Duration(milliseconds: 300),
                          alignment:
                              isAnalyticsSelected ? Alignment.centerLeft : Alignment.centerRight,
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 4.w),
                            height: 50.h,
                            width: (MediaQuery.of(context).size.width - 48) / 2,
                            decoration: BoxDecoration(
                              color: AppColors.lightGreen,
                              borderRadius: BorderRadius.circular(38),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.boxShadowBase.withValues(
                                    alpha: 0.4,
                                  ),
                                  blurRadius: 45,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                behavior: HitTestBehavior.translucent,
                                onTap: () => setState(() => isAnalyticsSelected = true),
                                child: Center(
                                  child: Text(
                                    'Analytics',
                                    style: AppFonts.medium16(
                                      font: AppFontFamily.poppins,
                                      color: isAnalyticsSelected
                                          ? AppColors.black
                                          : AppColors.whiteText,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                behavior: HitTestBehavior.translucent,
                                onTap: () => setState(() => isAnalyticsSelected = false),
                                child: Center(
                                  child: Text(
                                    'Improvements',
                                    style: AppFonts.medium16(
                                      font: AppFontFamily.poppins,
                                      color: !isAnalyticsSelected
                                          ? AppColors.black
                                          : AppColors.whiteText,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (state.fullContent != null &&
                      (state.fullContent!.analytics.isNotEmpty ||
                          state.fullContent!.improvements.isNotEmpty))
                    isAnalyticsSelected
                        ? AnalyticsWidget(analytics: state.fullContent!.analytics)
                        : ImprovementsWidget(improvements: state.fullContent!.improvements)
                  else
                    const SizedBox.shrink(),
                  64.verticalSpace,
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
