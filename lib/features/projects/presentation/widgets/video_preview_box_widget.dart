// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:video_player/video_player.dart';

// class VideoPreviewBoxWidget extends StatefulWidget {
//   final String videoUrl;

//   const VideoPreviewBoxWidget({required this.videoUrl, super.key});

//   @override
//   State<VideoPreviewBoxWidget> createState() => _VideoPreviewBoxWidgetState();
// }

// class _VideoPreviewBoxWidgetState extends State<VideoPreviewBoxWidget> {
//   late VideoPlayerController _controller;
//   bool _isInitialized = false;

//   @override
//   void initState() {
//     super.initState();
//     _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
//       ..initialize().then((_) {
//         setState(() {
//           _isInitialized = true;
//         });
//       });

//     _controller.addListener(() {
//       if (_controller.value.position >= _controller.value.duration &&
//           !_controller.value.isPlaying) {
//         setState(() {});
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   void _togglePlayPause() {
//     setState(() {
//       if (_controller.value.isPlaying) {
//         _controller.pause();
//       } else {
//         if (_controller.value.position >= _controller.value.duration) {
//           _controller.seekTo(Duration.zero);
//         }
//         _controller.play();
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 100.w,
//       height: 150.h,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(8.r),
//         border: Border.all(color: Colors.greenAccent, width: 0.5),
//       ),
//       clipBehavior: Clip.antiAlias,
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           /// Video player
//           if (_isInitialized)
//             AspectRatio(
//               aspectRatio: _controller.value.aspectRatio,
//               child: VideoPlayer(_controller),
//             )
//           else
//             const Center(child: CircularProgressIndicator()),

//           /// Play/Pause tugmasi
//           GestureDetector(
//             onTap: _togglePlayPause,
//             child: _controller.value.isPlaying
//                 ? null
//                 : Container(
//                     width: 40,
//                     height: 40,
//                     decoration: const BoxDecoration(
//                       color: Colors.black45,
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.play_arrow,
//                       color: Colors.white,
//                     ),
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';

class VideoPreviewBoxWidget extends StatefulWidget {
  final String videoUrl;

  const VideoPreviewBoxWidget({required this.videoUrl, super.key});

  @override
  State<VideoPreviewBoxWidget> createState() => _VideoPreviewBoxWidgetState();
}

class _VideoPreviewBoxWidgetState extends State<VideoPreviewBoxWidget> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        setState(() {
          _isInitialized = true;
        });
      });

    // Listener: video tugaganini aniqlash
    _controller.addListener(() {
      if (_controller.value.position >= _controller.value.duration &&
          !_controller.value.isPlaying) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _togglePlayPause() async {
    if (_controller.value.isPlaying) {
      await _controller.pause();
    } else {
      // Video tugagan bo‘lsa, boshidan qo‘yish
      if (_controller.value.position >= _controller.value.duration) {
        await _controller.seekTo(Duration.zero);
      }
      await _controller.play();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      height: 150.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.greenAccent, width: 0.5),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        alignment: Alignment.center,
        children: [
          /// Video player (BoxFit.cover bilan)
          if (_isInitialized)
            FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _controller.value.size.width,
                height: _controller.value.size.height,
                child: VideoPlayer(_controller),
              ),
            )
          else
            const Center(child: CircularProgressIndicator()),

          GestureDetector(
            onTap: _togglePlayPause,
            child: _controller.value.isPlaying
                ? null
                : Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Colors.black45,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.play_arrow,
                      color: Colors.white,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
