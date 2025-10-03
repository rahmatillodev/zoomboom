import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zoom_boom/features/app/initializer/presentation/pages/initializer_page.dart';
import 'package:zoom_boom/features/auth/presentation/pages/login/login_page.dart';
import 'package:zoom_boom/features/auth/presentation/pages/onboarding/onboarding_screen.dart';
import 'package:zoom_boom/features/main_page.dart';
import 'package:zoom_boom/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:zoom_boom/features/profile/presentation/pages/onbording_paywall_page.dart';
import 'package:zoom_boom/features/projects/presentation/pages/details/detail_page.dart';
import 'package:zoom_boom/features/sales/presentation/pages/sales_reward_page.dart';
import 'package:zoom_boom/features/upload/presentation/bloc/upload_bloc.dart';
import 'package:zoom_boom/features/upload/presentation/pages/progress_page.dart';
import 'package:zoom_boom/features/upload/presentation/pages/upload_page.dart';

/// Navigator key for the app's root navigator.
class AppNavigator {
  /// The global key for the app's root navigator.
  static final GlobalKey<NavigatorState> appNavigator = GlobalKey<NavigatorState>();

  const AppNavigator._();
}

/// A collection of route factories for the app's navigation system.
/// This class cannot be instantiated and provides static methods to create routes.
final class AppRoutes {
  const AppRoutes._();

  /// Main page route
  static PageRoute<dynamic> mainPage(BuildContext context) => MaterialPageRoute(
        settings: const RouteSettings(name: 'Main Page'),
        builder: (_) => const InitializerPage(),
      );

  static PageRoute<dynamic> uploadPage(BuildContext context) => MaterialPageRoute(
        settings: const RouteSettings(name: 'Upload Page'),
        builder: (_) => BlocProvider.value(
          value: context.read<UploadBloc>(),
          child: const UploadPage(),
        ),
      );

  static PageRoute<dynamic> salesRewardPage(BuildContext context) => MaterialPageRoute(
        builder: (_) => const SalesRewardPage(),
        settings: const RouteSettings(name: 'Sales Reward Page'),
      );

  static PageRoute<dynamic> onbordingPaywallPage(BuildContext context,
          {bool isFromLogin = false}) =>
      MaterialPageRoute(
        settings: const RouteSettings(name: 'Profile Pricing Page'),
        builder: (_) => BlocProvider.value(
          value: context.read<ProfileBloc>(),
          child: OnbordingPaywallPage(
            isFromLogin: isFromLogin,
          ),
        ),
      );

  static PageRoute<dynamic> detailPage(BuildContext context, String id,
          {bool isFromProgressPage = false}) =>
      MaterialPageRoute(
        settings: const RouteSettings(name: 'Detail Page'),
        builder: (_) => DetailPage(
          isFromProgressPage: isFromProgressPage,
          id: id,
        ),
      );

  // static PageRoute<dynamic> salesStepsPage(BuildContext context, StoreProduct product) =>
  //     MaterialPageRoute(
  //       settings: const RouteSettings(name: 'Sales Steps Page'),
  //       builder: (_) => BlocProvider.value(
  //         value: context.read<ProfileBloc>(),
  //         child: SalesStepsPage(product: product),
  //       ),
  //     );

  static PageRoute<dynamic> homePage(BuildContext context) => MaterialPageRoute(
        settings: const RouteSettings(name: 'Home Page'),
        builder: (_) => const MainPage(),
      );

  static PageRoute<dynamic> progressPage(BuildContext context, File videoFile) => MaterialPageRoute(
      settings: const RouteSettings(name: 'Progress Page'),
      builder: (_) => BlocProvider.value(
            value: context.read<UploadBloc>(),
            child: ProgressPage(videoFile: videoFile),
          ));

  static PageRoute<dynamic> loginPage(
    BuildContext context, {
    String? header,
    bool canPop = false,
  }) =>
      MaterialPageRoute(
        settings: const RouteSettings(name: 'Login Page'),
        builder: (_) => LoginPage(
          header: header,
          canPop: canPop,
        ),
      );

  static PageRoute<dynamic> onboardingPage(BuildContext context) => MaterialPageRoute(
        settings: const RouteSettings(name: 'Onboarding Page'),
        builder: (_) => const OnboardingScreen(),
      );
}

/// Extension methods for navigation
extension NavigatorExtension on BuildContext {
  /// Push a route onto the navigator
  Future<T?> pushRoute<T>(PageRoute<T> route) => Navigator.of(this).push(route);

  /// Pop a route from the navigator
  void popRoute<T>([T? result]) => Navigator.of(this).pop(result);

  /// Push a replacement route onto the navigator
  Future<T?> pushReplacementRoute<T>(PageRoute<T> route) =>
      Navigator.of(this).pushReplacement(route);

  /// Push a route and remove all previous routes until the predicate is true
  Future<T?> pushAndRemoveUntilRoute<T>(
    PageRoute<T> route, {
    bool Function(Route<dynamic>)? predicate,
  }) =>
      Navigator.of(this).pushAndRemoveUntil(
        route,
        predicate ?? (route) => false,
      );
}
