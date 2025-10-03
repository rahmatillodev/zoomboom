import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:zoom_boom/core/constant/generated/assets.gen.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/core/widgets/app_bar.dart';
import 'package:zoom_boom/features/app/initializer/presentation/bloc/initializer_bloc.dart';

/// The status page widget
class AppStatusPage extends StatefulWidget {
  /// The title of the status page
  final String? title;

  /// The style of the title
  final TextStyle? titleStyle;

  /// The description of the status page
  final String? description;

  /// The style of the description
  final TextStyle? descriptionStyle;

  /// The callback to be called when the retry button is pressed
  final VoidCallback? onRetryAgain;

  /// The icon of the status page
  final String icon;

  /// The text of the button
  final String? buttonText;

  /// Whether to show the app bar
  final bool showAppBar;

  /// The action buttons
  final List<Widget>? buttons;

  /// The size of the icon
  final double? iconHeight;

  /// The size of the icon
  final double? iconWidth;

  /// The space between the icon and the title
  final double? iconTitleSpace;

  /// The constructor
  const AppStatusPage._({
    required this.icon,
    this.iconHeight,
    this.iconWidth,
    this.title,
    this.titleStyle,
    this.description,
    this.descriptionStyle,
    this.onRetryAgain,
    this.buttonText,
    this.showAppBar = true,
    this.buttons,
    this.iconTitleSpace,
  });

  /// The no internet factory constructor
  factory AppStatusPage.noInternet({
    required BuildContext context,
  }) =>
      AppStatusPage._(
        icon: Assets.illustrations.emptySearch,
        title: 'you_are_offline',
        description: 'try_again_message',
        onRetryAgain: () {
          context.read<InitializerBloc>().add(
                const InitializerEvent.checkStatus(),
              );
        },
      );

  /// The server error factory constructor
  factory AppStatusPage.serverError({
    required BuildContext context,
  }) =>
      AppStatusPage._(
        icon: Assets.illustrations.emptySearch,
        title: 'something_went_wrong',
        description: 'there_was_a_problem',
        onRetryAgain: () {
          context.read<InitializerBloc>().add(
                const InitializerEvent.checkStatus(),
              );
        },
      );

  /// The no shares factory constructor
  factory AppStatusPage.noRecentSearches() => AppStatusPage._(
        icon: Assets.illustrations.emptySearch,
        title: 'Empty space !!',
        description: 'Who’s the first person you want to find?',
        showAppBar: false,
      );

  /// The no shares factory constructor
  factory AppStatusPage.emptySearch() => AppStatusPage._(
        icon: Assets.icons.apple,
        iconHeight: 28.h,
        iconWidth: 28.h,
        titleStyle: AppFonts.bold16(),
        descriptionStyle: AppFonts.bold16(),
        iconTitleSpace: 8.h,
        title: 'One name, endless possibilities.',
        description: 'Start searching now!',
        showAppBar: false,
      );

  /// The no info factory constructor
  factory AppStatusPage.emptyInfo() => AppStatusPage._(
        icon: Assets.icons.apple,
        iconHeight: 28.h,
        iconWidth: 28.h,
        titleStyle: AppFonts.bold16(),
        descriptionStyle: AppFonts.bold16(),
        iconTitleSpace: 8.h,
        title: 'Looks like this info is playing hide and seek.',
        description: "Let's try again!",
        showAppBar: false,
      );

  /// The custom error factory constructor
  factory AppStatusPage.customError({
    required String title,
    required String description,
    required VoidCallback onRetryAgain,
    String? buttonText,
    bool showAppBar = true,
    List<Widget>? buttons,
    double? iconHeight,
    double? iconWidth,
  }) =>
      AppStatusPage._(
        icon: Assets.illustrations.emptySearch,
        title: title,
        description: description,
        onRetryAgain: onRetryAgain,
        buttonText: buttonText,
        showAppBar: showAppBar,
        buttons: buttons,
        iconHeight: iconHeight,
        iconWidth: iconWidth,
      );

  @override
  State<AppStatusPage> createState() => _AppStatusPageState();
}

class _AppStatusPageState extends State<AppStatusPage> {
  @override
  Widget build(BuildContext context) {
    return widget.showAppBar ? _bodyWithScaffold : _bodyWithoutScaffold;
  }

  Widget get _bodyWithScaffold {
    return Scaffold(
      backgroundColor: AppColors.deepPurple.withValues(
        alpha: 0.98,
      ),
      appBar: const AppBarWidget(),
      body: _bodyWithoutScaffold,
    );
  }

  Widget get _bodyWithoutScaffold {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        SvgPicture.asset(
          widget.icon,
          height: widget.iconHeight ?? 200.h,
          width: widget.iconWidth ?? 200.h,
        ),
        widget.iconTitleSpace?.verticalSpace ?? 32.verticalSpace,
        Text(
          widget.title ?? '',
          style: widget.titleStyle ?? AppFonts.bold16(),
          textAlign: TextAlign.center,
        ),
        Text(
          widget.description ?? '',
          style: widget.descriptionStyle ?? AppFonts.bold16(),
          textAlign: TextAlign.center,
        ),
        const Spacer(flex: 3),
        if (widget.buttons != null) ...[
          16.verticalSpace,
          ...widget.buttons!,
        ],
      ],
    );
  }
}
