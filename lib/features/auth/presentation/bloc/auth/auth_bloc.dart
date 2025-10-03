import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zoom_boom/features/auth/domain/repository/auth_repository.dart';

part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  /// Auth repository
  final AuthRepository _authRepository;

  /// Constructor
  AuthBloc(this._authRepository) : super(const AuthState()) {
    on<AuthEvent>((event, emit) async {
      await event.map(
        signInWithGoogle: (value) => _onSignInWithGoogle(value, emit),
        signInWithApple: (value) => _onSignInWithApple(value, emit),
        setUserStatus: (value) => _onSetUserStatus(value, emit),
      );
    });
  }

  /// Set the user status
  Future<void> _onSetUserStatus(
    _SetUserStatusEvent event,
    Emitter<AuthState> emit,
  ) async {
    await _authRepository.setUserStatus(isNewUser: event.isNewUser);
  }

  /// Sign in with Google
  Future<void> _onSignInWithGoogle(
    _SignInWithGoogleEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(
      isGoogleLoading: true,
      errorMessage: null,
      successMessage: null,
      isGoogleSuccess: false,
    ));

    final result = await _authRepository.signInWithGoogle();

    result.fold(
      (error) {
        emit(state.copyWith(
          isGoogleLoading: false,
          errorMessage: error,
          successMessage: null,
          isGoogleSuccess: false,
        ));
      },
      (data) {
        emit(state.copyWith(
          isGoogleLoading: false,
          errorMessage: null,
          successMessage: 'Signed in successfully',
          isGoogleSuccess: true,
          user: data.user,
        ));
      },
    );
  }

  /// Sign in with Apple
  Future<void> _onSignInWithApple(
    _SignInWithAppleEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(
      isAppleLoading: true,
      errorMessage: null,
      successMessage: null,
      isAppleSuccess: false,
    ));

    final result = await _authRepository.signInWithApple();

    result.fold(
      (error) {
        // Don't emit any state changes for cancellation - keep current state
        final isCancellation = error == 'Sign-in was cancelled';
        if (isCancellation) {
          // Just reset loading state without emitting other changes
          emit(state.copyWith(isAppleLoading: false));
        } else {
          emit(state.copyWith(
            isAppleLoading: false,
            errorMessage: error,
            successMessage: null,
            isAppleSuccess: false,
          ));
        }
      },
      (data) {
        emit(state.copyWith(
          isAppleLoading: false,
          errorMessage: null,
          successMessage: 'Signed in successfully',
          isAppleSuccess: true,
          user: data.user,
        ));
      },
    );
  }
}
