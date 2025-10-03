import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:posthog_flutter/posthog_flutter.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/core/widgets/app_animations.dart';
import 'package:zoom_boom/features/app/initializer/presentation/bloc/initializer_bloc.dart';
import 'package:zoom_boom/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:zoom_boom/features/auth/presentation/pages/login/login_page.dart';
import 'package:zoom_boom/features/auth/presentation/pages/onboarding/onboarding_screen.dart';
import 'package:zoom_boom/features/main_page.dart';
import 'package:zoom_boom/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:zoom_boom/features/profile/presentation/pages/onbording_paywall_page.dart';
import 'package:zoom_boom/features/projects/presentation/bloc/content_bloc.dart';
import 'package:zoom_boom/features/upload/presentation/bloc/upload_bloc.dart';

class InitializerPage extends StatefulWidget {
  const InitializerPage({super.key});

  @override
  State<InitializerPage> createState() => _InitializerPageState();
}

class _InitializerPageState extends State<InitializerPage> {
  @override
  void initState() {
    super.initState();
    context.read<InitializerBloc>().add(const InitializerEvent.checkStatus());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InitializerBloc, InitializerState>(
      builder: (_, state) {
        return state.map(
          load: (state) => const Scaffold(
            backgroundColor: AppColors.almostBlack,
            body: AppLoadingIndicator(),
          ),
          onboarding: (state) => Navigator(
            key: kDebugMode ? null : GlobalKey(),
            observers: [PosthogObserver()],
            onGenerateRoute: (_) => MaterialPageRoute(
              settings: const RouteSettings(name: 'Onboarding Screen'),
              builder: (context) => const OnboardingScreen(),
            ),
          ),
          authenticated: (state) => Navigator(
            key: kDebugMode ? null : GlobalKey(),
            onGenerateRoute: (_) => MaterialPageRoute(
              settings: const RouteSettings(name: 'Main App'),
              builder: (context) => MultiBlocProvider(
                providers: [
                  BlocProvider.value(
                    value: context.read<ProfileBloc>(),
                  ),
                  BlocProvider.value(
                    value: context.read<AuthBloc>(),
                  ),
                  BlocProvider.value(
                    value: context.read<ContentBloc>()
                      ..add(
                        const ContentEvent.getUserContents(),
                      ),
                  ),
                  BlocProvider.value(
                    value: context.read<UploadBloc>(),
                  ),
                ],
                child: const MainPage(),
              ),
            ),
          ),
          unAuthenticated: (state) => Navigator(
            key: kDebugMode ? null : GlobalKey(),
            observers: [PosthogObserver()],
            onGenerateRoute: (_) => MaterialPageRoute(
              settings: const RouteSettings(name: 'Login Screen'),
              builder: (context) => const LoginPage(header: 'Welcome back!'),
            ),
          ),
          subscriptionExpired: (state) => Navigator(
            key: kDebugMode ? null : GlobalKey(),
            observers: [PosthogObserver()],
            onGenerateRoute: (_) => MaterialPageRoute(
              settings: const RouteSettings(name: 'Subscription Expired'),
              builder: (context) => const OnbordingPaywallPage(isFromLogin: false),
            ),
          ),
          noConnection: (state) => Scaffold(
            backgroundColor: AppColors.almostBlack,
            body: Center(
                child: Text(
              'No connection internet',
              style: AppFonts.semibold30(),
            )),
          ),
        );
      },
    );
  }
}
