import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:posthog_flutter/posthog_flutter.dart';
import 'package:zoom_boom/core/config/environment_config.dart';
import 'package:zoom_boom/core/di/dependencies_container.dart';
import 'package:zoom_boom/core/navigation/routes.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
import 'package:zoom_boom/features/app/initializer/presentation/bloc/initializer_bloc.dart';
import 'package:zoom_boom/features/app/initializer/presentation/pages/initializer_page.dart';
import 'package:zoom_boom/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:zoom_boom/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:zoom_boom/features/projects/presentation/bloc/content_bloc.dart';
import 'package:zoom_boom/features/upload/presentation/bloc/upload_bloc.dart';

/// This widget sets up the application with necessary providers and configurations.
// ignore: must_be_immutable
final class AppWidget extends StatefulWidget {
  /// The container holding the dependencies for the app.
  final DependenciesContainer dependenciesContainer;

  /// Creates an [AppWidget].
  const AppWidget({required this.dependenciesContainer, super.key});

  @override
  State<AppWidget> createState() => _AppWidgetState();
}

class _AppWidgetState extends State<AppWidget> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      final appsflyerReporter = widget.dependenciesContainer.appsflyerReporter;
      await appsflyerReporter.initializeAppsflyerSdk();
    });
  }

  @override
  Widget build(BuildContext context) {
    return DependenciesScope(
      dependencies: widget.dependenciesContainer,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => InitializerBloc(
              widget.dependenciesContainer.initializerRepository,
              widget.dependenciesContainer.networkInfoRepository,
              widget.dependenciesContainer.iapHandler,
            ),
          ),
          BlocProvider(
            create: (_) => AuthBloc(
              widget.dependenciesContainer.authRepository,
            ),
          ),
          BlocProvider(
            create: (_) => ProfileBloc(
              widget.dependenciesContainer.profileRepository,
            ),
          ),
          BlocProvider(
            create: (_) => ContentBloc(
              widget.dependenciesContainer.contentRepository,
            ),
          ),
          BlocProvider(
            create: (_) => UploadBloc(
              widget.dependenciesContainer.uploadRepository,
              widget.dependenciesContainer.aiService,
            ),
          ),
        ],
        child: AppBanner(
          env: widget.dependenciesContainer.envConfig.flavor,
          child: ScreenUtilInit(
            designSize: const Size(390, 844),
            builder: (context, child) => MaterialApp(
              navigatorObservers: [
                PosthogObserver(),
              ],
              theme: darkThemeData,
              navigatorKey: AppNavigator.appNavigator,
              home: const InitializerPage(),
            ),
          ),
        ),
      ),
    );
  }
}

/// A banner widget that displays a development indicator.
///
/// This widget displays a banner in development environment to indicate
/// that the application is running in development mode.
final class AppBanner extends StatelessWidget {
  /// The current environment flavor.
  final AppFlavors env;

  /// The child widget to display inside the banner.
  final Widget child;

  /// Creates an [AppBanner].
  const AppBanner({required this.env, required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    final isInDevEnv = env == AppFlavors.dev;

    if (!isInDevEnv) {
      return child;
    }
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Banner(
        color: Colors.red,
        message: 'Dev',
        location: BannerLocation.topEnd,
        child: child,
      ),
    );
  }
}
