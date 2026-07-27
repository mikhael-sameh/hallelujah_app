import '../../../../core/utils/either.dart';
import '../entities/quiz_question_entity.dart';
import '../repositories/learner_repository.dart';

class GetQuizQuestionsUseCase {
  final LearnerRepository _repository;

  GetQuizQuestionsUseCase(this._repository);

  Future<Result<List<QuizQuestionEntity>>> call(String quizUrl) {
    return _repository.getQuizQuestions(quizUrl);
  }
}
