import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:zoom_boom/core/network/network_info.dart';
import 'package:zoom_boom/core/services/iap/iap_handler.dart';
import 'package:zoom_boom/features/app/initializer/domain/repository/initializer_repository.dart';

part 'initializer_bloc.freezed.dart';
part 'initializer_event.dart';
part 'initializer_state.dart';

/// Bloc for managing the initialization process.
class InitializerBloc extends Bloc<InitializerEvent, InitializerState> {
  /// Repository for handling initialization-related operations.
  final InitializerRepository _initializerRepository;

  /// Network info facade
  final NetworkInfoRepository _networkInfo;

  /// Profile repository
  final IAPHandler _iapHandler;

  /// Creates an instance of [InitializerBloc] with the given [_initializerRepository].
  InitializerBloc(
    this._initializerRepository,
    this._networkInfo,
    this._iapHandler,
  ) : super(const InitializerState.load()) {
    /// Maps incoming events to states.
    on<InitializerEvent>((event, emit) async {
      await event.map(
        /// Checks the authentication status.
        checkStatus: (value) async {
          /// Check if the device is connected to the internet.
          final isConnected = await _networkInfo.isConnected;
          if (!isConnected) {
            emit(const InitializerState.noConnection());
            return;
          }

          final isNewUser = await _initializerRepository.checkNewUser();
          if (isNewUser) {
            emit(const InitializerState.onboarding());
            return;
          }

          final result = await _initializerRepository.checkAuthState();

          if (!result) {
            emit(const InitializerState.unAuthenticated());
            return;
          }

          // TODO(subs): Uncomment this when we have a subscription handler
          final subscription = await _iapHandler.getCurrentSubscription();

          if (subscription == null) {
            emit(const InitializerState.subscriptionExpired());
            return;
          }

          emit(const InitializerState.authenticated());
        },

        /// Logs out the user.
        logOut: (value) async {
          final result = await _initializerRepository.clearAuthState();
          if (result) {
            emit(const InitializerState.unAuthenticated());
          }
        },
      );
    });
  }
}
