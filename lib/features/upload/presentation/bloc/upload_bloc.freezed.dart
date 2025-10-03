// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$UploadEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String videoUrl,
            String videoTitle,
            List<String> hashtags,
            int viralityScore,
            String audience,
            String goal)
        uploadContent,
    required TResult Function(File videoFile) uploadContentVideoFile,
    required TResult Function(String contentId, FinalVideoAnalytics analytics)
        uploadContentAnalytics,
    required TResult Function(
            String contentId, FinalVideoImprovements improvements)
        uploadContentImprovements,
    required TResult Function(
            File videoFile,
            String videoTitle,
            List<String> hashtags,
            String socialApp,
            String audience,
            String goal)
        analyzeVideo,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String videoUrl, String videoTitle, List<String> hashtags,
            int viralityScore, String audience, String goal)?
        uploadContent,
    TResult? Function(File videoFile)? uploadContentVideoFile,
    TResult? Function(String contentId, FinalVideoAnalytics analytics)?
        uploadContentAnalytics,
    TResult? Function(String contentId, FinalVideoImprovements improvements)?
        uploadContentImprovements,
    TResult? Function(File videoFile, String videoTitle, List<String> hashtags,
            String socialApp, String audience, String goal)?
        analyzeVideo,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String videoUrl, String videoTitle, List<String> hashtags,
            int viralityScore, String audience, String goal)?
        uploadContent,
    TResult Function(File videoFile)? uploadContentVideoFile,
    TResult Function(String contentId, FinalVideoAnalytics analytics)?
        uploadContentAnalytics,
    TResult Function(String contentId, FinalVideoImprovements improvements)?
        uploadContentImprovements,
    TResult Function(File videoFile, String videoTitle, List<String> hashtags,
            String socialApp, String audience, String goal)?
        analyzeVideo,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_UploadContent value) uploadContent,
    required TResult Function(_UploadContentVideoFile value)
        uploadContentVideoFile,
    required TResult Function(_UploadContentAnalytics value)
        uploadContentAnalytics,
    required TResult Function(_UploadContentImprovements value)
        uploadContentImprovements,
    required TResult Function(_AnalyzeVideo value) analyzeVideo,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_UploadContent value)? uploadContent,
    TResult? Function(_UploadContentVideoFile value)? uploadContentVideoFile,
    TResult? Function(_UploadContentAnalytics value)? uploadContentAnalytics,
    TResult? Function(_UploadContentImprovements value)?
        uploadContentImprovements,
    TResult? Function(_AnalyzeVideo value)? analyzeVideo,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_UploadContent value)? uploadContent,
    TResult Function(_UploadContentVideoFile value)? uploadContentVideoFile,
    TResult Function(_UploadContentAnalytics value)? uploadContentAnalytics,
    TResult Function(_UploadContentImprovements value)?
        uploadContentImprovements,
    TResult Function(_AnalyzeVideo value)? analyzeVideo,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UploadEventCopyWith<$Res> {
  factory $UploadEventCopyWith(
          UploadEvent value, $Res Function(UploadEvent) then) =
      _$UploadEventCopyWithImpl<$Res, UploadEvent>;
}

/// @nodoc
class _$UploadEventCopyWithImpl<$Res, $Val extends UploadEvent>
    implements $UploadEventCopyWith<$Res> {
  _$UploadEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$UploadContentImplCopyWith<$Res> {
  factory _$$UploadContentImplCopyWith(
          _$UploadContentImpl value, $Res Function(_$UploadContentImpl) then) =
      __$$UploadContentImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {String videoUrl,
      String videoTitle,
      List<String> hashtags,
      int viralityScore,
      String audience,
      String goal});
}

