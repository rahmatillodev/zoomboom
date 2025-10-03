part of 'onboarding_bloc.dart';

@freezed
class OnboardingEvent with _$OnboardingEvent {
  const factory OnboardingEvent.loadQuestions() = LoadQuestions;

  const factory OnboardingEvent.selectAnswer({
    required String questionId,
    required Map<int, String> selectedOptions,
  }) = SelectAnswer;

  const factory OnboardingEvent.nextQuestion() = NextQuestion;

  const factory OnboardingEvent.previousQuestion() = PreviousQuestion;

  const factory OnboardingEvent.completeOnboarding() = CompleteOnboarding;

  // Quiz-related events
  const factory OnboardingEvent.selectQuizAnswer({
    required int answerIndex,
  }) = SelectQuizAnswer;

  const factory OnboardingEvent.checkQuizAnswer() = CheckQuizAnswer;

  const factory OnboardingEvent.nextQuizQuestion() = NextQuizQuestion;

  const factory OnboardingEvent.resetQuiz() = ResetQuiz;
}
