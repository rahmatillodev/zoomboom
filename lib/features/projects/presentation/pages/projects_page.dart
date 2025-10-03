import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:zoom_boom/core/constant/generated/assets.gen.dart';
import 'package:zoom_boom/core/navigation/routes.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
import 'package:zoom_boom/features/projects/presentation/bloc/content_bloc.dart';
import 'package:zoom_boom/features/projects/presentation/widgets/video_thumbnail_widget.dart';

class ProjectsPage extends StatefulWidget {
  const ProjectsPage({super.key});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mixpanel = DependenciesScope.of(context).analyticsReporter;
      mixpanel.logEvent(event: const HomePageViewed());
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: AppColors.almostBlack,
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                backgroundColor: AppColors.almostBlack,
                surfaceTintColor: AppColors.transparent,
                automaticallyImplyLeading: false,
                expandedHeight: 80.h,
                flexibleSpace: FlexibleSpaceBar(
                  titlePadding: EdgeInsetsDirectional.only(bottom: 12.h),
                  title: Text(
                    'ZoomBoom',
                    style: AppFonts.semibold24(font: AppFontFamily.kumbhSans),
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                sliver: SliverList(
                  delegate: SliverChildListDelegate.fixed([
                    12.verticalSpace,
                    InkWell(
                      onTap: () {
                        final mixpanel = DependenciesScope.of(context).analyticsReporter;
                        mixpanel.logEvent(event: const UploadPageFromHomePageViewed());
                        context.pushRoute(AppRoutes.uploadPage(context));
                      },
                      child: Container(
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          color: AppColors.deepPurple,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
                              decoration: BoxDecoration(
                                color: AppColors.darkGreen,
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: Icon(
                                LucideIcons.sparkles500,
                                color: AppColors.lightGreen,
                                size: 34.sp,
                              ),
                            ),
                            12.horizontalSpace,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Analyze Video',
                                  style: AppFonts.medium20(font: AppFontFamily.poppins),
                                ),
                                4.verticalSpace,
                                Text(
                                  'Upload your video for analysis',
                                  style: AppFonts.semibold12(color: AppColors.darkGrey),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    48.verticalSpace,
                    Text(
                      'Recent Projects',
                      style: AppFonts.medium24(font: AppFontFamily.poppins),
                    ),
                    24.verticalSpace,
                  ]),
                ),
              ),
              BlocBuilder<ContentBloc, ContentState>(
                builder: (context, state) {
                  if (state.isLoading) {
                    return const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }
                  if (state.userContents == null || state.userContents!.isEmpty) {
                    return SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Assets.illustrations.user.image(
                              height: 150.h,
                              width: 150.w,
                              fit: BoxFit.contain,
                            ),
                            8.verticalSpace,
                            Text(
                              'Our AI lab is waiting to analyze your genius.',
                              style: AppFonts.semibold12(color: AppColors.darkGrey),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  return SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final project = state.userContents?[index];
                          final viralityScore = (state.userContents![index].viralityScore) / 10;
                          return Padding(
                            padding: EdgeInsets.only(bottom: 24.h),
                            child: InkWell(
                              onTap: () {
                                final mixpanel = DependenciesScope.of(context).analyticsReporter;
                                mixpanel.logEvent(event: const ProjectDetailFromHomePageViewed());
                                context.pushRoute(AppRoutes.detailPage(context, project.id));
                              },
                              child: Row(
                                children: [
                                  Container(
                                    width: 80.w,
                                    height: 110.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                    child: VideoThumbnailWidget(
                                      videoUrl: project?.videoUrl ?? '',
                                    ),
                                  ),
                                  24.horizontalSpace,
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          project!.videoCaption,
                                          style: AppFonts.medium16(
                                            font: AppFontFamily.poppins,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                        ),
                                        4.verticalSpace,
                                        Text(
                                          project.videoHashtags,
                                          style: AppFonts.medium12(
                                            color: AppColors.greyText,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 2,
                                        ),
                                        8.verticalSpace,
                                        TweenAnimationBuilder<double>(
                                          tween: Tween<double>(
                                            begin: 0.0,
                                            end: viralityScore / 10,
                                          ),
                                          duration: const Duration(milliseconds: 500),
                                          curve: Curves.easeInOut,
                                          builder: (context, animatedValue, child) {
                                            return LinearProgressIndicator(
                                              value: animatedValue,
                                              backgroundColor: AppColors.darkBackground,
                                              color: viralityScore > 0.5
                                                  ? AppColors.lightGreen
                                                  : AppColors.brightRed,
                                              minHeight: 8.h,
                                              borderRadius: BorderRadius.circular(10.r),
                                            );
                                          },
                                        ),
                                        8.verticalSpace,
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 10.w,
                                            vertical: 2.h,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(6.r),
                                            color: viralityScore > 0.5
                                                ? AppColors.lightGreenBase.withValues(alpha: 0.3)
                                                : AppColors.brightRed.withValues(alpha: 0.2),
                                            border: Border.all(
                                              color: viralityScore > 0.5
                                                  ? AppColors.lightGreenBase
                                                  : AppColors.brightRed,
                                              width: 1.w,
                                            ),
                                          ),
                                          child: Text(
                                            viralityScore > 0.5
                                                ? 'Needs Improvement'
                                                : 'Ready to go viral',
                                            style: AppFonts.semibold10(
                                              color: viralityScore > 0.5
                                                  ? AppColors.lightGreenBase
                                                  : AppColors.brightRed,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        childCount: state.userContents!.length,
                      ),
                    ),
                  );
                },
              ),
              SliverToBoxAdapter(child: 20.verticalSpace),
            ],
          )),
    );
  }
}
