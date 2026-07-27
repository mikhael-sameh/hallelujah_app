import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/quiz_entity.dart';
import '../../domain/usecases/get_quiz_questions_usecase.dart';
import '../../domain/usecases/submit_quiz_response_usecase.dart';
import 'active_quiz_state.dart';

class ActiveQuizCubit extends Cubit<ActiveQuizState> {
  final GetQuizQuestionsUseCase _getQuizQuestions;
  final SubmitQuizResponseUseCase _submitQuizResponse;

  Timer? _timer;

  ActiveQuizCubit({
    required GetQuizQuestionsUseCase getQuizQuestions,
    required SubmitQuizResponseUseCase submitQuizResponse,
  })  : _getQuizQuestions = getQuizQuestions,
        _submitQuizResponse = submitQuizResponse,
        super(const ActiveQuizInitial());

  /// Load quiz questions from the quiz_url and start the countdown.
  Future<void> loadQuiz(QuizEntity quiz) async {
    emit(const ActiveQuizLoading());

    final result = await _getQuizQuestions(quiz.quizUrl);
    if (isClosed) return;

    result.fold(
      (failure) => emit(ActiveQuizError(failure)),
      (questions) {
        if (questions.isEmpty) {
          emit(const ActiveQuizError(
            ServerFailure('This quiz has no questions.'),
          ));
          return;
        }

        // Duration is in minutes, convert to seconds
        final totalSeconds = (quiz.duration * 60).toInt();
        print("////////////////////////////////////////*****");
        emit(ActiveQuizLoaded(
          quiz: quiz,
          questions: questions,
          currentIndex: 0,
          answers: const {},
          timeRemainingSeconds: totalSeconds > 0 ? totalSeconds : 15 * 60,
        ));

        _startTimer();
      },
    );
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final currentState = state;
      if (currentState is ActiveQuizLoaded) {
        final remaining = currentState.timeRemainingSeconds - 1;
        if (remaining <= 0) {
          _timer?.cancel();
          submitQuiz(); // Auto-submit on timeout
        } else {
          emit(currentState.copyWith(timeRemainingSeconds: remaining));
        }
      }
    });
  }

  /// Select an answer for the current question.
  void selectAnswer(String questionId, String answer) {
    final currentState = state;
    if (currentState is ActiveQuizLoaded) {
      final updated = Map<String, String>.from(currentState.answers);
      updated[questionId] = answer;
      emit(currentState.copyWith(answers: updated));
    }
  }

  /// Navigate to the next question.
  void nextQuestion() {
    final currentState = state;
    if (currentState is ActiveQuizLoaded && !currentState.isLastQuestion) {
      emit(currentState.copyWith(
        currentIndex: currentState.currentIndex + 1,
      ));
    }
  }

  /// Navigate to the previous question.
  void previousQuestion() {
    final currentState = state;
    if (currentState is ActiveQuizLoaded && !currentState.isFirstQuestion) {
      emit(currentState.copyWith(
        currentIndex: currentState.currentIndex - 1,
      ));
    }
  }

  /// Jump to a specific question by index.
  void goToQuestion(int index) {
    final currentState = state;
    if (currentState is ActiveQuizLoaded &&
        index >= 0 &&
        index < currentState.totalQuestions) {
      emit(currentState.copyWith(currentIndex: index));
    }
  }

  /// Submit quiz responses to the backend.
  Future<void> submitQuiz() async {
    _timer?.cancel();
    final currentState = state;

    if (currentState is! ActiveQuizLoaded) return;

    final answers = currentState.answers;
    final totalQuestions = currentState.totalQuestions;
    final quizId = currentState.quiz.id;

    emit(const ActiveQuizSubmitting());

    // Convert answers map from {questionId: answer} to the API format
    final result = await _submitQuizResponse(quizId, answers);
    if (isClosed) return;

    result.fold(
      (failure) => emit(ActiveQuizError(failure)),
      (_) => emit(ActiveQuizSubmitted(
        answeredCount: answers.length,
        totalQuestions: totalQuestions,
      )),
    );
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
