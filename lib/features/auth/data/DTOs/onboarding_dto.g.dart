// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OnboardingQuestionDto _$OnboardingQuestionDtoFromJson(
        Map<String, dynamic> json) =>
    OnboardingQuestionDto(
      id: json['id'] as String,
      question: json['question'] as String,
      options:
          (json['options'] as List<dynamic>).map((e) => e as String).toList(),
      isMultiSelect: json['isMultiSelect'] as bool? ?? false,
      correctIndex: (json['correctIndex'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OnboardingQuestionDtoToJson(
        OnboardingQuestionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'options': instance.options,
      'isMultiSelect': instance.isMultiSelect,
      'correctIndex': instance.correctIndex,
    };

OnboardingAnswerDto _$OnboardingAnswerDtoFromJson(Map<String, dynamic> json) =>
    OnboardingAnswerDto(
      questionId: json['questionId'] as String,
      selectedOptions: Map<String, String>.from(json['selectedOptions'] as Map),
      isCorrect: json['isCorrect'] as bool? ?? false,
    );

Map<String, dynamic> _$OnboardingAnswerDtoToJson(
        OnboardingAnswerDto instance) =>
    <String, dynamic>{
      'questionId': instance.questionId,
      'selectedOptions': instance.selectedOptions,
      'isCorrect': instance.isCorrect,
    };

OnboardingProgressDto _$OnboardingProgressDtoFromJson(
        Map<String, dynamic> json) =>
    OnboardingProgressDto(
      questions: (json['questions'] as List<dynamic>)
          .map((e) => OnboardingQuestionDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      answers: (json['answers'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
            k, OnboardingAnswerDto.fromJson(e as Map<String, dynamic>)),
      ),
      currentQuestionIndex:
          (json['currentQuestionIndex'] as num?)?.toInt() ?? 0,
      isCompleted: json['isCompleted'] as bool? ?? false,
    );

Map<String, dynamic> _$OnboardingProgressDtoToJson(
        OnboardingProgressDto instance) =>
    <String, dynamic>{
      'questions': instance.questions,
      'answers': instance.answers,
      'currentQuestionIndex': instance.currentQuestionIndex,
      'isCompleted': instance.isCompleted,
    };
