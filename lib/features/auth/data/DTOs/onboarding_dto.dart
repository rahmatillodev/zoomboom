import 'package:json_annotation/json_annotation.dart';
import 'package:zoom_boom/features/auth/domain/entities/onboarding_question_entity.dart';

part 'onboarding_dto.g.dart';

@JsonSerializable()
class OnboardingQuestionDto {
  @JsonKey(name: 'id')
  final String id;

  @JsonKey(name: 'question')
  final String question;

  @JsonKey(name: 'options')
  final List<String> options;

  @JsonKey(name: 'isMultiSelect')
  final bool isMultiSelect;

  @JsonKey(name: 'correctIndex')
  final int? correctIndex;

  const OnboardingQuestionDto({
    required this.id,
    required this.question,
    required this.options,
    this.isMultiSelect = false,
    this.correctIndex,
  });

  factory OnboardingQuestionDto.fromJson(Map<String, dynamic> json) =>
      _$OnboardingQuestionDtoFromJson(json);

  Map<String, dynamic> toJson() => _$OnboardingQuestionDtoToJson(this);

  OnboardingQuestionEntity toEntity() => OnboardingQuestionEntity(
        id: id,
        question: question,
        options: options,
        isMultiSelect: isMultiSelect,
        correctIndex: correctIndex,
      );
}

@JsonSerializable()
class OnboardingAnswerDto {
  @JsonKey(name: 'questionId')
  final String questionId;

  @JsonKey(name: 'selectedOptions')
  final Map<String, String> selectedOptions;

  @JsonKey(name: 'isCorrect')
  final bool isCorrect;

  const OnboardingAnswerDto({
    required this.questionId,
    required this.selectedOptions,
    this.isCorrect = false,
  });

  factory OnboardingAnswerDto.fromJson(Map<String, dynamic> json) =>
      _$OnboardingAnswerDtoFromJson(json);

  Map<String, dynamic> toJson() => _$OnboardingAnswerDtoToJson(this);

  OnboardingAnswerEntity toEntity() => OnboardingAnswerEntity(
        questionId: questionId,
        selectedOptions: selectedOptions.map((key, value) => MapEntry(int.parse(key), value)),
        isCorrect: isCorrect,
      );
}

@JsonSerializable()
class OnboardingProgressDto {
  @JsonKey(name: 'questions')
  final List<OnboardingQuestionDto> questions;

  @JsonKey(name: 'answers')
  final Map<String, OnboardingAnswerDto> answers;

  @JsonKey(name: 'currentQuestionIndex')
  final int currentQuestionIndex;

  @JsonKey(name: 'isCompleted')
  final bool isCompleted;

  const OnboardingProgressDto({
    required this.questions,
    required this.answers,
    this.currentQuestionIndex = 0,
    this.isCompleted = false,
  });

  factory OnboardingProgressDto.fromJson(Map<String, dynamic> json) =>
      _$OnboardingProgressDtoFromJson(json);

  Map<String, dynamic> toJson() => _$OnboardingProgressDtoToJson(this);

  OnboardingProgressEntity toEntity() => OnboardingProgressEntity(
        questions: questions.map((q) => q.toEntity()).toList(),
        answers: answers.map((key, value) => MapEntry(key, value.toEntity())),
        currentQuestionIndex: currentQuestionIndex,
        isCompleted: isCompleted,
      );
}
