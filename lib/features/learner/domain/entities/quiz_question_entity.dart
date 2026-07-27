import 'package:equatable/equatable.dart';

enum QuizQuestionType { multipleChoice, trueFalse }

class QuizQuestionEntity extends Equatable {
  final String id;
  final QuizQuestionType type;
  final String text;
  final List<String> options;
  final String correctAnswer;

  const QuizQuestionEntity({
    required this.id,
    required this.type,
    required this.text,
    required this.options,
    required this.correctAnswer,
  });

  /// Build from raw JSON map (the inner question objects inside quiz_json).
  factory QuizQuestionEntity.fromJson(Map<String, dynamic> json) {
    final rawType = json['type']?.toString();
    final type = rawType == 'true_false'
        ? QuizQuestionType.trueFalse
        : QuizQuestionType.multipleChoice;

    List<String> options;
    if (type == QuizQuestionType.trueFalse) {
      options = const ['True', 'False'];
    } else {
      final rawOptions = json['options'];
      if (rawOptions is List) {
        options = rawOptions.map((e) => e.toString()).toList();
      } else {
        options = const [];
      }
    }

    return QuizQuestionEntity(
      id: json['id']?.toString() ?? '',
      type: type,
      text: json['text']?.toString() ?? '',
      options: options,
      correctAnswer: json['correct_answer']?.toString() ?? '',
    );
  }

  @override
  List<Object?> get props => [id, type, text, options, correctAnswer];
}
