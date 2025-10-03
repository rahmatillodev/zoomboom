import 'package:zoom_boom/core/base/either.dart';
import 'package:zoom_boom/features/auth/domain/entities/onboarding_question_entity.dart';

abstract class OnboardingRepository {
  Future<Either<String, List<OnboardingQuestionEntity>>> getOnboardingQuestions();
  Future<Either<String, OnboardingProgressEntity>> saveOnboardingAnswer(
    String questionId,
    Map<int, String> selectedOptions,
  );
  Future<Either<String, OnboardingProgressEntity>> getOnboardingProgress();
  Future<Either<String, void>> completeOnboarding();
}