/// @nodoc
class __$$UploadContentImplCopyWithImpl<$Res>
    extends _$UploadEventCopyWithImpl<$Res, _$UploadContentImpl>
    implements _$$UploadContentImplCopyWith<$Res> {
  __$$UploadContentImplCopyWithImpl(
      _$UploadContentImpl _value, $Res Function(_$UploadContentImpl) _then)
      : super(_value, _then);

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? videoUrl = null,
    Object? videoTitle = null,
    Object? hashtags = null,
    Object? viralityScore = null,
    Object? audience = null,
    Object? goal = null,
  }) {
    return _then(_$UploadContentImpl(
      videoUrl: null == videoUrl
          ? _value.videoUrl
          : videoUrl // ignore: cast_nullable_to_non_nullable
              as String,
      videoTitle: null == videoTitle
          ? _value.videoTitle
          : videoTitle // ignore: cast_nullable_to_non_nullable
              as String,
      hashtags: null == hashtags
          ? _value._hashtags
          : hashtags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      viralityScore: null == viralityScore
          ? _value.viralityScore
          : viralityScore // ignore: cast_nullable_to_non_nullable
              as int,
      audience: null == audience
          ? _value.audience
          : audience // ignore: cast_nullable_to_non_nullable
              as String,
      goal: null == goal
          ? _value.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$UploadContentImpl implements _UploadContent {
  const _$UploadContentImpl(
      {required this.videoUrl,
      required this.videoTitle,
      required final List<String> hashtags,
      required this.viralityScore,
      required this.audience,
      required this.goal})
      : _hashtags = hashtags;

  @override
  final String videoUrl;
  @override
  final String videoTitle;
  final List<String> _hashtags;
  @override
  List<String> get hashtags {
    if (_hashtags is EqualUnmodifiableListView) return _hashtags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_hashtags);
  }

  @override
  final int viralityScore;
  @override
  final String audience;
  @override
  final String goal;

  @override
  String toString() {
    return 'UploadEvent.uploadContent(videoUrl: $videoUrl, videoTitle: $videoTitle, hashtags: $hashtags, viralityScore: $viralityScore, audience: $audience, goal: $goal)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadContentImpl &&
            (identical(other.videoUrl, videoUrl) ||
                other.videoUrl == videoUrl) &&
            (identical(other.videoTitle, videoTitle) ||
                other.videoTitle == videoTitle) &&
            const DeepCollectionEquality().equals(other._hashtags, _hashtags) &&
            (identical(other.viralityScore, viralityScore) ||
                other.viralityScore == viralityScore) &&
            (identical(other.audience, audience) ||
                other.audience == audience) &&
            (identical(other.goal, goal) || other.goal == goal));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      videoUrl,
      videoTitle,
      const DeepCollectionEquality().hash(_hashtags),
      viralityScore,
      audience,
      goal);

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadContentImplCopyWith<_$UploadContentImpl> get copyWith =>
      __$$UploadContentImplCopyWithImpl<_$UploadContentImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String videoUrl,
            String videoTitle,
            List<String> hashtags,
            int viralityScore,
            String audience,
            String goal)
        uploadContent,
    required TResult Function(File videoFile) uploadContentVideoFile,
    required TResult Function(String contentId, FinalVideoAnalytics analytics)
        uploadContentAnalytics,
    required TResult Function(
            String contentId, FinalVideoImprovements improvements)
        uploadContentImprovements,
    required TResult Function(
            File videoFile,
            String videoTitle,
            List<String> hashtags,
            String socialApp,
            String audience,
            String goal)
        analyzeVideo,
  }) {
    return uploadContent(
        videoUrl, videoTitle, hashtags, viralityScore, audience, goal);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String videoUrl, String videoTitle, List<String> hashtags,
            int viralityScore, String audience, String goal)?
        uploadContent,
    TResult? Function(File videoFile)? uploadContentVideoFile,
    TResult? Function(String contentId, FinalVideoAnalytics analytics)?
        uploadContentAnalytics,
    TResult? Function(String contentId, FinalVideoImprovements improvements)?
        uploadContentImprovements,
    TResult? Function(File videoFile, String videoTitle, List<String> hashtags,
            String socialApp, String audience, String goal)?
        analyzeVideo,
  }) {
    return uploadContent?.call(
        videoUrl, videoTitle, hashtags, viralityScore, audience, goal);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String videoUrl, String videoTitle, List<String> hashtags,
            int viralityScore, String audience, String goal)?
        uploadContent,
    TResult Function(File videoFile)? uploadContentVideoFile,
    TResult Function(String contentId, FinalVideoAnalytics analytics)?
        uploadContentAnalytics,
    TResult Function(String contentId, FinalVideoImprovements improvements)?
        uploadContentImprovements,
    TResult Function(File videoFile, String videoTitle, List<String> hashtags,
            String socialApp, String audience, String goal)?
        analyzeVideo,
    required TResult orElse(),
  }) {
    if (uploadContent != null) {
      return uploadContent(
          videoUrl, videoTitle, hashtags, viralityScore, audience, goal);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_UploadContent value) uploadContent,
    required TResult Function(_UploadContentVideoFile value)
        uploadContentVideoFile,
    required TResult Function(_UploadContentAnalytics value)
        uploadContentAnalytics,
    required TResult Function(_UploadContentImprovements value)
        uploadContentImprovements,
    required TResult Function(_AnalyzeVideo value) analyzeVideo,
  }) {
    return uploadContent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_UploadContent value)? uploadContent,
    TResult? Function(_UploadContentVideoFile value)? uploadContentVideoFile,
    TResult? Function(_UploadContentAnalytics value)? uploadContentAnalytics,
    TResult? Function(_UploadContentImprovements value)?
        uploadContentImprovements,
    TResult? Function(_AnalyzeVideo value)? analyzeVideo,
  }) {
    return uploadContent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_UploadContent value)? uploadContent,
    TResult Function(_UploadContentVideoFile value)? uploadContentVideoFile,
    TResult Function(_UploadContentAnalytics value)? uploadContentAnalytics,
    TResult Function(_UploadContentImprovements value)?
        uploadContentImprovements,
    TResult Function(_AnalyzeVideo value)? analyzeVideo,
    required TResult orElse(),
  }) {
    if (uploadContent != null) {
      return uploadContent(this);
    }
    return orElse();
  }
}

