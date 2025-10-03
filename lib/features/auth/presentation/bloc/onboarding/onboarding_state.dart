part of 'onboarding_bloc.dart';

@freezed
class OnboardingState with _$OnboardingState {
  const factory OnboardingState({
    @Default(false) bool isLoading,
    @Default(null) String? errorMessage,
    @Default(null) String? successMessage,
    @Default([]) List<OnboardingQuestionEntity> questions,
    @Default({}) Map<String, Map<int, String>> selectedAnswers,
    @Default(0) int currentQuestionIndex,
    @Default(3) int totalQuestions,
    @Default(null) int? selectedAnswerIndex,
    @Default(false) bool isAnswerChecked,
    @Default(false) bool isAnswerCorrect,
    @Default(null) OnboardingAnswerQuestionModel? currentQuizQuestion,
    @Default(false) bool isOnboardingCompleted,
  }) = _OnboardingState;
}
