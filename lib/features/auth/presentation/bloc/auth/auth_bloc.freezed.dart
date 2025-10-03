// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AuthEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() signInWithGoogle,
    required TResult Function() signInWithApple,
    required TResult Function(bool isNewUser) setUserStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? signInWithGoogle,
    TResult? Function()? signInWithApple,
    TResult? Function(bool isNewUser)? setUserStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? signInWithGoogle,
    TResult Function()? signInWithApple,
    TResult Function(bool isNewUser)? setUserStatus,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignInWithGoogleEvent value) signInWithGoogle,
    required TResult Function(_SignInWithAppleEvent value) signInWithApple,
    required TResult Function(_SetUserStatusEvent value) setUserStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignInWithGoogleEvent value)? signInWithGoogle,
    TResult? Function(_SignInWithAppleEvent value)? signInWithApple,
    TResult? Function(_SetUserStatusEvent value)? setUserStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignInWithGoogleEvent value)? signInWithGoogle,
    TResult Function(_SignInWithAppleEvent value)? signInWithApple,
    TResult Function(_SetUserStatusEvent value)? setUserStatus,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthEventCopyWith<$Res> {
  factory $AuthEventCopyWith(AuthEvent value, $Res Function(AuthEvent) then) =
      _$AuthEventCopyWithImpl<$Res, AuthEvent>;
}

/// @nodoc
class _$AuthEventCopyWithImpl<$Res, $Val extends AuthEvent>
    implements $AuthEventCopyWith<$Res> {
  _$AuthEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$SignInWithGoogleEventImplCopyWith<$Res> {
  factory _$$SignInWithGoogleEventImplCopyWith(
          _$SignInWithGoogleEventImpl value,
          $Res Function(_$SignInWithGoogleEventImpl) then) =
      __$$SignInWithGoogleEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SignInWithGoogleEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$SignInWithGoogleEventImpl>
    implements _$$SignInWithGoogleEventImplCopyWith<$Res> {
  __$$SignInWithGoogleEventImplCopyWithImpl(_$SignInWithGoogleEventImpl _value,
      $Res Function(_$SignInWithGoogleEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SignInWithGoogleEventImpl implements _SignInWithGoogleEvent {
  const _$SignInWithGoogleEventImpl();

  @override
  String toString() {
    return 'AuthEvent.signInWithGoogle()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignInWithGoogleEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() signInWithGoogle,
    required TResult Function() signInWithApple,
    required TResult Function(bool isNewUser) setUserStatus,
  }) {
    return signInWithGoogle();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? signInWithGoogle,
    TResult? Function()? signInWithApple,
    TResult? Function(bool isNewUser)? setUserStatus,
  }) {
    return signInWithGoogle?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? signInWithGoogle,
    TResult Function()? signInWithApple,
    TResult Function(bool isNewUser)? setUserStatus,
    required TResult orElse(),
  }) {
    if (signInWithGoogle != null) {
      return signInWithGoogle();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignInWithGoogleEvent value) signInWithGoogle,
    required TResult Function(_SignInWithAppleEvent value) signInWithApple,
    required TResult Function(_SetUserStatusEvent value) setUserStatus,
  }) {
    return signInWithGoogle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignInWithGoogleEvent value)? signInWithGoogle,
    TResult? Function(_SignInWithAppleEvent value)? signInWithApple,
    TResult? Function(_SetUserStatusEvent value)? setUserStatus,
  }) {
    return signInWithGoogle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignInWithGoogleEvent value)? signInWithGoogle,
    TResult Function(_SignInWithAppleEvent value)? signInWithApple,
    TResult Function(_SetUserStatusEvent value)? setUserStatus,
    required TResult orElse(),
  }) {
    if (signInWithGoogle != null) {
      return signInWithGoogle(this);
    }
    return orElse();
  }
}

abstract class _SignInWithGoogleEvent implements AuthEvent {
  const factory _SignInWithGoogleEvent() = _$SignInWithGoogleEventImpl;
}

