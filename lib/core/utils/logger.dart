import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

/// Global logger instance for the application.
final Logger logger = Logger(
  printer: PrettyPrinter(
    printEmojis: false,
    dateTimeFormat: DateTimeFormat.dateAndTime,
  ),
  output: ConsoleOutput(),
  level: Level.debug,
);

/// Logs Flutter framework errors.
///
/// This method is designed to be used as an error handler for
/// [FlutterError.onError].
void logFlutterError(FlutterErrorDetails details) {
  if (details.silent) {
    return;
  }

  final description = details.exceptionAsString();

  logger.e(
    'Flutter Error: $description',
    error: details.exception,
    stackTrace: details.stack,
  );
}

/// Logs errors that occur in the Zone.
void logZoneError(Object error, StackTrace stackTrace) {
  logger.e(
    'Zone Error',
    error: error,
    stackTrace: stackTrace,
  );
}
