import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:zoom_boom/core/base/exceptions.dart';
import 'package:zoom_boom/features/auth/presentation/pages/onboarding/steps/onboarding_questions_page.dart';

abstract class OnboardingDataSource {
  Future<List<OnboardingQuestion>> getOnboardingQuestions();
  Future<void> saveOnboardingAnswer(String questionId, Map<int, String> selectedOptions);
  Future<Map<String, Map<int, String>>> getOnboardingAnswers();
}

class OnboardingDataSourceImpl implements OnboardingDataSource {
  @override
  Future<List<OnboardingQuestion>> getOnboardingQuestions() async {
    try {
      final response = await rootBundle.loadString('assets/json/onboarding_questions.json');
      final data = jsonDecode(response) as List<dynamic>;
      return data.map((e) => OnboardingQuestion.fromJson(e as Map<String, dynamic>)).toList();
    } catch (e) {
      throw ServerException('Failed to load onboarding questions: $e');
    }
  }

  @override
  Future<void> saveOnboardingAnswer(String questionId, Map<int, String> selectedOptions) async {
    try {
      // In a real app, this would save to local storage or API
      // For now, we'll just store in memory
      // This could be implemented with SharedPreferences or Hive
    } catch (e) {
      throw ServerException('Failed to save onboarding answer: $e');
    }
  }

  @override
  Future<Map<String, Map<int, String>>> getOnboardingAnswers() async {
    try {
      // In a real app, this would retrieve from local storage or API
      // For now, return empty map
      return {};
    } catch (e) {
      throw ServerException('Failed to get onboarding answers: $e');
    }
  }
}
