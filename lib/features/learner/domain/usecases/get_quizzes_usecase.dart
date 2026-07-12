import '../../../../core/utils/either.dart';
import '../entities/quiz_entity.dart';
import '../repositories/learner_repository.dart';

class GetQuizzesUseCase {
  final LearnerRepository _repository;

  GetQuizzesUseCase(this._repository);

  Future<Result<List<QuizEntity>>> call({bool forceRefresh = false}) {
    return _repository.getQuizzes(forceRefresh: forceRefresh);
  }
}
