import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:video_player/video_player.dart';
import 'package:zoom_boom/core/navigation/routes.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/core/widgets/app_buttons.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
import 'package:zoom_boom/features/upload/presentation/bloc/upload_bloc.dart';
import 'package:zoom_boom/features/upload/presentation/widgets/input_field_widget.dart';
import 'package:zoom_boom/features/upload/presentation/widgets/select_platform_widget.dart';
import 'package:zoom_boom/features/upload/presentation/widgets/video_upload_widget.dart';

class UploadPage extends StatefulWidget {
  const UploadPage({super.key});

  @override
  State<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends State<UploadPage> {
  String selectedPlatform = 'TikTok';

  final titleController = TextEditingController();
  final hashtagController = TextEditingController();
  final audienceController = TextEditingController();
  final goalController = TextEditingController();

  bool isVideoUploaded = false;
  File? videoFile;

  final bool _videoInitialized = false;
  late final VideoPlayerController _videoController;

  void _stopVideo() {
    if (_videoInitialized) {
      _videoController.pause();
      _videoController.setVolume(0.0);
      _videoController.setLooping(false);
    }
  }

  void handleVideoUpload({required bool status}) {
    setState(() {
      isVideoUploaded = status;
    });
  }

  Future<void> handleAnalyzeVideo() async {
    if (videoFile != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final mixpanel = DependenciesScope.of(context).analyticsReporter;

        mixpanel.logEvent(
            event: UploadPageVideoAnalyzeButtonPressed(
          videoTitle: titleController.text.trim(),
          hashtags: hashtagController.text.trim().split(',').join(','),
          socialApp: selectedPlatform,
          audience: audienceController.text.trim(),
          goal: goalController.text.trim(),
        ));
      });
      context.read<UploadBloc>().add(
            UploadEvent.analyzeVideo(
              videoFile: videoFile!,
              videoTitle: titleController.text.trim(),
              hashtags: hashtagController.text.trim().split(','),
              socialApp: selectedPlatform,
              audience: audienceController.text.trim(),
              goal: goalController.text.trim(),
            ),
          );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please upload a video first')),
      );
    }
  }

  void handleFileUploaded({required File file}) {
    setState(() {
      videoFile = file;
    });
  }

  @override
  void dispose() {
    _stopVideo();
    titleController.dispose();
    hashtagController.dispose();
    audienceController.dispose();
    goalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.almostBlack,
      appBar: AppBar(
        title: const AppBackButton(),
        automaticallyImplyLeading: false,
        surfaceTintColor: AppColors.transparent,
        centerTitle: false,
        backgroundColor: AppColors.almostBlack,
      ),
      body: BlocConsumer<UploadBloc, UploadState>(
        listener: (context, state) {
          if (state.isLoading) {
            context.pushReplacementRoute(
              AppRoutes.progressPage(context, videoFile!),
            );
          }
        },
        builder: (context, state) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text(
                    'Input Details',
                    style: AppFonts.semibold32(font: AppFontFamily.kumbhSans),
                  ),
                  24.verticalSpace,
                  VideoUploadWidget(
                    onUploadComplete: (status) => handleVideoUpload(status: status),
                    onFileUploaded: (file) => handleFileUploaded(file: file),
                  ),
                  24.verticalSpace,
                  InputFieldWidget(
                    label: 'Video Title',
                    hint: 'Write title of the video',
                    icon: LucideIcons.pencilLine400,
                    controller: titleController,
                  ),
                  12.verticalSpace,
                  InputFieldWidget(
                    label: 'Hashtags',
                    hint: 'e.g.#sunsets,#fyp,#viral,#entertainment',
                    icon: LucideIcons.hash400,
                    controller: hashtagController,
                  ),
                  12.verticalSpace,
                  SelectPlatformWidget(
                    selectedPlatform: selectedPlatform,
                    onPlatformSelected: (index) {
                      setState(() {
                        selectedPlatform = index;
                      });
                    },
                  ),
                  12.verticalSpace,
                  InputFieldWidget(
                    label: 'Audience',
                    hint: 'e.g. Gen Z, Moms, Young Professionals',
                    icon: LucideIcons.users400,
                    controller: audienceController,
                  ),
                  12.verticalSpace,
                  InputFieldWidget(
                    label: 'Goal',
                    hint: 'e.g. Entertain, Educate, Promote product',
                    icon: LucideIcons.crosshair400,
                    controller: goalController,
                  ),
                  24.verticalSpace,
                  SizedBox(
                    width: double.infinity,
                    child: AppPrimaryButton(
                      onPressed: handleAnalyzeVideo,
                      text: 'Analyze Video',
                      disabled: !isVideoUploaded,
                    ),
                  ),
                  100.verticalSpace,
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
