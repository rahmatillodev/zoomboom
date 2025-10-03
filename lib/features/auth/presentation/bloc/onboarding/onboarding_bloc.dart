import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:zoom_boom/features/auth/data/models/onbording_model.dart';
import 'package:zoom_boom/features/auth/domain/entities/onboarding_question_entity.dart';
import 'package:zoom_boom/features/auth/domain/repository/onboarding_repository.dart';

part 'onboarding_bloc.freezed.dart';
part 'onboarding_event.dart';
part 'onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final OnboardingRepository _repository;

  // Quiz questions for the final assessment
  final List<OnboardingAnswerQuestionModel> quizQuestions = [
    OnboardingAnswerQuestionModel(
      question: 'What does ZoomBoom AI analyze to help you grow?',
      options: [
        'Hashtags only',
        'Your content, audience, and niche',
        'Your favorite creators',
        'Trending memes',
      ],
      correctIndex: 1,
    ),
    OnboardingAnswerQuestionModel(
      question: 'How does our AI analyze your content?',
      options: [
        'Random guesses',
        'By flipping a coin',
        'By simulating algorithm',
        'Based on trends',
      ],
      correctIndex: 2,
    ),
    OnboardingAnswerQuestionModel(
      question: 'What’s the main goal of ZoomBoom AI?',
      options: [
        'Make your posts look pretty',
        'Growth with personalized insights',
        'Replace your creativity',
        'Give you free followers',
      ],
      correctIndex: 1,
    ),
  ];

  OnboardingBloc(this._repository) : super(const OnboardingState()) {
    on<OnboardingEvent>((event, emit) async {
      event.map(
        loadQuestions: (e) => _onLoadQuestions(e, emit),
        selectAnswer: (e) => _onSelectAnswer(e, emit),
        nextQuestion: (e) => _onNextQuestion(e, emit),
        previousQuestion: (e) => _onPreviousQuestion(e, emit),
        completeOnboarding: (e) => _onCompleteOnboarding(e, emit),
        selectQuizAnswer: (e) => _onSelectQuizAnswer(e, emit),
        checkQuizAnswer: (e) => _onCheckQuizAnswer(e, emit),
        nextQuizQuestion: (e) => _onNextQuizQuestion(e, emit),
        resetQuiz: (e) => _onResetQuiz(e, emit),
      );
    });
  }

  Future<void> _onLoadQuestions(LoadQuestions event, Emitter<OnboardingState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _repository.getOnboardingQuestions();
    final quizLength = quizQuestions.length;

    result.fold(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error,
      )),
      (questions) => emit(state.copyWith(
        isLoading: false,
        questions: questions,
        totalQuestions: quizLength,
        currentQuizQuestion: quizQuestions.isNotEmpty ? quizQuestions[0] : null,
      )),
    );
  }

  Future<void> _onSelectAnswer(SelectAnswer event, Emitter<OnboardingState> emit) async {
    final updatedAnswers = Map<String, Map<int, String>>.from(state.selectedAnswers);
    updatedAnswers[event.questionId] = event.selectedOptions;

    emit(state.copyWith(selectedAnswers: updatedAnswers));

    // Save answer to repository
    await _repository.saveOnboardingAnswer(event.questionId, event.selectedOptions);
  }

  Future<void> _onNextQuestion(NextQuestion event, Emitter<OnboardingState> emit) async {
    if (state.currentQuestionIndex < state.totalQuestions - 1) {
      emit(state.copyWith(
        currentQuestionIndex: state.currentQuestionIndex + 1,
      ));
    }
  }

  Future<void> _onPreviousQuestion(PreviousQuestion event, Emitter<OnboardingState> emit) async {
    if (state.currentQuestionIndex > 0) {
      emit(state.copyWith(
        currentQuestionIndex: state.currentQuestionIndex - 1,
      ));
    }
  }

  Future<void> _onCompleteOnboarding(
      CompleteOnboarding event, Emitter<OnboardingState> emit) async {
    emit(state.copyWith(isLoading: true));

    final result = await _repository.completeOnboarding();

    result.fold(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error,
      )),
      (_) => emit(state.copyWith(
        isLoading: false,
        isOnboardingCompleted: true,
        successMessage: 'Onboarding completed successfully!',
      )),
    );
  }

  void _onSelectQuizAnswer(SelectQuizAnswer event, Emitter<OnboardingState> emit) {
    emit(state.copyWith(
      selectedAnswerIndex: event.answerIndex,
      isAnswerChecked: false,
    ));
  }

  void _onCheckQuizAnswer(CheckQuizAnswer event, Emitter<OnboardingState> emit) {
    if (state.selectedAnswerIndex != null && state.currentQuizQuestion != null) {
      final isCorrect = state.selectedAnswerIndex == state.currentQuizQuestion!.correctIndex;
      emit(state.copyWith(
        isAnswerChecked: true,
        isAnswerCorrect: isCorrect,
      ));
    }
  }

  void _onNextQuizQuestion(NextQuizQuestion event, Emitter<OnboardingState> emit) {
    final currentQuizIndex = quizQuestions.indexOf(state.currentQuizQuestion!);
    if (currentQuizIndex < quizQuestions.length - 1) {
      emit(state.copyWith(
        currentQuizQuestion: quizQuestions[currentQuizIndex + 1],
        selectedAnswerIndex: null,
        isAnswerChecked: false,
        isAnswerCorrect: false,
        currentQuestionIndex: state.currentQuestionIndex + 1,
      ));
    } else {
      emit(state.copyWith(
        isOnboardingCompleted: true,
        successMessage: 'Quiz completed successfully!',
      ));
    }
  }

  void _onResetQuiz(ResetQuiz event, Emitter<OnboardingState> emit) {
    emit(state.copyWith(
      currentQuizQuestion: quizQuestions.isNotEmpty ? quizQuestions[0] : null,
      selectedAnswerIndex: null,
      isAnswerChecked: false,
      isAnswerCorrect: false,
    ));
  }
}