abstract class _UploadContent implements UploadEvent {
  const factory _UploadContent(
      {required final String videoUrl,
      required final String videoTitle,
      required final List<String> hashtags,
      required final int viralityScore,
      required final String audience,
      required final String goal}) = _$UploadContentImpl;

  String get videoUrl;
  String get videoTitle;
  List<String> get hashtags;
  int get viralityScore;
  String get audience;
  String get goal;

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UploadContentImplCopyWith<_$UploadContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UploadContentVideoFileImplCopyWith<$Res> {
  factory _$$UploadContentVideoFileImplCopyWith(
          _$UploadContentVideoFileImpl value,
          $Res Function(_$UploadContentVideoFileImpl) then) =
      __$$UploadContentVideoFileImplCopyWithImpl<$Res>;
  @useResult
  $Res call({File videoFile});
}

/// @nodoc
class __$$UploadContentVideoFileImplCopyWithImpl<$Res>
    extends _$UploadEventCopyWithImpl<$Res, _$UploadContentVideoFileImpl>
    implements _$$UploadContentVideoFileImplCopyWith<$Res> {
  __$$UploadContentVideoFileImplCopyWithImpl(
      _$UploadContentVideoFileImpl _value,
      $Res Function(_$UploadContentVideoFileImpl) _then)
      : super(_value, _then);

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? videoFile = null,
  }) {
    return _then(_$UploadContentVideoFileImpl(
      videoFile: null == videoFile
          ? _value.videoFile
          : videoFile // ignore: cast_nullable_to_non_nullable
              as File,
    ));
  }
}

/// @nodoc

class _$UploadContentVideoFileImpl implements _UploadContentVideoFile {
  const _$UploadContentVideoFileImpl({required this.videoFile});

  @override
  final File videoFile;

  @override
  String toString() {
    return 'UploadEvent.uploadContentVideoFile(videoFile: $videoFile)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadContentVideoFileImpl &&
            (identical(other.videoFile, videoFile) ||
                other.videoFile == videoFile));
  }

  @override
  int get hashCode => Object.hash(runtimeType, videoFile);

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadContentVideoFileImplCopyWith<_$UploadContentVideoFileImpl>
      get copyWith => __$$UploadContentVideoFileImplCopyWithImpl<
          _$UploadContentVideoFileImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String videoUrl,
            String videoTitle,
            List<String> hashtags,
            int viralityScore,
            String audience,
            String goal)
        uploadContent,
    required TResult Function(File videoFile) uploadContentVideoFile,
    required TResult Function(String contentId, FinalVideoAnalytics analytics)
        uploadContentAnalytics,
    required TResult Function(
            String contentId, FinalVideoImprovements improvements)
        uploadContentImprovements,
    required TResult Function(
            File videoFile,
            String videoTitle,
            List<String> hashtags,
            String socialApp,
            String audience,
            String goal)
        analyzeVideo,
  }) {
    return uploadContentVideoFile(videoFile);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String videoUrl, String videoTitle, List<String> hashtags,
            int viralityScore, String audience, String goal)?
        uploadContent,
    TResult? Function(File videoFile)? uploadContentVideoFile,
    TResult? Function(String contentId, FinalVideoAnalytics analytics)?
        uploadContentAnalytics,
    TResult? Function(String contentId, FinalVideoImprovements improvements)?
        uploadContentImprovements,
    TResult? Function(File videoFile, String videoTitle, List<String> hashtags,
            String socialApp, String audience, String goal)?
        analyzeVideo,
  }) {
    return uploadContentVideoFile?.call(videoFile);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String videoUrl, String videoTitle, List<String> hashtags,
            int viralityScore, String audience, String goal)?
        uploadContent,
    TResult Function(File videoFile)? uploadContentVideoFile,
    TResult Function(String contentId, FinalVideoAnalytics analytics)?
        uploadContentAnalytics,
    TResult Function(String contentId, FinalVideoImprovements improvements)?
        uploadContentImprovements,
    TResult Function(File videoFile, String videoTitle, List<String> hashtags,
            String socialApp, String audience, String goal)?
        analyzeVideo,
    required TResult orElse(),
  }) {
    if (uploadContentVideoFile != null) {
      return uploadContentVideoFile(videoFile);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_UploadContent value) uploadContent,
    required TResult Function(_UploadContentVideoFile value)
        uploadContentVideoFile,
    required TResult Function(_UploadContentAnalytics value)
        uploadContentAnalytics,
    required TResult Function(_UploadContentImprovements value)
        uploadContentImprovements,
    required TResult Function(_AnalyzeVideo value) analyzeVideo,
  }) {
    return uploadContentVideoFile(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_UploadContent value)? uploadContent,
    TResult? Function(_UploadContentVideoFile value)? uploadContentVideoFile,
    TResult? Function(_UploadContentAnalytics value)? uploadContentAnalytics,
    TResult? Function(_UploadContentImprovements value)?
        uploadContentImprovements,
    TResult? Function(_AnalyzeVideo value)? analyzeVideo,
  }) {
    return uploadContentVideoFile?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_UploadContent value)? uploadContent,
    TResult Function(_UploadContentVideoFile value)? uploadContentVideoFile,
    TResult Function(_UploadContentAnalytics value)? uploadContentAnalytics,
    TResult Function(_UploadContentImprovements value)?
        uploadContentImprovements,
    TResult Function(_AnalyzeVideo value)? analyzeVideo,
    required TResult orElse(),
  }) {
    if (uploadContentVideoFile != null) {
      return uploadContentVideoFile(this);
    }
    return orElse();
  }
}

