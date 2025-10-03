import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';

/// [BlocObserver] which logs all bloc state changes, errors and events.
final class AppBlocObserver extends BlocObserver {
  /// Creates an instance of [AppBlocObserver] with the provided logger.
  const AppBlocObserver(this._logger);

  /// Logger used to log information during bloc transitions.
  final Logger _logger;

  @override
  void onTransition(
    Bloc<Object?, Object?> bloc,
    Transition<Object?, Object?> transition,
  ) {
    final logMessage = StringBuffer()
      ..writeln('Bloc: ${bloc.runtimeType}')
      ..writeln('Event: ${transition.event.runtimeType}')
      ..writeln('Old State: ${transition.currentState.runtimeType}')
      ..write('New State: ${transition.nextState}');

    _logger.i(logMessage.toString());
    super.onTransition(bloc, transition);
  }

  @override
  void onError(BlocBase<Object?> bloc, Object error, StackTrace stackTrace) {
    _logger.e(
      'Error in ${bloc.runtimeType}',
      error: error,
      stackTrace: stackTrace,
    );
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onEvent(Bloc<Object?, Object?> bloc, Object? event) {
    _logger.d('${bloc.runtimeType} $event');
    super.onEvent(bloc, event);
  }

  @override
  void onChange(BlocBase<Object?> bloc, Change<Object?> change) {
    _logger.d(
      '${bloc.runtimeType} Change: ${change.currentState} -> ${change.nextState}',
    );
    super.onChange(bloc, change);
  }
}
