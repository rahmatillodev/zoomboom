// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ContentEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getUserContents,
    required TResult Function(String contentId) getFullContentById,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getUserContents,
    TResult? Function(String contentId)? getFullContentById,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getUserContents,
    TResult Function(String contentId)? getFullContentById,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetUserContents value) getUserContents,
    required TResult Function(_GetFullContentById value) getFullContentById,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetUserContents value)? getUserContents,
    TResult? Function(_GetFullContentById value)? getFullContentById,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetUserContents value)? getUserContents,
    TResult Function(_GetFullContentById value)? getFullContentById,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContentEventCopyWith<$Res> {
  factory $ContentEventCopyWith(
          ContentEvent value, $Res Function(ContentEvent) then) =
      _$ContentEventCopyWithImpl<$Res, ContentEvent>;
}

/// @nodoc
class _$ContentEventCopyWithImpl<$Res, $Val extends ContentEvent>
    implements $ContentEventCopyWith<$Res> {
  _$ContentEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ContentEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$GetUserContentsImplCopyWith<$Res> {
  factory _$$GetUserContentsImplCopyWith(_$GetUserContentsImpl value,
          $Res Function(_$GetUserContentsImpl) then) =
      __$$GetUserContentsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetUserContentsImplCopyWithImpl<$Res>
    extends _$ContentEventCopyWithImpl<$Res, _$GetUserContentsImpl>
    implements _$$GetUserContentsImplCopyWith<$Res> {
  __$$GetUserContentsImplCopyWithImpl(
      _$GetUserContentsImpl _value, $Res Function(_$GetUserContentsImpl) _then)
      : super(_value, _then);

  /// Create a copy of ContentEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetUserContentsImpl
    with DiagnosticableTreeMixin
    implements _GetUserContents {
  const _$GetUserContentsImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ContentEvent.getUserContents()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ContentEvent.getUserContents'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GetUserContentsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getUserContents,
    required TResult Function(String contentId) getFullContentById,
  }) {
    return getUserContents();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getUserContents,
    TResult? Function(String contentId)? getFullContentById,
  }) {
    return getUserContents?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getUserContents,
    TResult Function(String contentId)? getFullContentById,
    required TResult orElse(),
  }) {
    if (getUserContents != null) {
      return getUserContents();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetUserContents value) getUserContents,
    required TResult Function(_GetFullContentById value) getFullContentById,
  }) {
    return getUserContents(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetUserContents value)? getUserContents,
    TResult? Function(_GetFullContentById value)? getFullContentById,
  }) {
    return getUserContents?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetUserContents value)? getUserContents,
    TResult Function(_GetFullContentById value)? getFullContentById,
    required TResult orElse(),
  }) {
    if (getUserContents != null) {
      return getUserContents(this);
    }
    return orElse();
  }
}

abstract class _GetUserContents implements ContentEvent {
  const factory _GetUserContents() = _$GetUserContentsImpl;
}

/// @nodoc
abstract class _$$GetFullContentByIdImplCopyWith<$Res> {
  factory _$$GetFullContentByIdImplCopyWith(_$GetFullContentByIdImpl value,
          $Res Function(_$GetFullContentByIdImpl) then) =
      __$$GetFullContentByIdImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String contentId});
}

/// @nodoc
class __$$GetFullContentByIdImplCopyWithImpl<$Res>
    extends _$ContentEventCopyWithImpl<$Res, _$GetFullContentByIdImpl>
    implements _$$GetFullContentByIdImplCopyWith<$Res> {
  __$$GetFullContentByIdImplCopyWithImpl(_$GetFullContentByIdImpl _value,
      $Res Function(_$GetFullContentByIdImpl) _then)
      : super(_value, _then);

  /// Create a copy of ContentEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentId = null,
  }) {
    return _then(_$GetFullContentByIdImpl(
      null == contentId
          ? _value.contentId
          : contentId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetFullContentByIdImpl
    with DiagnosticableTreeMixin
    implements _GetFullContentById {
  const _$GetFullContentByIdImpl(this.contentId);

  @override
  final String contentId;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ContentEvent.getFullContentById(contentId: $contentId)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ContentEvent.getFullContentById'))
      ..add(DiagnosticsProperty('contentId', contentId));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetFullContentByIdImpl &&
            (identical(other.contentId, contentId) ||
                other.contentId == contentId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, contentId);

  /// Create a copy of ContentEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetFullContentByIdImplCopyWith<_$GetFullContentByIdImpl> get copyWith =>
      __$$GetFullContentByIdImplCopyWithImpl<_$GetFullContentByIdImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getUserContents,
    required TResult Function(String contentId) getFullContentById,
  }) {
    return getFullContentById(contentId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getUserContents,
    TResult? Function(String contentId)? getFullContentById,
  }) {
    return getFullContentById?.call(contentId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getUserContents,
    TResult Function(String contentId)? getFullContentById,
    required TResult orElse(),
  }) {
    if (getFullContentById != null) {
      return getFullContentById(contentId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetUserContents value) getUserContents,
    required TResult Function(_GetFullContentById value) getFullContentById,
  }) {
    return getFullContentById(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetUserContents value)? getUserContents,
    TResult? Function(_GetFullContentById value)? getFullContentById,
  }) {
    return getFullContentById?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetUserContents value)? getUserContents,
    TResult Function(_GetFullContentById value)? getFullContentById,
    required TResult orElse(),
  }) {
    if (getFullContentById != null) {
      return getFullContentById(this);
    }
    return orElse();
  }
}

abstract class _GetFullContentById implements ContentEvent {
  const factory _GetFullContentById(final String contentId) =
      _$GetFullContentByIdImpl;

  String get contentId;