abstract class _UploadContentVideoFile implements UploadEvent {
  const factory _UploadContentVideoFile({required final File videoFile}) =
      _$UploadContentVideoFileImpl;

  File get videoFile;

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UploadContentVideoFileImplCopyWith<_$UploadContentVideoFileImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UploadContentAnalyticsImplCopyWith<$Res> {
  factory _$$UploadContentAnalyticsImplCopyWith(
          _$UploadContentAnalyticsImpl value,
          $Res Function(_$UploadContentAnalyticsImpl) then) =
      __$$UploadContentAnalyticsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String contentId, FinalVideoAnalytics analytics});
}

/// @nodoc
class __$$UploadContentAnalyticsImplCopyWithImpl<$Res>
    extends _$UploadEventCopyWithImpl<$Res, _$UploadContentAnalyticsImpl>
    implements _$$UploadContentAnalyticsImplCopyWith<$Res> {
  __$$UploadContentAnalyticsImplCopyWithImpl(
      _$UploadContentAnalyticsImpl _value,
      $Res Function(_$UploadContentAnalyticsImpl) _then)
      : super(_value, _then);

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentId = null,
    Object? analytics = null,
  }) {
    return _then(_$UploadContentAnalyticsImpl(
      contentId: null == contentId
          ? _value.contentId
          : contentId // ignore: cast_nullable_to_non_nullable
              as String,
      analytics: null == analytics
          ? _value.analytics
          : analytics // ignore: cast_nullable_to_non_nullable
              as FinalVideoAnalytics,
    ));
  }
}

/// @nodoc

class _$UploadContentAnalyticsImpl implements _UploadContentAnalytics {
  const _$UploadContentAnalyticsImpl(
      {required this.contentId, required this.analytics});

  @override
  final String contentId;
  @override
  final FinalVideoAnalytics analytics;

  @override
  String toString() {
    return 'UploadEvent.uploadContentAnalytics(contentId: $contentId, analytics: $analytics)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadContentAnalyticsImpl &&
            (identical(other.contentId, contentId) ||
                other.contentId == contentId) &&
            (identical(other.analytics, analytics) ||
                other.analytics == analytics));
  }

  @override
  int get hashCode => Object.hash(runtimeType, contentId, analytics);

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadContentAnalyticsImplCopyWith<_$UploadContentAnalyticsImpl>
      get copyWith => __$$UploadContentAnalyticsImplCopyWithImpl<
          _$UploadContentAnalyticsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String videoUrl,
            String videoTitle,
            List<String> hashtags,
            int viralityScore,
            String audience,
            String goal)
        uploadContent,
    required TResult Function(File videoFile) uploadContentVideoFile,
    required TResult Function(String contentId, FinalVideoAnalytics analytics)
        uploadContentAnalytics,
    required TResult Function(
            String contentId, FinalVideoImprovements improvements)
        uploadContentImprovements,
    required TResult Function(
            File videoFile,
            String videoTitle,
            List<String> hashtags,
            String socialApp,
            String audience,
            String goal)
        analyzeVideo,
  }) {
    return uploadContentAnalytics(contentId, analytics);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String videoUrl, String videoTitle, List<String> hashtags,
            int viralityScore, String audience, String goal)?
        uploadContent,
    TResult? Function(File videoFile)? uploadContentVideoFile,
    TResult? Function(String contentId, FinalVideoAnalytics analytics)?
        uploadContentAnalytics,
    TResult? Function(String contentId, FinalVideoImprovements improvements)?
        uploadContentImprovements,
    TResult? Function(File videoFile, String videoTitle, List<String> hashtags,
            String socialApp, String audience, String goal)?
        analyzeVideo,
  }) {
    return uploadContentAnalytics?.call(contentId, analytics);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String videoUrl, String videoTitle, List<String> hashtags,
            int viralityScore, String audience, String goal)?
        uploadContent,
    TResult Function(File videoFile)? uploadContentVideoFile,
    TResult Function(String contentId, FinalVideoAnalytics analytics)?
        uploadContentAnalytics,
    TResult Function(String contentId, FinalVideoImprovements improvements)?
        uploadContentImprovements,
    TResult Function(File videoFile, String videoTitle, List<String> hashtags,
            String socialApp, String audience, String goal)?
        analyzeVideo,
    required TResult orElse(),
  }) {
    if (uploadContentAnalytics != null) {
      return uploadContentAnalytics(contentId, analytics);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_UploadContent value) uploadContent,
    required TResult Function(_UploadContentVideoFile value)
        uploadContentVideoFile,
    required TResult Function(_UploadContentAnalytics value)
        uploadContentAnalytics,
    required TResult Function(_UploadContentImprovements value)
        uploadContentImprovements,
    required TResult Function(_AnalyzeVideo value) analyzeVideo,
  }) {
    return uploadContentAnalytics(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_UploadContent value)? uploadContent,
    TResult? Function(_UploadContentVideoFile value)? uploadContentVideoFile,
    TResult? Function(_UploadContentAnalytics value)? uploadContentAnalytics,
    TResult? Function(_UploadContentImprovements value)?
        uploadContentImprovements,
    TResult? Function(_AnalyzeVideo value)? analyzeVideo,
  }) {
    return uploadContentAnalytics?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_UploadContent value)? uploadContent,
    TResult Function(_UploadContentVideoFile value)? uploadContentVideoFile,
    TResult Function(_UploadContentAnalytics value)? uploadContentAnalytics,
    TResult Function(_UploadContentImprovements value)?
        uploadContentImprovements,
    TResult Function(_AnalyzeVideo value)? analyzeVideo,
    required TResult orElse(),
  }) {
    if (uploadContentAnalytics != null) {
      return uploadContentAnalytics(this);
    }
    return orElse();
  }
}

