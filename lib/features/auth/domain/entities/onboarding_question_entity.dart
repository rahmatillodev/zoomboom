class OnboardingQuestionEntity {
  final String id;
  final String question;
  final List<String> options;
  final bool isMultiSelect;
  final bool isTextInput;
  final int? correctIndex;

  const OnboardingQuestionEntity({
    required this.id,
    required this.question,
    required this.options,
    this.isMultiSelect = false,
    this.isTextInput = false,
    this.correctIndex,
  });
}

class OnboardingAnswerEntity {
  final String questionId;
  final Map<int, String> selectedOptions;
  final bool isCorrect;

  const OnboardingAnswerEntity({
    required this.questionId,
    required this.selectedOptions,
    this.isCorrect = false,
  });
}

class OnboardingProgressEntity {
  final List<OnboardingQuestionEntity> questions;
  final Map<String, OnboardingAnswerEntity> answers;
  final int currentQuestionIndex;
  final bool isCompleted;

  const OnboardingProgressEntity({
    required this.questions,
    required this.answers,
    this.currentQuestionIndex = 0,
    this.isCompleted = false,
  });

  OnboardingProgressEntity copyWith({
    List<OnboardingQuestionEntity>? questions,
    Map<String, OnboardingAnswerEntity>? answers,
    int? currentQuestionIndex,
    bool? isCompleted,
  }) {
    return OnboardingProgressEntity(
      questions: questions ?? this.questions,
      answers: answers ?? this.answers,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
