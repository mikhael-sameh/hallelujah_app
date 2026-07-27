import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/quiz_entity.dart';
import '../../domain/entities/quiz_question_entity.dart';

/// Active quiz state — manually defined (no freezed) because the loaded state
/// is mutable-ish (current index, answers map, timer) and frequently updated.
sealed class ActiveQuizState extends Equatable {
  const ActiveQuizState();

  @override
  List<Object?> get props => [];
}

class ActiveQuizInitial extends ActiveQuizState {
  const ActiveQuizInitial();
}

class ActiveQuizLoading extends ActiveQuizState {
  const ActiveQuizLoading();
}

class ActiveQuizLoaded extends ActiveQuizState {
  final QuizEntity quiz;
  final List<QuizQuestionEntity> questions;
  final int currentIndex;
  final Map<String, String> answers; // questionId → selected answer
  final int timeRemainingSeconds;

  const ActiveQuizLoaded({
    required this.quiz,
    required this.questions,
    required this.currentIndex,
    required this.answers,
    required this.timeRemainingSeconds,
  });

  int get totalQuestions => questions.length;
  QuizQuestionEntity get currentQuestion => questions[currentIndex];
  bool get isFirstQuestion => currentIndex == 0;
  bool get isLastQuestion => currentIndex == totalQuestions - 1;
  double get progressFraction => (currentIndex + 1) / totalQuestions;
  bool get isTimeCritical => timeRemainingSeconds < 60;

  /// Whether a particular question has been answered.
  bool isAnswered(int index) => answers.containsKey(questions[index].id);

  String get formattedTime {
    final minutes = timeRemainingSeconds ~/ 60;
    final seconds = timeRemainingSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  ActiveQuizLoaded copyWith({
    int? currentIndex,
    Map<String, String>? answers,
    int? timeRemainingSeconds,
  }) {
    return ActiveQuizLoaded(
      quiz: quiz,
      questions: questions,
      currentIndex: currentIndex ?? this.currentIndex,
      answers: answers ?? this.answers,
      timeRemainingSeconds: timeRemainingSeconds ?? this.timeRemainingSeconds,
    );
  }

  @override
  List<Object?> get props => [
        quiz,
        questions,
        currentIndex,
        answers,
        timeRemainingSeconds,
      ];
}

class ActiveQuizSubmitting extends ActiveQuizState {
  const ActiveQuizSubmitting();
}

class ActiveQuizSubmitted extends ActiveQuizState {
  final int answeredCount;
  final int totalQuestions;

  const ActiveQuizSubmitted({
    required this.answeredCount,
    required this.totalQuestions,
  });

  @override
  List<Object?> get props => [answeredCount, totalQuestions];
}

class ActiveQuizError extends ActiveQuizState {
  final Failure failure;

  const ActiveQuizError(this.failure);

  @override
  List<Object?> get props => [failure];
}