abstract class _UploadContentAnalytics implements UploadEvent {
  const factory _UploadContentAnalytics(
          {required final String contentId,
          required final FinalVideoAnalytics analytics}) =
      _$UploadContentAnalyticsImpl;

  String get contentId;
  FinalVideoAnalytics get analytics;

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UploadContentAnalyticsImplCopyWith<_$UploadContentAnalyticsImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UploadContentImprovementsImplCopyWith<$Res> {
  factory _$$UploadContentImprovementsImplCopyWith(
          _$UploadContentImprovementsImpl value,
          $Res Function(_$UploadContentImprovementsImpl) then) =
      __$$UploadContentImprovementsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String contentId, FinalVideoImprovements improvements});
}

/// @nodoc
class __$$UploadContentImprovementsImplCopyWithImpl<$Res>
    extends _$UploadEventCopyWithImpl<$Res, _$UploadContentImprovementsImpl>
    implements _$$UploadContentImprovementsImplCopyWith<$Res> {
  __$$UploadContentImprovementsImplCopyWithImpl(
      _$UploadContentImprovementsImpl _value,
      $Res Function(_$UploadContentImprovementsImpl) _then)
      : super(_value, _then);

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentId = null,
    Object? improvements = null,
  }) {
    return _then(_$UploadContentImprovementsImpl(
      contentId: null == contentId
          ? _value.contentId
          : contentId // ignore: cast_nullable_to_non_nullable
              as String,
      improvements: null == improvements
          ? _value.improvements
          : improvements // ignore: cast_nullable_to_non_nullable
              as FinalVideoImprovements,
    ));
  }
}

/// @nodoc

class _$UploadContentImprovementsImpl implements _UploadContentImprovements {
  const _$UploadContentImprovementsImpl(
      {required this.contentId, required this.improvements});

  @override
  final String contentId;
  @override
  final FinalVideoImprovements improvements;

