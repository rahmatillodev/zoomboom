import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart' as bloc_concurrency;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zoom_boom/core/config/environment_config.dart';
import 'package:zoom_boom/core/di/dependency_composer.dart';
import 'package:zoom_boom/core/di/dependency_factory.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/utils/bloc_observer.dart';
import 'package:zoom_boom/core/utils/logger.dart';
import 'package:zoom_boom/features/app/app_runner/logic/initialization_process.dart';
import 'package:zoom_boom/features/app/app_runner/pages/app_widget.dart';
import 'package:zoom_boom/features/app/app_runner/pages/initialization_failed.dart';

/// A class responsible for running the application.
///
/// This class handles the initialization process and manages the application lifecycle.
final class AppRunner {
  /// Creates an [AppRunner].
  const AppRunner();

  /// Initializes and runs the application.
  ///
  /// This method sets up necessary configurations and starts the application.
  Future<void> initializeAndRun(EnvConfig env) async {
    // Create analytics reporter early for logging

    // Initialize Flutter bindings outside of runZonedGuarded
    final binding = WidgetsFlutterBinding.ensureInitialized();
    final analyticsReporter = await AnalyticsReporterFactory(env).create();
    // await analyticsReporter.logEvent(event: AppRunnerInitializationStarted(env.toString()));
    // await analyticsReporter.logEvent(event: const AppRunnerFlutterBindingsInitialized());

    // Preserve splash screen
    binding.deferFirstFrame();
    // await analyticsReporter.logEvent(event: const AppRunnerSplashScreenDeferred());

    // Override logging
    FlutterError.onError = logFlutterError;
    // await analyticsReporter.logEvent(event: const AppRunnerFlutterErrorHandlerSet());

    // Setup bloc observer and transformer
    Bloc.observer = AppBlocObserver(logger);
    // await analyticsReporter.logEvent(event: const AppRunnerBlocObserverSet());

    Bloc.transformer = bloc_concurrency.sequential();
    // await analyticsReporter.logEvent(event: const AppRunnerBlocTransformerSet());

    // At app startup
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    // await analyticsReporter.logEvent(event: const AppRunnerOrientationSet());

    Future<void> runZone() async {
      await runZonedGuarded(
        () async {
          try {
            // await analyticsReporter.logEvent(event: const AppRunnerInitializationProcessStarted());
            await InitializationProcess.run(env);
            // await analyticsReporter.logEvent(
            //   event: const AppRunnerInitializationProcessCompleted(),
            // );

            final dependenciesContainer = await DependencyComposer(envConfig: env).compose();
            // await analyticsReporter.logEvent(event: const AppRunnerDependenciesComposed());

            // Attach this widget to the root of the tree.
            runApp(AppWidget(dependenciesContainer: dependenciesContainer));
            // await analyticsReporter.logEvent(event: const AppRunnerAppStarted());
          } catch (e, stackTrace) {
            await analyticsReporter.logEvent(
                event: AppRunnerInitializationFailed(e.toString(), stackTrace.toString()));
            logger.e('Initialization failed', error: e, stackTrace: stackTrace);
            runApp(
              InitializationFailedApp(
                onPressed: () async => initializeAndRun(env),
              ),
            );
            // await analyticsReporter.logEvent(event: const AppRunnerInitializationFailedAppShown());
          } finally {
            // Allow rendering
            binding.allowFirstFrame();
            // await analyticsReporter.logEvent(event: const AppRunnerFirstFrameAllowed());
          }
        },
        (onError, stackTrace) async {
          await analyticsReporter.logEvent(
              event: AppRunnerUncaughtError(onError.toString(), stackTrace.toString()));
          logger.e('Uncaught error', error: onError, stackTrace: stackTrace);
          runApp(
            InitializationFailedApp(
              onPressed: () async => initializeAndRun(env),
            ),
          );
          // await analyticsReporter.logEvent(event: const AppRunnerInitializationFailedAppShown());
        },
      );
    }

    await runZone();
  }
}
