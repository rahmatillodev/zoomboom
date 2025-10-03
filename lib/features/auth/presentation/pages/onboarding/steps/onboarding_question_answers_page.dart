// onboarding_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/navigation/routes.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/core/widgets/app_buttons.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
import 'package:zoom_boom/features/auth/presentation/bloc/onboarding/onboarding_bloc.dart';
import 'package:zoom_boom/features/auth/presentation/widgets/onboarding/onbording_answer_option.dart';

class OnboardingQuestionAnswersPage extends StatefulWidget {
  const OnboardingQuestionAnswersPage({super.key});

  @override
  State<OnboardingQuestionAnswersPage> createState() => _OnboardingQuestionAnswersPageState();
}

class _OnboardingQuestionAnswersPageState extends State<OnboardingQuestionAnswersPage> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnboardingBloc, OnboardingState>(
      listener: (context, state) {
        if (state.isOnboardingCompleted) {
          context.pushReplacementRoute(AppRoutes.onbordingPaywallPage(context));
        }
      },
      builder: (context, state) {
        if (state.currentQuizQuestion == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            64.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Text(
                'Question ${state.currentQuestionIndex + 1} of ${state.totalQuestions}',
                style: AppFonts.semibold12(color: AppColors.darkGrey),
              ),
            ),
            4.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Text(
                state.currentQuizQuestion!.question,
                style: AppFonts.semibold22(),
              ),
            ),
            16.verticalSpace,
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: state.currentQuizQuestion!.options.length,
                  itemBuilder: (context, index) {
                    return OnbordingAnswerOption(
                      option: state.currentQuizQuestion!.options[index],
                      index: index,
                      isSelected: state.selectedAnswerIndex == index,
                      isCorrect: state.isAnswerChecked &&
                          state.isAnswerCorrect &&
                          index == state.currentQuizQuestion!.correctIndex,
                      isWrong: state.isAnswerChecked &&
                          !state.isAnswerCorrect &&
                          state.selectedAnswerIndex == index,
                      isChecked: state.isAnswerChecked,
                      hasSelectedCorrectAnswer: state.isAnswerChecked && state.isAnswerCorrect,
                    );
                  },
                ),
              ),
            ),
            16.verticalSpace,
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                AnimatedSlide(
                  offset: state.isAnswerChecked ? Offset.zero : const Offset(0, 1),
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOut,
                  child: Container(
                    width: double.infinity,
                    height: 160.h,
                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                    color: state.isAnswerChecked
                        ? (state.isAnswerCorrect
                            ? AppColors.lightGreen.withValues(alpha: 0.5)
                            : AppColors.deepPurple)
                        : Colors.transparent,
                    child: state.isAnswerChecked
                        ? _AnswerFeedback(
                            isCorrect: state.isAnswerCorrect,
                            index: state.currentQuestionIndex,
                          )
                        : 26.verticalSpace,
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 160.h,
                  alignment: Alignment.topLeft,
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 16.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      42.verticalSpace,
                      SizedBox(
                        width: double.infinity,
                        child: _AnswerButtonBar(state: state),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _AnswerFeedback extends StatelessWidget {
  final bool isCorrect;
  final int index;

  const _AnswerFeedback({required this.isCorrect, required this.index});

  static const List<String> feedbacks = ['Correct!', 'Excellent!', 'Wonderful!'];

  @override
  Widget build(BuildContext context) {
    final message = isCorrect ? feedbacks[index % feedbacks.length] : 'Try again :(';

    return Text(
      message,
      style: AppFonts.heavy20(
        color: isCorrect ? AppColors.lightGreen : AppColors.redBase,
      ),
    );
  }
}

class _AnswerButtonBar extends StatelessWidget {
  final OnboardingState state;

  const _AnswerButtonBar({required this.state});

  @override
  Widget build(BuildContext context) {
    final isChecked = state.isAnswerChecked;
    final isCorrect = isChecked && state.isAnswerCorrect;
    final isWrong = isChecked && !isCorrect;
    final index = state.currentQuestionIndex;

    if (isCorrect) {
      return AppPrimaryButton(
        onPressed: () {
          final mixpanel = DependenciesScope.of(context).analyticsReporter;
          if (index == 0) {
            mixpanel.logEvent(
                event: OnBoardingHowItHelpsYouGrow('Your content, audience, and niche'));
          } else if (index == 1) {
            mixpanel.logEvent(event: OnBoardingHowItAnalyzesYourContent('By simulating algorithm'));
          } else if (index == 2) {
            mixpanel.logEvent(
                event: OnBoardingWhatsTheMainGoal('Growth with personalized insights'));
          }
          context.read<OnboardingBloc>().add(const OnboardingEvent.nextQuizQuestion());
        },
        text: 'Next',
      );
    }

    return AppPrimaryButton(
      onPressed: isChecked
          ? () {}
          : () {
              if (state.selectedAnswerIndex != null) {
                context.read<OnboardingBloc>().add(const OnboardingEvent.checkQuizAnswer());
              }
            },
      text: 'Check',
      color: isWrong ? AppColors.redBase : null,
    );
  }
}