  @override
  String toString() {
    return 'UploadEvent.uploadContentImprovements(contentId: $contentId, improvements: $improvements)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadContentImprovementsImpl &&
            (identical(other.contentId, contentId) ||
                other.contentId == contentId) &&
            (identical(other.improvements, improvements) ||
                other.improvements == improvements));
  }

  @override
  int get hashCode => Object.hash(runtimeType, contentId, improvements);

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadContentImprovementsImplCopyWith<_$UploadContentImprovementsImpl>
      get copyWith => __$$UploadContentImprovementsImplCopyWithImpl<
          _$UploadContentImprovementsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String videoUrl,
            String videoTitle,
            List<String> hashtags,
            int viralityScore,
            String audience,
            String goal)
        uploadContent,
    required TResult Function(File videoFile) uploadContentVideoFile,
    required TResult Function(String contentId, FinalVideoAnalytics analytics)
        uploadContentAnalytics,
    required TResult Function(
            String contentId, FinalVideoImprovements improvements)
        uploadContentImprovements,
    required TResult Function(
            File videoFile,
            String videoTitle,
            List<String> hashtags,
            String socialApp,
            String audience,
            String goal)
        analyzeVideo,
  }) {
    return uploadContentImprovements(contentId, improvements);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String videoUrl, String videoTitle, List<String> hashtags,
            int viralityScore, String audience, String goal)?
        uploadContent,
    TResult? Function(File videoFile)? uploadContentVideoFile,
    TResult? Function(String contentId, FinalVideoAnalytics analytics)?
        uploadContentAnalytics,
    TResult? Function(String contentId, FinalVideoImprovements improvements)?
        uploadContentImprovements,
    TResult? Function(File videoFile, String videoTitle, List<String> hashtags,
            String socialApp, String audience, String goal)?
        analyzeVideo,
  }) {
    return uploadContentImprovements?.call(contentId, improvements);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String videoUrl, String videoTitle, List<String> hashtags,
            int viralityScore, String audience, String goal)?
        uploadContent,
    TResult Function(File videoFile)? uploadContentVideoFile,
    TResult Function(String contentId, FinalVideoAnalytics analytics)?
        uploadContentAnalytics,
    TResult Function(String contentId, FinalVideoImprovements improvements)?
        uploadContentImprovements,
    TResult Function(File videoFile, String videoTitle, List<String> hashtags,
            String socialApp, String audience, String goal)?
        analyzeVideo,
    required TResult orElse(),
  }) {
    if (uploadContentImprovements != null) {
      return uploadContentImprovements(contentId, improvements);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_UploadContent value) uploadContent,
    required TResult Function(_UploadContentVideoFile value)
        uploadContentVideoFile,
    required TResult Function(_UploadContentAnalytics value)
        uploadContentAnalytics,
    required TResult Function(_UploadContentImprovements value)
        uploadContentImprovements,
    required TResult Function(_AnalyzeVideo value) analyzeVideo,
  }) {
    return uploadContentImprovements(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_UploadContent value)? uploadContent,
    TResult? Function(_UploadContentVideoFile value)? uploadContentVideoFile,
    TResult? Function(_UploadContentAnalytics value)? uploadContentAnalytics,
    TResult? Function(_UploadContentImprovements value)?
        uploadContentImprovements,
    TResult? Function(_AnalyzeVideo value)? analyzeVideo,
  }) {
    return uploadContentImprovements?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_UploadContent value)? uploadContent,
    TResult Function(_UploadContentVideoFile value)? uploadContentVideoFile,
    TResult Function(_UploadContentAnalytics value)? uploadContentAnalytics,
    TResult Function(_UploadContentImprovements value)?
        uploadContentImprovements,
    TResult Function(_AnalyzeVideo value)? analyzeVideo,
    required TResult orElse(),
  }) {
    if (uploadContentImprovements != null) {
      return uploadContentImprovements(this);
    }
    return orElse();
  }
}

abstract class _UploadContentImprovements implements UploadEvent {
  const factory _UploadContentImprovements(
          {required final String contentId,
          required final FinalVideoImprovements improvements}) =
      _$UploadContentImprovementsImpl;

  String get contentId;
  FinalVideoImprovements get improvements;

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UploadContentImprovementsImplCopyWith<_$UploadContentImprovementsImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AnalyzeVideoImplCopyWith<$Res> {
  factory _$$AnalyzeVideoImplCopyWith(
          _$AnalyzeVideoImpl value, $Res Function(_$AnalyzeVideoImpl) then) =
      __$$AnalyzeVideoImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {File videoFile,
      String videoTitle,
      List<String> hashtags,
      String socialApp,
      String audience,
      String goal});
}

