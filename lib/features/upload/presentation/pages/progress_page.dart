import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';
import 'package:zoom_boom/core/constant/generated/assets.gen.dart';
import 'package:zoom_boom/core/navigation/routes.dart';
import 'package:zoom_boom/core/services/ai/info_seek_ai.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/core/utils/extensions.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
import 'package:zoom_boom/features/upload/presentation/bloc/upload_bloc.dart';

class ProgressPage extends StatefulWidget {
  final File videoFile;
  const ProgressPage({required this.videoFile, super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  double _progress = 0.0;
  bool _videoInitialized = false;
  bool _isRedirected = false;
  bool _hasVideoUploaded = false;
  bool _hasContentUploaded = false;

  late VideoPlayerController _videoController;
  FinalVideoAnalysisResult? _result;
  Timer? _timer;

  @override
  void initState() {
    _initVideo();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mixpanel = DependenciesScope.of(context).analyticsReporter;
      mixpanel.logEvent(event: const ProgressPageVideoAnalyzingStarted());
    });
    _simulateProgress();
  }

  void _simulateProgress() {
    const totalDuration = Duration(seconds: 40);
    const tick = Duration(milliseconds: 500);
    final totalTicks = totalDuration.inMilliseconds ~/ tick.inMilliseconds;

    var currentTick = 0;

    _timer = Timer.periodic(tick, (timer) {
      if (_isRedirected) {
        timer.cancel();
        return;
      }

      setState(() {
        currentTick++;
        _progress = (currentTick / totalTicks) * 0.99;
        if (_progress > 0.99) _progress = 0.99;
      });
    });
  }

  void _navigateToDetailPage(String contentId) {
    if (_isRedirected) return;
    _isRedirected = true;
    _timer?.cancel();

    final mixpanel = DependenciesScope.of(context).analyticsReporter;
    mixpanel.logEvent(event: const ProjectDetailPageFromProgressPageViewed());
    context.pushReplacementRoute(
      AppRoutes.detailPage(context, contentId, isFromProgressPage: true),
    );
  }

  void _initVideo() {
    _videoController = VideoPlayerController.asset(Assets.videos.process)
      ..setLooping(true)
      ..setVolume(1.0)
      ..initialize().then((_) {
        setState(() => _videoInitialized = true);
        _videoController.play();
      });
  }

  @override
  void dispose() {
    _videoController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  String get statusMessage {
    if (_progress < 0.3) {
      return 'Processing in progress...';
    } else if (_progress < 0.4) {
      return 'Warming up the engines...';
    } else if (_progress < 0.5) {
      return 'Almost there! Don’t close the app';
    } else if (_progress < 1) {
      return 'Done!';
    } else {
      return 'Processing in progress...';
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: BlocListener<UploadBloc, UploadState>(
        listener: (context, state) {
          // 1) Capture AI analysis result once
          if (state.result != null && _result == null) {
            setState(() {
              _result = state.result as FinalVideoAnalysisResult?;
            });
            setState(() {
              _progress = 1.0;
            });
          }

          // 2) Upload video file once
          if (_result != null && state.videoUrl == null && !_hasVideoUploaded) {
            _hasVideoUploaded = true;
            context.read<UploadBloc>().add(
                  UploadEvent.uploadContentVideoFile(
                    videoFile: widget.videoFile,
                  ),
                );
          }
          if (state.successMessage == 'Video uploaded successfully' &&
              state.videoUrl != null &&
              !_hasContentUploaded) {
            _hasContentUploaded = true;
            context.read<UploadBloc>().add(
                  UploadEvent.uploadContent(
                    videoUrl: state.videoUrl!,
                    videoTitle: _result!.caption,
                    hashtags: _result!.hastags,
                    viralityScore: _result!.viralityScore!,
                    audience: _result!.audience,
                    goal: _result!.goal,
                  ),
                );
          }

          if (state.successMessage == 'Content created successfully' && state.contentId != null) {
            final mixpanel = DependenciesScope.of(context).analyticsReporter;
            mixpanel.logEvent(event: const ProgressPageVideoAnalyzingEnded());
            context.read<UploadBloc>().add(
                  UploadEvent.uploadContentAnalytics(
                    contentId: state.contentId!,
                    analytics: _result!.analytics,
                  ),
                );
            context.read<UploadBloc>().add(
                  UploadEvent.uploadContentImprovements(
                    contentId: state.contentId!,
                    improvements: _result!.improvements,
                  ),
                );
            _navigateToDetailPage(state.contentId!);
          }

          // 5) Handle error
          if (state.errorMessage != null && !_isRedirected) {
            final mixpanel = DependenciesScope.of(context).analyticsReporter;
            mixpanel.logEvent(event: ProgressPageVideoAnalyzingFailed(state.errorMessage!));
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Sorry, an error occurred, please try again later.',
                  style: AppFonts.medium18(font: AppFontFamily.poppins),
                ),
              ),
            );

            context.popRoute<void>();
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.black,
          body: SizedBox(
            width: context.width,
            child: Column(
              children: [
                const Spacer(),
                Container(
                  width: 52.w,
                  height: 52.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.almostBlack,
                    border: Border.all(),
                    shape: BoxShape.circle,
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.lightGreen,
                        blurRadius: 2,
                      ),
                    ],
                  ),
                  child: Assets.icons.star.image(width: 30.w, height: 30.h),
                ),
                12.verticalSpace,
                Text(
                  'Analyzing Video',
                  style: AppFonts.semibold32(font: AppFontFamily.kumbhSans),
                ),
                12.verticalSpace,
                Text(
                  statusMessage,
                  style: AppFonts.medium14(
                    font: AppFontFamily.poppins,
                    color: AppColors.greyText,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: context.width * 0.85,
                  height: 240.h,
                  child: _videoInitialized
                      ? VideoPlayer(_videoController)
                      : const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.lightGreen,
                          ),
                        ),
                ),
                const Spacer(),
                Text(
                  '${(_progress * 100).toInt()}%',
                  style: AppFonts.regular64(font: AppFontFamily.kronaOne),
                ),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: AppFonts.medium14(
                      font: AppFontFamily.poppins,
                      color: AppColors.greyText,
                    ),
                    children: [
                      const TextSpan(
                        text: 'Keep it open – your video is getting \nthe ',
                      ),
                      TextSpan(
                        text: 'VIP treatment!',
                        style: AppFonts.bold14(
                          font: AppFontFamily.poppins,
                          color: AppColors.greyText,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