/// @nodoc
abstract class _$$SignInWithAppleEventImplCopyWith<$Res> {
  factory _$$SignInWithAppleEventImplCopyWith(_$SignInWithAppleEventImpl value,
          $Res Function(_$SignInWithAppleEventImpl) then) =
      __$$SignInWithAppleEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SignInWithAppleEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$SignInWithAppleEventImpl>
    implements _$$SignInWithAppleEventImplCopyWith<$Res> {
  __$$SignInWithAppleEventImplCopyWithImpl(_$SignInWithAppleEventImpl _value,
      $Res Function(_$SignInWithAppleEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SignInWithAppleEventImpl implements _SignInWithAppleEvent {
  const _$SignInWithAppleEventImpl();

  @override
  String toString() {
    return 'AuthEvent.signInWithApple()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignInWithAppleEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() signInWithGoogle,
    required TResult Function() signInWithApple,
    required TResult Function(bool isNewUser) setUserStatus,
  }) {
    return signInWithApple();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? signInWithGoogle,
    TResult? Function()? signInWithApple,
    TResult? Function(bool isNewUser)? setUserStatus,
  }) {
    return signInWithApple?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? signInWithGoogle,
    TResult Function()? signInWithApple,
    TResult Function(bool isNewUser)? setUserStatus,
    required TResult orElse(),
  }) {
    if (signInWithApple != null) {
      return signInWithApple();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignInWithGoogleEvent value) signInWithGoogle,
    required TResult Function(_SignInWithAppleEvent value) signInWithApple,
    required TResult Function(_SetUserStatusEvent value) setUserStatus,
  }) {
    return signInWithApple(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignInWithGoogleEvent value)? signInWithGoogle,
    TResult? Function(_SignInWithAppleEvent value)? signInWithApple,
    TResult? Function(_SetUserStatusEvent value)? setUserStatus,
  }) {
    return signInWithApple?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignInWithGoogleEvent value)? signInWithGoogle,
    TResult Function(_SignInWithAppleEvent value)? signInWithApple,
    TResult Function(_SetUserStatusEvent value)? setUserStatus,
    required TResult orElse(),
  }) {
    if (signInWithApple != null) {
      return signInWithApple(this);
    }
    return orElse();
  }
}

abstract class _SignInWithAppleEvent implements AuthEvent {
  const factory _SignInWithAppleEvent() = _$SignInWithAppleEventImpl;
}

/// @nodoc
abstract class _$$SetUserStatusEventImplCopyWith<$Res> {
  factory _$$SetUserStatusEventImplCopyWith(_$SetUserStatusEventImpl value,
          $Res Function(_$SetUserStatusEventImpl) then) =
      __$$SetUserStatusEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool isNewUser});
}

/// @nodoc
class __$$SetUserStatusEventImplCopyWithImpl<$Res>
    extends _$AuthEventCopyWithImpl<$Res, _$SetUserStatusEventImpl>
    implements _$$SetUserStatusEventImplCopyWith<$Res> {
  __$$SetUserStatusEventImplCopyWithImpl(_$SetUserStatusEventImpl _value,
      $Res Function(_$SetUserStatusEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isNewUser = null,
  }) {
    return _then(_$SetUserStatusEventImpl(
      isNewUser: null == isNewUser
          ? _value.isNewUser
          : isNewUser // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$SetUserStatusEventImpl implements _SetUserStatusEvent {
  const _$SetUserStatusEventImpl({required this.isNewUser});

  @override
  final bool isNewUser;

  @override
  String toString() {
    return 'AuthEvent.setUserStatus(isNewUser: $isNewUser)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetUserStatusEventImpl &&
            (identical(other.isNewUser, isNewUser) ||
                other.isNewUser == isNewUser));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isNewUser);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetUserStatusEventImplCopyWith<_$SetUserStatusEventImpl> get copyWith =>
      __$$SetUserStatusEventImplCopyWithImpl<_$SetUserStatusEventImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() signInWithGoogle,
    required TResult Function() signInWithApple,
    required TResult Function(bool isNewUser) setUserStatus,
  }) {
    return setUserStatus(isNewUser);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? signInWithGoogle,
    TResult? Function()? signInWithApple,
    TResult? Function(bool isNewUser)? setUserStatus,
  }) {
    return setUserStatus?.call(isNewUser);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? signInWithGoogle,
    TResult Function()? signInWithApple,
    TResult Function(bool isNewUser)? setUserStatus,
    required TResult orElse(),
  }) {
    if (setUserStatus != null) {
      return setUserStatus(isNewUser);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignInWithGoogleEvent value) signInWithGoogle,
    required TResult Function(_SignInWithAppleEvent value) signInWithApple,
    required TResult Function(_SetUserStatusEvent value) setUserStatus,
  }) {
    return setUserStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignInWithGoogleEvent value)? signInWithGoogle,
    TResult? Function(_SignInWithAppleEvent value)? signInWithApple,
    TResult? Function(_SetUserStatusEvent value)? setUserStatus,
  }) {
    return setUserStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignInWithGoogleEvent value)? signInWithGoogle,
    TResult Function(_SignInWithAppleEvent value)? signInWithApple,
    TResult Function(_SetUserStatusEvent value)? setUserStatus,
    required TResult orElse(),
  }) {
    if (setUserStatus != null) {
      return setUserStatus(this);
    }
    return orElse();
  }
}

abstract class _SetUserStatusEvent implements AuthEvent {
  const factory _SetUserStatusEvent({required final bool isNewUser}) =
      _$SetUserStatusEventImpl;

