import 'package:zoom_boom/core/base/either.dart';
import 'package:zoom_boom/core/base/exceptions.dart';
import 'package:zoom_boom/features/auth/data/data_source/onboarding_data_source.dart';
import 'package:zoom_boom/features/auth/domain/entities/onboarding_question_entity.dart';
import 'package:zoom_boom/features/auth/domain/repository/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingDataSource _dataSource;

  OnboardingRepositoryImpl(this._dataSource);

  @override
  Future<Either<String, List<OnboardingQuestionEntity>>> getOnboardingQuestions() async {
    try {
      final questions = await _dataSource.getOnboardingQuestions();
      final entities = questions
          .map((q) => OnboardingQuestionEntity(
                id: q.id,
                question: q.question,
                options: q.options,
                isMultiSelect: q.isMultiSelect,
              ))
          .toList();
      return right(entities);
    } on ServerException catch (e) {
      return left(e.message);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Either<String, OnboardingProgressEntity>> saveOnboardingAnswer(
    String questionId,
    Map<int, String> selectedOptions,
  ) async {
    try {
      await _dataSource.saveOnboardingAnswer(questionId, selectedOptions);
      // For now, return a simple success response
      // In a real app, this would return the updated progress
      return right(const OnboardingProgressEntity(
        questions: [],
        answers: {},
      ));
    } on ServerException catch (e) {
      return left(e.message);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Either<String, OnboardingProgressEntity>> getOnboardingProgress() async {
    try {
      return right(const OnboardingProgressEntity(
        questions: [],
        answers: {},
      ));
    } on ServerException catch (e) {
      return left(e.message);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Either<String, void>> completeOnboarding() async {
    try {
      return right(null);
    } on ServerException catch (e) {
      return left(e.message);
    } catch (e) {
      rethrow;
    }
  }
}
