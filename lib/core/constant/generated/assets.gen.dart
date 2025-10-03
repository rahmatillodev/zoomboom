/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/activity.png
  AssetGenImage get activity =>
      const AssetGenImage('assets/icons/activity.png');

  /// File path: assets/icons/apple.svg
  String get apple => 'assets/icons/apple.svg';

  /// File path: assets/icons/google.svg
  String get google => 'assets/icons/google.svg';

  /// File path: assets/icons/pen.png
  AssetGenImage get pen => const AssetGenImage('assets/icons/pen.png');

  /// File path: assets/icons/star.png
  AssetGenImage get star => const AssetGenImage('assets/icons/star.png');

  /// File path: assets/icons/tiktok.png
  AssetGenImage get tiktok => const AssetGenImage('assets/icons/tiktok.png');

  /// List of all assets
  List<dynamic> get values => [activity, apple, google, pen, star, tiktok];
}

class $AssetsIllustrationsGen {
  const $AssetsIllustrationsGen();

  /// File path: assets/illustrations/Gift_box.png
  AssetGenImage get giftBox =>
      const AssetGenImage('assets/illustrations/Gift_box.png');

  /// File path: assets/illustrations/cosmos.png
  AssetGenImage get cosmos =>
      const AssetGenImage('assets/illustrations/cosmos.png');

  /// File path: assets/illustrations/empty_search.svg
  String get emptySearch => 'assets/illustrations/empty_search.svg';

  /// File path: assets/illustrations/gift.png
  AssetGenImage get gift =>
      const AssetGenImage('assets/illustrations/gift.png');

  /// File path: assets/illustrations/person.png
  AssetGenImage get person =>
      const AssetGenImage('assets/illustrations/person.png');

  /// File path: assets/illustrations/user.png
  AssetGenImage get user =>
      const AssetGenImage('assets/illustrations/user.png');

  /// List of all assets
  List<dynamic> get values => [
    giftBox,
    cosmos,
    emptySearch,
    gift,
    person,
    user,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/logo.png
  AssetGenImage get logo => const AssetGenImage('assets/images/logo.png');

  /// File path: assets/images/logo_name.png
  AssetGenImage get logoName =>
      const AssetGenImage('assets/images/logo_name.png');

  /// File path: assets/images/onbording_screen_image.png
  AssetGenImage get onbordingScreenImage =>
      const AssetGenImage('assets/images/onbording_screen_image.png');

  /// File path: assets/images/splash.png
  AssetGenImage get splash => const AssetGenImage('assets/images/splash.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    logo,
    logoName,
    onbordingScreenImage,
    splash,
  ];
}

class $AssetsJsonGen {
  const $AssetsJsonGen();

  /// File path: assets/json/onboarding_questions.json
  String get onboardingQuestions => 'assets/json/onboarding_questions.json';

  /// File path: assets/json/privacy_policy.json
  String get privacyPolicy => 'assets/json/privacy_policy.json';

  /// File path: assets/json/terms_and_conditions.json
  String get termsAndConditions => 'assets/json/terms_and_conditions.json';

  /// List of all assets
  List<String> get values => [
    onboardingQuestions,
    privacyPolicy,
    termsAndConditions,
  ];
}

class $AssetsVideosGen {
  const $AssetsVideosGen();

  /// File path: assets/videos/loading.gif
  AssetGenImage get loading => const AssetGenImage('assets/videos/loading.gif');

  /// File path: assets/videos/process.mp4
  String get process => 'assets/videos/process.mp4';

  /// List of all assets
  List<dynamic> get values => [loading, process];
}

class Assets {
  const Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsIllustrationsGen illustrations =
      $AssetsIllustrationsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsJsonGen json = $AssetsJsonGen();
  static const $AssetsVideosGen videos = $AssetsVideosGen();
}

class AssetGenImage {
  const AssetGenImage(this._assetName, {this.size, this.flavors = const {}});

  final String _assetName;

  final Size? size;
  final Set<String> flavors;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
