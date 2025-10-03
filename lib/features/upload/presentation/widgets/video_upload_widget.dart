import 'dart:io';
import 'dart:math';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:video_player/video_player.dart';
import 'package:zoom_boom/core/navigation/routes.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
import 'package:zoom_boom/features/upload/presentation/widgets/upload_bottom_sheet.dart';

class VideoUploadWidget extends StatefulWidget {
  final ValueChanged<bool> onUploadComplete;
  final ValueChanged<File> onFileUploaded;

  const VideoUploadWidget(
      {required this.onUploadComplete, required this.onFileUploaded, super.key});

  @override
  State<VideoUploadWidget> createState() => _VideoUploadWidgetState();
}

class _VideoUploadWidgetState extends State<VideoUploadWidget>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  File? _videoFile;
  VideoPlayerController? _controller;
  bool _isLoading = false;
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  Future<bool> askPermission() async {
    var isGranted = false;
    final status = await Permission.storage.request();
    if (status.isDenied) {
      return isGranted = false;
    } else if (status.isPermanentlyDenied) {
      _showAlert(
        title: 'Please grant videos access',
        content: 'Please grant videos access to continue',
      );
    } else {
      return isGranted = true;
    }
    return isGranted;
  }

  void _showAlert({required String title, required String content}) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: Text(
            title,
            style: AppFonts.semibold18(),
          ),
          content: Text(
            content,
            style: AppFonts.regular16(),
          ),
          actions: [
            TextButton(
              child: Text(
                'Open Settings',
                style: AppFonts.medium18(),
              ),
              onPressed: () {
                openAppSettings();
                context.popRoute<void>();
              },
            ),
            TextButton(
              child: Text(
                'Close',
                style: AppFonts.medium18(),
              ),
              onPressed: () {
                context.popRoute<void>();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _pickVideo(BuildContext context) async {
    final picker = ImagePicker();
    final mixpanel = DependenciesScope.of(context).analyticsReporter;
    await mixpanel.logEvent(event: const UploadPageVideoUploadStarted());

    final pickedFile = await picker.pickVideo(source: ImageSource.gallery);
    setState(() => _isLoading = true);

    if (pickedFile != null) {
      final file = File(pickedFile.path);

      await _controller?.dispose();
      final tempController = VideoPlayerController.file(file);

      await tempController.initialize();
      final duration = tempController.value.duration;

      if (duration.inSeconds > 60) {
        await _showLongVideoBottomSheet();
        setState(() {
          _videoFile = null;
          _controller = null;
          _isLoading = false;
        });
        widget.onUploadComplete(false);
        await tempController.dispose();
        if (!context.mounted) return;
        final mixpanel = DependenciesScope.of(context).analyticsReporter;
        await mixpanel.logEvent(event: UploadPageVideoUploadFailed('Video is too long'));
        return;
      }

      _controller = tempController;
      await _controller!.setLooping(true);
      await _controller!.initialize();

      setState(() {
        _videoFile = file;
        _isLoading = false;
      });

      widget.onUploadComplete(true);
      widget.onFileUploaded(file);
      if (!context.mounted) return;
      final mixpanel = DependenciesScope.of(context).analyticsReporter;
      await mixpanel.logEvent(event: UploadPageVideoUploadEnded(file.path));
    } else {
      setState(() => _isLoading = false);
      widget.onUploadComplete(false);
      if (!context.mounted) return;
      final mixpanel = DependenciesScope.of(context).analyticsReporter;
      await mixpanel.logEvent(event: const UploadPageVideoUploadCanceled());
      return;
    }
  }

  Future<void> _showLongVideoBottomSheet() async {
    setState(() => _isLoading = false);
    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.deepPurple,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) {
        return const UploadBottomSheet();
      },
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _animationController.dispose();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Container(
        height: 200.h,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.deepPurple,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: const Center(
          child: LinearProgressIndicator(
            color: AppColors.lightGreen,
            backgroundColor: AppColors.darkGrey,
          ),
        ),
      );
    }

    if (_videoFile != null && _controller != null && _controller!.value.isInitialized) {
      return GestureDetector(
          onTap: () {
            if (_controller!.value.isPlaying) {
              _controller!.pause();
            } else {
              _controller!.play();
            }
            setState(() {});
          },
          child: Container(
            height: 200.h,
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: AppColors.lightGreen, width: 0.5),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: AspectRatio(
                aspectRatio: _controller!.value.aspectRatio,
                child: Stack(
                  children: [
                    VideoPlayer(_controller!),
                    if (!_controller!.value.isPlaying)
                      const Center(
                        child: Icon(
                          Icons.play_circle_fill,
                          size: 64,
                          color: Colors.white70,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ));
    }

    return GestureDetector(
      onTap: () async {
        final isGranted = await askPermission();
        if (isGranted) {
          setState(() => _isLoading = true);
          if (!context.mounted) return;
          await _pickVideo(context);
        }
      },
      child: DottedBorder(
        options: RoundedRectDottedBorderOptions(
          color: AppColors.greyText,
          radius: Radius.circular(8.r),
          dashPattern: [8, 4],
        ),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 20.h),
          color: AppColors.deepPurple,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                children: [
                  SizedBox(
                    width: 80.w,
                    height: 80.w,
                    child: AnimatedBuilder(
                      animation: _animationController,
                      builder: (_, child) {
                        return Transform.rotate(
                          angle: _animationController.value * 2 * pi,
                          child: child,
                        );
                      },
                      child: DottedBorder(
                        options: RoundedRectDottedBorderOptions(
                          color: Colors.green,
                          dashPattern: [8, 4],
                          strokeWidth: 2,
                          radius: Radius.circular(64.r),
                        ),
                        child: const SizedBox.expand(),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(24.w),
                    child: Icon(
                      LucideIcons.folderUp,
                      size: 32.w,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
              8.verticalSpace,
              Text(
                'Upload & Go Viral',
                style: AppFonts.regular20(font: AppFontFamily.poppins),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