/// @nodoc
class __$$AnalyzeVideoImplCopyWithImpl<$Res>
    extends _$UploadEventCopyWithImpl<$Res, _$AnalyzeVideoImpl>
    implements _$$AnalyzeVideoImplCopyWith<$Res> {
  __$$AnalyzeVideoImplCopyWithImpl(
      _$AnalyzeVideoImpl _value, $Res Function(_$AnalyzeVideoImpl) _then)
      : super(_value, _then);

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? videoFile = null,
    Object? videoTitle = null,
    Object? hashtags = null,
    Object? socialApp = null,
    Object? audience = null,
    Object? goal = null,
  }) {
    return _then(_$AnalyzeVideoImpl(
      videoFile: null == videoFile
          ? _value.videoFile
          : videoFile // ignore: cast_nullable_to_non_nullable
              as File,
      videoTitle: null == videoTitle
          ? _value.videoTitle
          : videoTitle // ignore: cast_nullable_to_non_nullable
              as String,
      hashtags: null == hashtags
          ? _value._hashtags
          : hashtags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      socialApp: null == socialApp
          ? _value.socialApp
          : socialApp // ignore: cast_nullable_to_non_nullable
              as String,
      audience: null == audience
          ? _value.audience
          : audience // ignore: cast_nullable_to_non_nullable
              as String,
      goal: null == goal
          ? _value.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$AnalyzeVideoImpl implements _AnalyzeVideo {
  const _$AnalyzeVideoImpl(
      {required this.videoFile,
      required this.videoTitle,
      required final List<String> hashtags,
      required this.socialApp,
      required this.audience,
      required this.goal})
      : _hashtags = hashtags;

  @override
  final File videoFile;
  @override
  final String videoTitle;
  final List<String> _hashtags;
  @override
  List<String> get hashtags {
    if (_hashtags is EqualUnmodifiableListView) return _hashtags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_hashtags);
  }

  @override
  final String socialApp;
  @override
  final String audience;
  @override
  final String goal;

  @override
  String toString() {
    return 'UploadEvent.analyzeVideo(videoFile: $videoFile, videoTitle: $videoTitle, hashtags: $hashtags, socialApp: $socialApp, audience: $audience, goal: $goal)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalyzeVideoImpl &&
            (identical(other.videoFile, videoFile) ||
                other.videoFile == videoFile) &&
            (identical(other.videoTitle, videoTitle) ||
                other.videoTitle == videoTitle) &&
            const DeepCollectionEquality().equals(other._hashtags, _hashtags) &&
            (identical(other.socialApp, socialApp) ||
                other.socialApp == socialApp) &&
            (identical(other.audience, audience) ||
                other.audience == audience) &&
            (identical(other.goal, goal) || other.goal == goal));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      videoFile,
      videoTitle,
      const DeepCollectionEquality().hash(_hashtags),
      socialApp,
      audience,
      goal);

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyzeVideoImplCopyWith<_$AnalyzeVideoImpl> get copyWith =>
      __$$AnalyzeVideoImplCopyWithImpl<_$AnalyzeVideoImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String videoUrl,
            String videoTitle,
            List<String> hashtags,
            int viralityScore,
            String audience,
            String goal)
        uploadContent,
    required TResult Function(File videoFile) uploadContentVideoFile,
    required TResult Function(String contentId, FinalVideoAnalytics analytics)
        uploadContentAnalytics,
    required TResult Function(
            String contentId, FinalVideoImprovements improvements)
        uploadContentImprovements,
    required TResult Function(
            File videoFile,
            String videoTitle,
            List<String> hashtags,
            String socialApp,
            String audience,
            String goal)
        analyzeVideo,
  }) {
    return analyzeVideo(
        videoFile, videoTitle, hashtags, socialApp, audience, goal);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String videoUrl, String videoTitle, List<String> hashtags,
            int viralityScore, String audience, String goal)?
        uploadContent,
    TResult? Function(File videoFile)? uploadContentVideoFile,
    TResult? Function(String contentId, FinalVideoAnalytics analytics)?
        uploadContentAnalytics,
    TResult? Function(String contentId, FinalVideoImprovements improvements)?
        uploadContentImprovements,
    TResult? Function(File videoFile, String videoTitle, List<String> hashtags,
            String socialApp, String audience, String goal)?
        analyzeVideo,
  }) {
    return analyzeVideo?.call(
        videoFile, videoTitle, hashtags, socialApp, audience, goal);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String videoUrl, String videoTitle, List<String> hashtags,
            int viralityScore, String audience, String goal)?
        uploadContent,
    TResult Function(File videoFile)? uploadContentVideoFile,
    TResult Function(String contentId, FinalVideoAnalytics analytics)?
        uploadContentAnalytics,
    TResult Function(String contentId, FinalVideoImprovements improvements)?
        uploadContentImprovements,
    TResult Function(File videoFile, String videoTitle, List<String> hashtags,
            String socialApp, String audience, String goal)?
        analyzeVideo,
    required TResult orElse(),
  }) {
    if (analyzeVideo != null) {
      return analyzeVideo(
          videoFile, videoTitle, hashtags, socialApp, audience, goal);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_UploadContent value) uploadContent,
    required TResult Function(_UploadContentVideoFile value)
        uploadContentVideoFile,
    required TResult Function(_UploadContentAnalytics value)
        uploadContentAnalytics,
    required TResult Function(_UploadContentImprovements value)
        uploadContentImprovements,
    required TResult Function(_AnalyzeVideo value) analyzeVideo,
  }) {
    return analyzeVideo(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_UploadContent value)? uploadContent,
    TResult? Function(_UploadContentVideoFile value)? uploadContentVideoFile,
    TResult? Function(_UploadContentAnalytics value)? uploadContentAnalytics,
    TResult? Function(_UploadContentImprovements value)?
        uploadContentImprovements,
    TResult? Function(_AnalyzeVideo value)? analyzeVideo,
  }) {
    return analyzeVideo?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_UploadContent value)? uploadContent,
    TResult Function(_UploadContentVideoFile value)? uploadContentVideoFile,
    TResult Function(_UploadContentAnalytics value)? uploadContentAnalytics,
    TResult Function(_UploadContentImprovements value)?
        uploadContentImprovements,
    TResult Function(_AnalyzeVideo value)? analyzeVideo,
    required TResult orElse(),
  }) {
    if (analyzeVideo != null) {
      return analyzeVideo(this);
    }
    return orElse();
  }
}

