class OnboardingAnswerQuestionModel {
  final String question;
  final List<String> options;
  final int correctIndex;

  OnboardingAnswerQuestionModel({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}
