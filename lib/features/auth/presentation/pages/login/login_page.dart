// ignore_for_file: unawaited_futures

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;
import 'package:zoom_boom/core/constant/generated/assets.gen.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/services/analytics/posthog/posthog_reporter.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/core/widgets/app_buttons.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
import 'package:zoom_boom/features/app/initializer/presentation/bloc/initializer_bloc.dart';
import 'package:zoom_boom/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:zoom_boom/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:zoom_boom/features/profile/presentation/widgets/legal_document_bottom_sheet.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({
    super.key,
    this.header,
    this.result,
    this.canPop = false,
  });

  final String? header;
  final bool? result;
  final bool canPop;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isAppleLoading = false;
  bool _isGoogleLoading = false;

  void _setAppleLoading(bool value) {
    setState(() {
      _isAppleLoading = value;
    });
  }

  void _setGoogleLoading(bool value) {
    setState(() {
      _isGoogleLoading = value;
    });
  }

  @override
  void initState() {
    super.initState();

    if (widget.result ?? false) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final mixpanel = DependenciesScope.of(context).analyticsReporter;

        mixpanel.logEvent(event: const OnboardingSignUpViewed());
      });
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final mixpanel = DependenciesScope.of(context).analyticsReporter;

        mixpanel.logEvent(event: const LoginPageViewed());
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (_, state) {
        if (state.userFromDB != null) {
          final user = Supabase.instance.client.auth.currentUser;

          if (user != null) {
            final mixpanel = DependenciesScope.of(context).analyticsReporter as PostHogReporter;
            mixpanel.setAlias(user.id);

            // final mixpanel = DependenciesScope.of(context).analyticsReporter;
            // mixpanel.introduceUser(
            //   user: AnalyticsUser(
            //     id: user.id,
            //     firstName: state.userFromDB?.firstName ?? '',
            //     lastName: state.userFromDB?.lastName ?? '',
            //   ),
            // );
          }

          context.read<ProfileBloc>().add(const ProfileEvent.checkIfUserIsAnonymous());

          if (widget.canPop) {
            context.read<AuthBloc>().add(
                  const AuthEvent.setUserStatus(isNewUser: false),
                );
          }

          context.read<InitializerBloc>().add(const InitializerEvent.checkStatus());

          _setGoogleLoading(false);
          _setAppleLoading(false);
        }
      },
      listenWhen: (previous, current) =>
          previous.userFromDB != current.userFromDB && current.userFromDB != null,
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) async {
          if (state.errorMessage != null) {
            final mixpanel = DependenciesScope.of(context).analyticsReporter;
            mixpanel.logEvent(event: LoginPageSignInError(state.errorMessage!));
          }
          if (state.isAppleSuccess) {
            final mixpanel = DependenciesScope.of(context).analyticsReporter;

            mixpanel.logEvent(
                event: widget.result == null
                    ? LoginPageSignIn(method: SignUpMethod.apple)
                    : OnBoardingSignUp(method: SignUpMethod.apple));
          }

          if (state.isGoogleSuccess) {
            final mixpanel = DependenciesScope.of(context).analyticsReporter;

            mixpanel.logEvent(
                event: widget.result == null
                    ? LoginPageSignIn(method: SignUpMethod.google)
                    : OnBoardingSignUp(method: SignUpMethod.google));
          }

          if (state.isGoogleSuccess || state.isAppleSuccess) {
            // Save user to DB first, then the ProfileBloc listener will handle the rest
            context.read<ProfileBloc>().add(
                  const ProfileEvent.saveUserToDB(appsflyerId: ''),
                );
          }

          // Reset local loading states when bloc loading states change
          if (!state.isGoogleLoading && _isGoogleLoading) {
            _setGoogleLoading(false);
          }

          if (!state.isAppleLoading && _isAppleLoading) {
            _setAppleLoading(false);
          }
        },
        listenWhen: (previous, current) {
          final isGoogleSuccessChanged =
              previous.isGoogleSuccess != current.isGoogleSuccess && current.isGoogleSuccess;

          final isAppleSuccessChanged =
              previous.isAppleSuccess != current.isAppleSuccess && current.isAppleSuccess;

          // Also listen for loading state changes to reset local loading states
          final isGoogleLoadingChanged = previous.isGoogleLoading != current.isGoogleLoading;

          final isAppleLoadingChanged = previous.isAppleLoading != current.isAppleLoading;

          final isErrorMessageChanged =
              previous.errorMessage != current.errorMessage && current.errorMessage != null;

          return isGoogleSuccessChanged ||
              isAppleSuccessChanged ||
              isGoogleLoadingChanged ||
              isAppleLoadingChanged ||
              isErrorMessageChanged;
        },
        builder: (context, state) {
          return PopScope(
            canPop: widget.canPop,
            child: Scaffold(
              body: SafeArea(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 36.w),
                    child: Column(
                      children: [
                        const Spacer(flex: 2),
                        Text(
                          widget.header ?? 'One more step...',
                          style: AppFonts.regular16(),
                        ),
                        8.verticalSpace,
                        Text(
                          "Let's sign you in!",
                          style: AppFonts.semibold32(),
                        ),
                        32.verticalSpace,
                        Assets.illustrations.person.image(
                          height: 200.h,
                          width: 200.w,
                        ),
                        Text(
                          'Upload your video. Get analyzed. \nGo viral 🚀',
                          textAlign: TextAlign.center,
                          style: AppFonts.medium16(),
                        ),
                        const Spacer(flex: 3),
                        Text(
                          'Just tap to begin.',
                          style: AppFonts.light12(color: AppColors.lightGreyText),
                        ),
                        8.verticalSpace,
                        AppSecondaryButton(
                          iconLeft: true,
                          isLoading: _isAppleLoading,
                          onPressed: _isAppleLoading
                              ? () {}
                              : () {
                                  _setAppleLoading(true);
                                  // context.pushRoute(AppRoutes.mainPage(context));
                                  context.read<AuthBloc>().add(const AuthEvent.signInWithApple());
                                },
                          text: 'Continue with Apple ID',
                          icon: SvgPicture.asset(Assets.icons.apple),
                        ),
                        8.verticalSpace,
                        AppSecondaryButton(
                          iconLeft: true,
                          isLoading: _isGoogleLoading,
                          onPressed: _isGoogleLoading
                              ? () {}
                              : () {
                                  _setGoogleLoading(true);
                                  context.read<AuthBloc>().add(const AuthEvent.signInWithGoogle());
                                },
                          text: 'Continue with Google',
                          icon: SvgPicture.asset(Assets.icons.google),
                        ),
                        24.verticalSpace,
                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'By signing in, you agree to our ',
                                style: AppFonts.light12(color: AppColors.lightGreyText),
                              ),
                              TextSpan(
                                text: '\nTerms & Conditions',
                                style: AppFonts.light12(
                                  color: AppColors.lightGreen,
                                  decoration: TextDecoration.underline,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    final analytics =
                                        DependenciesScope.of(context).analyticsReporter;
                                    analytics.logEvent(event: const TermsOfServiceViewed());
                                    showLegalDocument(
                                      context,
                                      jsonPath: 'assets/json/terms_and_conditions.json',
                                    );
                                  },
                              ),
                              TextSpan(
                                text: ' and ',
                                style: AppFonts.light12(color: AppColors.lightGreyText),
                              ),
                              TextSpan(
                                text: 'Privacy Policy',
                                style: AppFonts.light12(
                                  color: AppColors.lightGreen,
                                  decoration: TextDecoration.underline,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    final analytics =
                                        DependenciesScope.of(context).analyticsReporter;
                                    analytics.logEvent(event: const PrivacyPolicyViewed());
                                    showLegalDocument(
                                      context,
                                      jsonPath: 'assets/json/privacy_policy.json',
                                    );
                                  },
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