  bool get isNewUser;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetUserStatusEventImplCopyWith<_$SetUserStatusEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AuthState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isGoogleLoading => throw _privateConstructorUsedError;
  bool get isAppleLoading => throw _privateConstructorUsedError;
  bool get isSuccess => throw _privateConstructorUsedError;
  bool get isGoogleSuccess => throw _privateConstructorUsedError;
  bool get isAppleSuccess => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  String? get successMessage => throw _privateConstructorUsedError;
  User? get user => throw _privateConstructorUsedError;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthStateCopyWith<AuthState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) then) =
      _$AuthStateCopyWithImpl<$Res, AuthState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isGoogleLoading,
      bool isAppleLoading,
      bool isSuccess,
      bool isGoogleSuccess,
      bool isAppleSuccess,
      String? errorMessage,
      String? successMessage,
      User? user});
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res, $Val extends AuthState>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isGoogleLoading = null,
    Object? isAppleLoading = null,
    Object? isSuccess = null,
    Object? isGoogleSuccess = null,
    Object? isAppleSuccess = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? user = freezed,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isGoogleLoading: null == isGoogleLoading
          ? _value.isGoogleLoading
          : isGoogleLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isAppleLoading: null == isAppleLoading
          ? _value.isAppleLoading
          : isAppleLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isGoogleSuccess: null == isGoogleSuccess
          ? _value.isGoogleSuccess
          : isGoogleSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isAppleSuccess: null == isAppleSuccess
          ? _value.isAppleSuccess
          : isAppleSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _value.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuthStateImplCopyWith<$Res>
    implements $AuthStateCopyWith<$Res> {
  factory _$$AuthStateImplCopyWith(
          _$AuthStateImpl value, $Res Function(_$AuthStateImpl) then) =
      __$$AuthStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isGoogleLoading,
      bool isAppleLoading,
      bool isSuccess,
      bool isGoogleSuccess,
      bool isAppleSuccess,
      String? errorMessage,
      String? successMessage,
      User? user});
}

/// @nodoc
class __$$AuthStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthStateImpl>
    implements _$$AuthStateImplCopyWith<$Res> {
  __$$AuthStateImplCopyWithImpl(
      _$AuthStateImpl _value, $Res Function(_$AuthStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isGoogleLoading = null,
    Object? isAppleLoading = null,
    Object? isSuccess = null,
    Object? isGoogleSuccess = null,
    Object? isAppleSuccess = null,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
    Object? user = freezed,
  }) {
    return _then(_$AuthStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isGoogleLoading: null == isGoogleLoading
          ? _value.isGoogleLoading
          : isGoogleLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isAppleLoading: null == isAppleLoading
          ? _value.isAppleLoading
          : isAppleLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isGoogleSuccess: null == isGoogleSuccess
          ? _value.isGoogleSuccess
          : isGoogleSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isAppleSuccess: null == isAppleSuccess
          ? _value.isAppleSuccess
          : isAppleSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _value.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
    ));
  }
}

/// @nodoc

class _$AuthStateImpl implements _AuthState {
  const _$AuthStateImpl(
      {this.isLoading = false,
      this.isGoogleLoading = false,
      this.isAppleLoading = false,
      this.isSuccess = false,
      this.isGoogleSuccess = false,
      this.isAppleSuccess = false,
      this.errorMessage = null,
      this.successMessage = null,
      this.user = null});

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isGoogleLoading;
  @override
  @JsonKey()
  final bool isAppleLoading;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey()
  final bool isGoogleSuccess;
  @override
  @JsonKey()
  final bool isAppleSuccess;
  @override
  @JsonKey()
  final String? errorMessage;
  @override
  @JsonKey()
  final String? successMessage;
  @override
  @JsonKey()
  final User? user;

  @override
  String toString() {
    return 'AuthState(isLoading: $isLoading, isGoogleLoading: $isGoogleLoading, isAppleLoading: $isAppleLoading, isSuccess: $isSuccess, isGoogleSuccess: $isGoogleSuccess, isAppleSuccess: $isAppleSuccess, errorMessage: $errorMessage, successMessage: $successMessage, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isGoogleLoading, isGoogleLoading) ||
                other.isGoogleLoading == isGoogleLoading) &&
            (identical(other.isAppleLoading, isAppleLoading) ||
                other.isAppleLoading == isAppleLoading) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.isGoogleSuccess, isGoogleSuccess) ||
                other.isGoogleSuccess == isGoogleSuccess) &&
            (identical(other.isAppleSuccess, isAppleSuccess) ||
                other.isAppleSuccess == isAppleSuccess) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isGoogleLoading,
      isAppleLoading,
      isSuccess,
      isGoogleSuccess,
      isAppleSuccess,
      errorMessage,
      successMessage,
      user);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthStateImplCopyWith<_$AuthStateImpl> get copyWith =>
      __$$AuthStateImplCopyWithImpl<_$AuthStateImpl>(this, _$identity);
}

abstract class _AuthState implements AuthState {
  const factory _AuthState(
      {final bool isLoading,
      final bool isGoogleLoading,
      final bool isAppleLoading,
      final bool isSuccess,
      final bool isGoogleSuccess,
      final bool isAppleSuccess,
      final String? errorMessage,
      final String? successMessage,
      final User? user}) = _$AuthStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isGoogleLoading;
  @override
  bool get isAppleLoading;
  @override
  bool get isSuccess;
  @override
  bool get isGoogleSuccess;
  @override
  bool get isAppleSuccess;
  @override
  String? get errorMessage;
  @override
  String? get successMessage;
  @override
  User? get user;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthStateImplCopyWith<_$AuthStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
