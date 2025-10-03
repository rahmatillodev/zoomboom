// ignore_for_file: use_build_context_synchronously

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uuid/uuid.dart';
import 'package:zoom_boom/core/base/either.dart';
import 'package:zoom_boom/core/services/analytics/analytics_reporter.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/services/analytics/posthog/posthog_reporter.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/core/widgets/app_buttons.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
import 'package:zoom_boom/features/auth/domain/entities/onboarding_question_entity.dart';
import 'package:zoom_boom/features/auth/domain/repository/onboarding_repository.dart';
import 'package:zoom_boom/features/auth/presentation/bloc/onboarding/onboarding_bloc.dart';
import 'package:zoom_boom/features/auth/presentation/pages/onboarding/steps/onboarding_ai_help_intro_page.dart';
import 'package:zoom_boom/features/auth/presentation/pages/onboarding/steps/onboarding_analysis_complete_page.dart';
import 'package:zoom_boom/features/auth/presentation/pages/onboarding/steps/onboarding_page_chart.dart';
import 'package:zoom_boom/features/auth/presentation/pages/onboarding/steps/onboarding_progress_page.dart';
import 'package:zoom_boom/features/auth/presentation/pages/onboarding/steps/onboarding_question_answers_page.dart';
import 'package:zoom_boom/features/auth/presentation/pages/onboarding/steps/onboarding_questions_page.dart';
import 'package:zoom_boom/features/auth/presentation/pages/onboarding/steps/onboarding_steps_page.dart';
import 'package:zoom_boom/features/auth/presentation/pages/onboarding/steps/onboarding_struggles_page.dart';
import 'package:zoom_boom/features/auth/presentation/pages/onboarding/steps/onboarding_welcome_page.dart';
import 'package:zoom_boom/features/profile/presentation/bloc/profile_bloc.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  List<Widget> pages = [];

  final Map<String, Map<int, String>> selectedAnswers = {};
  bool _showBottomButton = true;

  @override
  void initState() {
    super.initState();
    _loadPages();
  }

  void _startPage13Timer() {
    _showBottomButton = false;
    setState(() {});
    Future.delayed(const Duration(seconds: 7), () {
      if (_currentPage == 12) {
        setState(() {
          _showBottomButton = true;
        });
      }
    });
  }

  Future<void> _loadPages() async {
    final response = await rootBundle.loadString(
      'assets/json/onboarding_questions.json',
    );
    final data = jsonDecode(response) as List<dynamic>;
    final questions =
        data.map((e) => OnboardingQuestion.fromJson(e as Map<String, dynamic>)).toList();

    setState(() {
      pages = [
        const _OnboardingPageWrapper(child: OnboardingWelcomePage()),
        // const _OnboardingPageWrapper(child: OnboardingTeaserPage()),
        ...questions.asMap().entries.map((entry) {
          final q = entry.value;
          return _OnboardingPageWrapper(
            child: OnboardingQuestionsPage(
              question: q,
              onNext: _nextPage,
              onAnswered: (questionId, answerMap) {
                setState(() {
                  selectedAnswers[questionId] = answerMap;
                });
              },
              currentAnswer: selectedAnswers[entry.key.toString()],
            ),
          );
        }),
        const OnboardingPageChart(),
        OnboardingStrugglesPage(
          onNext: _nextPage,
          selectedAnswers: selectedAnswers['4'],
          getSelectedAnswers: () => selectedAnswers['4'],
        ),
        const OnboardingAiHelpIntroPage(),
        const OnboardingStepsPage(),
        OnboardingProgressPage(onNext: _nextPage),
        OnboardingAnalysisCompletePage(
          selectedAnswers: selectedAnswers,
        ),
        BlocProvider(
          create: (context) => OnboardingBloc(
            MockOnboardingRepository(),
          )..add(const OnboardingEvent.loadQuestions()),
          child: const OnboardingQuestionAnswersPage(),
        ),
      ];
    });
  }

  final loggedQuestions = <String>{};
  Future<void> _logAnalytics() async {
    if (_currentPage >= 1 && _currentPage <= 8) {
      final analytics = DependenciesScope.of(context).analyticsReporter as PostHogReporter;

      for (final entry in selectedAnswers.entries) {
        final questionId = entry.key;
        if (loggedQuestions.contains(questionId)) continue;
        final answers = entry.value;
        switch (questionId) {
          case '0':
            // Handle firstname and lastname
            final firstname = answers[0] ?? '';
            final lastname = answers[1] ?? '';
            context
                .read<ProfileBloc>()
                .add(ProfileEvent.setUserName(firstname.trim(), lastname.trim()));
            await analytics.introduceUser(
                user: AnalyticsUser(
              id: const Uuid().v4(),
              firstName: firstname,
              lastName: lastname,
            ));
            await analytics.logEvent(event: OnBoardingNameSelection('$firstname $lastname'));

            final appsflyerReporter = DependenciesScope.of(context).appsflyerReporter;

            final iapHandler = DependenciesScope.of(context).iapHandler;

            final appsflyerId = await appsflyerReporter.getUserId();

            if (appsflyerId != null) {
              final posthogId = await analytics.getUserId();
              await iapHandler.setAttributionData(
                appsflyerId: appsflyerId,
                posthogId: posthogId ?? '',
              );
            }

            final idfa = await appsflyerReporter.getIDFA();
            await analytics.setPersonProperties(properties: {
              'ATT': idfa == null ? 'Denied' : 'Authorized',
            });

          case '1':
            await analytics.logEvent(event: OnBoardingPlatformSelection(answers));
            await analytics.setPersonProperties(properties: {
              'platforms': answers.values.join(','),
            });
          case '2':
            await analytics.logEvent(
                event: OnBoardingContentCreationExperience(answers.values.first));
            await analytics.setPersonProperties(properties: {
              'content_creation_experience': answers.values.first,
            });
          case '3':
            await analytics.logEvent(event: OnBoardingRecentVideoViews(answers.values.first));
            await analytics.setPersonProperties(properties: {
              'recent_video_views': answers.values.first,
            });
          case '4':
            await analytics.logEvent(event: OnBoardingCreatorStruggle(answers));
            await analytics.setPersonProperties(properties: {
              'struggles': answers.values.join(','),
            });
          case '5':
            await analytics.logEvent(event: OnBoardingCreatorVideoType(answers.values.first));
            await analytics.setPersonProperties(properties: {
              'content_type': answers.values.first,
            });
          case '6':
            await analytics.logEvent(event: OnBoardingGenderSelection(answers.values.first));
            await analytics.setPersonProperties(properties: {
              'gender': answers.values.first,
            });
          case '7':
            debugPrint('Age group: ${answers.values.first}');
            await analytics.logEvent(event: OnBoardingAgeGroupSelection(answers.values.first));
            await analytics.setPersonProperties(properties: {
              'age_group': answers.values.first,
            });
        }
        loggedQuestions.add(questionId);
      }
    }
  }

  void _nextPage() {
    if (_currentPage < pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      _logAnalytics();
    }
  }

  bool _isButtonEnabled() {
    if (_currentPage >= 1 && _currentPage <= 8) {
      final questionId = (_currentPage - 1).toString();
      final answers = selectedAnswers[questionId];

      if (answers == null || answers.isEmpty) return false;

      final values = answers.values.toList();

      if (questionId == '0') {
        if (values.length < 2) return false;
        final hasNonEmptyValueUsername = values.elementAt(0).trim().isNotEmpty;
        final hasNonEmptyValueLastName = values.elementAt(1).trim().isNotEmpty;
        return hasNonEmptyValueUsername && hasNonEmptyValueLastName;
      }
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final questionCount = pages
        .whereType<_OnboardingPageWrapper>()
        .where((w) => w.child is OnboardingQuestionsPage)
        .length;
    final isQuestionPage = _currentPage >= 1 && _currentPage < 1 + questionCount;

    final currentQuestionIndex = _currentPage - 1;
    final progress = currentQuestionIndex / questionCount;

    return Scaffold(
      backgroundColor: AppColors.almostBlack,
      body: pages.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isQuestionPage)
                  SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Row(
                        children: [
                          const Spacer(flex: 8),
                          SizedBox(
                            width: 150.w,
                            child: TweenAnimationBuilder<double>(
                              tween: Tween<double>(
                                begin: 0.0,
                                end: progress.clamp(0.0, 1.0),
                              ),
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeInOut,
                              builder: (context, animatedValue, child) {
                                return LinearProgressIndicator(
                                  value: animatedValue,
                                  backgroundColor: AppColors.darkBackground,
                                  color: AppColors.lightGreen,
                                  minHeight: 4.h,
                                  borderRadius: BorderRadius.circular(10.r),
                                );
                              },
                            ),
                          ),
                          const Spacer(flex: 5),
                          Text(
                            '$currentQuestionIndex/$questionCount',
                            style: AppFonts.semibold12(
                              color: AppColors.darkGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    onPageChanged: (index) {
                      setState(() {
                        _currentPage = index;
                      });

                      if (index == 12) {
                        _startPage13Timer();
                      } else {
                        _showBottomButton = true;
                      }
                    },
                    children: pages,
                  ),
                ),
              ],
            ),
      bottomNavigationBar: pages.isEmpty ||
              !_showBottomButton ||
              _currentPage == 13 ||
              _currentPage == 15 ||
              _currentPage == 10
          ? null
          // : _currentPage == 0
          //     ? Padding(
          //         padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 32.h),
          //         child: Column(
          //           mainAxisSize: MainAxisSize.min,
          //           children: [
          //             AppPrimarySwipeButton(
          //               onPressed: () {
          //                 // TODO(subs): Uncomment before pushing to production
          //                 final mixpanel = DependenciesScope.of(context).analyticsReporter;
          //                 mixpanel.logEvent(event: const OnBoardingStarted());

          //                 _nextPage();

          //                 // TODO(subs): Remove this before pushing to production
          //                 // context.pushRoute(AppRoutes.loginPage(context));
          //               },
          //             ),
          //             TextButton(
          //               onPressed: () {
          //                 context.pushRoute(AppRoutes.profilePricingPage(
          //                   context,
          //                   // header: 'Welcome back!',
          //                   // canPop: true,
          //                 ));
          //                 // final mixpanel =
          //                 //     DependenciesScope.of(context).analyticsReporter as PostHogReporter;
          //                 // await mixpanel.setPersonProperties(properties: {
          //                 //   'abc': 'cbd',
          //                 // });
          //               },
          //               child: Text(
          //                 'Already have an account?',
          //                 style: AppFonts.medium14(
          //                   font: AppFontFamily.poppins,
          //                   color: AppColors.lightGreen,
          //                 ),
          //               ),
          //             ),
          //           ],
          //         ),
          //       )

          : Padding(
              padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 48.h),
              child: AppPrimaryButton(
                disabled: !_isButtonEnabled(),
                onPressed:
                    //  _currentPage == 10
                    //     ? () {
                    //         context.pushRoute(AppRoutes.loginPage(context));
                    //         context.read<AuthBloc>().add(
                    //               const AuthEvent.setUserStatus(isNewUser: false),
                    //             );
                    //         _nextPage();
                    //       }
                    //     :
                    _nextPage,
                text: _currentPage == 0
                    ? 'Get started'
                    : _currentPage == 9
                        ? 'Next'
                        : _currentPage == 11
                            ? "That's what I need"
                            : _currentPage == 12 || _currentPage == 14
                                ? 'Got It'
                                : 'Continue',
              ),
            ),
    );
  }
}

class _OnboardingPageWrapper extends StatelessWidget {
  final Widget child;
  const _OnboardingPageWrapper({required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(child: child),
          ),
        );
      },
    );
  }
}

class MockOnboardingRepository implements OnboardingRepository {
  @override
  Future<Either<String, List<OnboardingQuestionEntity>>> getOnboardingQuestions() async {
    return right([]);
  }

  @override
  Future<Either<String, OnboardingProgressEntity>> saveOnboardingAnswer(
    String questionId,
    Map<int, String> selectedOptions,
  ) async {
    return right(const OnboardingProgressEntity(
      questions: [],
      answers: {},
    ));
  }

  @override
  Future<Either<String, OnboardingProgressEntity>> getOnboardingProgress() async {
    return right(const OnboardingProgressEntity(
      questions: [],
      answers: {},
    ));
  }

  @override
  Future<Either<String, void>> completeOnboarding() async {
    return right(null);
  }
}