abstract class _AnalyzeVideo implements UploadEvent {
  const factory _AnalyzeVideo(
      {required final File videoFile,
      required final String videoTitle,
      required final List<String> hashtags,
      required final String socialApp,
      required final String audience,
      required final String goal}) = _$AnalyzeVideoImpl;

  File get videoFile;
  String get videoTitle;
  List<String> get hashtags;
  String get socialApp;
  String get audience;
  String get goal;

  /// Create a copy of UploadEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyzeVideoImplCopyWith<_$AnalyzeVideoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$UploadState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isSuccess => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  String? get successMessage => throw _privateConstructorUsedError;
  String? get contentId => throw _privateConstructorUsedError;
  dynamic get result => throw _privateConstructorUsedError;
  String? get videoUrl => throw _privateConstructorUsedError;

  /// Create a copy of UploadState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UploadStateCopyWith<UploadState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UploadStateCopyWith<$Res> {
  factory $UploadStateCopyWith(
          UploadState value, $Res Function(UploadState) then) =
      _$UploadStateCopyWithImpl<$Res, UploadState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isSuccess,
      String? errorMessage,
      String? successMessage,
      String? contentId,
      dynamic result,
      String? videoUrl});
}

/// @nodoc
class _$UploadStateCopyWithImpl<$Res, $Val extends UploadState>
    implements $UploadStateCopyWith<$Res> {
  _$UploadStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UploadState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? contentId = freezed,
    Object? result = freezed,
    Object? videoUrl = freezed,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _value.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      contentId: freezed == contentId
          ? _value.contentId
          : contentId // ignore: cast_nullable_to_non_nullable
              as String?,
      result: freezed == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as dynamic,
      videoUrl: freezed == videoUrl
          ? _value.videoUrl
          : videoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UploadStateImplCopyWith<$Res>
    implements $UploadStateCopyWith<$Res> {
  factory _$$UploadStateImplCopyWith(
          _$UploadStateImpl value, $Res Function(_$UploadStateImpl) then) =
      __$$UploadStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isSuccess,
      String? errorMessage,
      String? successMessage,
      String? contentId,
      dynamic result,
      String? videoUrl});
}

/// @nodoc
class __$$UploadStateImplCopyWithImpl<$Res>
    extends _$UploadStateCopyWithImpl<$Res, _$UploadStateImpl>
    implements _$$UploadStateImplCopyWith<$Res> {
  __$$UploadStateImplCopyWithImpl(
      _$UploadStateImpl _value, $Res Function(_$UploadStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of UploadState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? contentId = freezed,
    Object? result = freezed,
    Object? videoUrl = freezed,
  }) {
    return _then(_$UploadStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _value.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      contentId: freezed == contentId
          ? _value.contentId
          : contentId // ignore: cast_nullable_to_non_nullable
              as String?,
      result: freezed == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as dynamic,
      videoUrl: freezed == videoUrl
          ? _value.videoUrl
          : videoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$UploadStateImpl implements _UploadState {
  const _$UploadStateImpl(
      {this.isLoading = false,
      this.isSuccess = false,
      this.errorMessage = null,
      this.successMessage = null,
      this.contentId = null,
      this.result = null,
      this.videoUrl = null});

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey()
  final String? errorMessage;
  @override
  @JsonKey()
  final String? successMessage;
  @override
  @JsonKey()
  final String? contentId;
  @override
  @JsonKey()
  final dynamic result;
  @override
  @JsonKey()
  final String? videoUrl;

  @override
  String toString() {
    return 'UploadState(isLoading: $isLoading, isSuccess: $isSuccess, errorMessage: $errorMessage, successMessage: $successMessage, contentId: $contentId, result: $result, videoUrl: $videoUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.contentId, contentId) ||
                other.contentId == contentId) &&
            const DeepCollectionEquality().equals(other.result, result) &&
            (identical(other.videoUrl, videoUrl) ||
                other.videoUrl == videoUrl));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isSuccess,
      errorMessage,
      successMessage,
      contentId,
      const DeepCollectionEquality().hash(result),
      videoUrl);

  /// Create a copy of UploadState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadStateImplCopyWith<_$UploadStateImpl> get copyWith =>
      __$$UploadStateImplCopyWithImpl<_$UploadStateImpl>(this, _$identity);
}

abstract class _UploadState implements UploadState {
  const factory _UploadState(
      {final bool isLoading,
      final bool isSuccess,
      final String? errorMessage,
      final String? successMessage,
      final String? contentId,
      final dynamic result,
      final String? videoUrl}) = _$UploadStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isSuccess;
  @override
  String? get errorMessage;
  @override
  String? get successMessage;
  @override
  String? get contentId;
  @override
  dynamic get result;
  @override
  String? get videoUrl;

  /// Create a copy of UploadState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UploadStateImplCopyWith<_$UploadStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