  /// Create a copy of ContentEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetFullContentByIdImplCopyWith<_$GetFullContentByIdImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ContentState {
  /// Is loading
  bool get isLoading => throw _privateConstructorUsedError;

  /// Is success
  bool get isSuccess => throw _privateConstructorUsedError;

  /// Error message
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Success message
  String? get successMessage => throw _privateConstructorUsedError;

  /// User contents
  List<ContentEntity>? get userContents => throw _privateConstructorUsedError;

  /// Full content
  FullContentDto? get fullContent => throw _privateConstructorUsedError;

  /// Create a copy of ContentState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ContentStateCopyWith<ContentState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContentStateCopyWith<$Res> {
  factory $ContentStateCopyWith(
          ContentState value, $Res Function(ContentState) then) =
      _$ContentStateCopyWithImpl<$Res, ContentState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isSuccess,
      String? errorMessage,
      String? successMessage,
      List<ContentEntity>? userContents,
      FullContentDto? fullContent});
}

/// @nodoc
class _$ContentStateCopyWithImpl<$Res, $Val extends ContentState>
    implements $ContentStateCopyWith<$Res> {
  _$ContentStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ContentState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? userContents = freezed,
    Object? fullContent = freezed,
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
      userContents: freezed == userContents
          ? _value.userContents
          : userContents // ignore: cast_nullable_to_non_nullable
              as List<ContentEntity>?,
      fullContent: freezed == fullContent
          ? _value.fullContent
          : fullContent // ignore: cast_nullable_to_non_nullable
              as FullContentDto?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ContentStateImplCopyWith<$Res>
    implements $ContentStateCopyWith<$Res> {
  factory _$$ContentStateImplCopyWith(
          _$ContentStateImpl value, $Res Function(_$ContentStateImpl) then) =
      __$$ContentStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isSuccess,
      String? errorMessage,
      String? successMessage,
      List<ContentEntity>? userContents,
      FullContentDto? fullContent});
}

/// @nodoc
class __$$ContentStateImplCopyWithImpl<$Res>
    extends _$ContentStateCopyWithImpl<$Res, _$ContentStateImpl>
    implements _$$ContentStateImplCopyWith<$Res> {
  __$$ContentStateImplCopyWithImpl(
      _$ContentStateImpl _value, $Res Function(_$ContentStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ContentState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? userContents = freezed,
    Object? fullContent = freezed,
  }) {
    return _then(_$ContentStateImpl(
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
      userContents: freezed == userContents
          ? _value._userContents
          : userContents // ignore: cast_nullable_to_non_nullable
              as List<ContentEntity>?,
      fullContent: freezed == fullContent
          ? _value.fullContent
          : fullContent // ignore: cast_nullable_to_non_nullable
              as FullContentDto?,
    ));
  }
}

/// @nodoc

class _$ContentStateImpl with DiagnosticableTreeMixin implements _ContentState {
  const _$ContentStateImpl(
      {this.isLoading = false,
      this.isSuccess = false,
      this.errorMessage = null,
      this.successMessage = null,
      final List<ContentEntity>? userContents = null,
      this.fullContent = null})
      : _userContents = userContents;

  /// Is loading
  @override
  @JsonKey()
  final bool isLoading;

  /// Is success
  @override
  @JsonKey()
  final bool isSuccess;

  /// Error message
  @override
  @JsonKey()
  final String? errorMessage;

  /// Success message
  @override
  @JsonKey()
  final String? successMessage;

  /// User contents
  final List<ContentEntity>? _userContents;

  /// User contents
  @override
  @JsonKey()
  List<ContentEntity>? get userContents {
    final value = _userContents;
    if (value == null) return null;
    if (_userContents is EqualUnmodifiableListView) return _userContents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Full content
  @override
  @JsonKey()
  final FullContentDto? fullContent;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ContentState(isLoading: $isLoading, isSuccess: $isSuccess, errorMessage: $errorMessage, successMessage: $successMessage, userContents: $userContents, fullContent: $fullContent)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ContentState'))
      ..add(DiagnosticsProperty('isLoading', isLoading))
      ..add(DiagnosticsProperty('isSuccess', isSuccess))
      ..add(DiagnosticsProperty('errorMessage', errorMessage))
      ..add(DiagnosticsProperty('successMessage', successMessage))
      ..add(DiagnosticsProperty('userContents', userContents))
      ..add(DiagnosticsProperty('fullContent', fullContent));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            const DeepCollectionEquality()
                .equals(other._userContents, _userContents) &&
            (identical(other.fullContent, fullContent) ||
                other.fullContent == fullContent));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isSuccess,
      errorMessage,
      successMessage,
      const DeepCollectionEquality().hash(_userContents),
      fullContent);

  /// Create a copy of ContentState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentStateImplCopyWith<_$ContentStateImpl> get copyWith =>
      __$$ContentStateImplCopyWithImpl<_$ContentStateImpl>(this, _$identity);
}

abstract class _ContentState implements ContentState {
  const factory _ContentState(
      {final bool isLoading,
      final bool isSuccess,
      final String? errorMessage,
      final String? successMessage,
      final List<ContentEntity>? userContents,
      final FullContentDto? fullContent}) = _$ContentStateImpl;

  /// Is loading
  @override
  bool get isLoading;

  /// Is success
  @override
  bool get isSuccess;

  /// Error message
  @override
  String? get errorMessage;

  /// Success message
  @override
  String? get successMessage;

  /// User contents
  @override
  List<ContentEntity>? get userContents;

  /// Full content
  @override
  FullContentDto? get fullContent;

  /// Create a copy of ContentState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ContentStateImplCopyWith<_$ContentStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
