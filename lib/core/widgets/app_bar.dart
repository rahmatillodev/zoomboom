import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/theme/fonts.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showTitle;
  final bool showBackButton;
  final VoidCallback? onPressed;

  const AppBarWidget({
    this.title = 'macrochef',
    this.showTitle = true,
    this.showBackButton = false,
    super.key,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: false,
      automaticallyImplyLeading: showBackButton,
      titleSpacing: 24.w,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: AppFonts.bold16(),
      title: showTitle ? Text(title ?? 'macrochef') : null,
      actionsPadding: EdgeInsets.only(right: 24.w),
      leading: onPressed != null
          ? IconButton(
              onPressed: onPressed,
              icon: const Icon(Icons.arrow_back_ios_new_outlined),
            )
          : null,
    );
  }

  @override
  Size get preferredSize => AppBar().preferredSize;
}
