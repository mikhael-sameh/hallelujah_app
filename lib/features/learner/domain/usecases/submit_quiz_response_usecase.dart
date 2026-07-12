import '../../../../core/utils/either.dart';
import '../repositories/learner_repository.dart';

class SubmitQuizResponseUseCase {
  final LearnerRepository _repository;

  SubmitQuizResponseUseCase(this._repository);

  Future<Result<void>> call(int quizId, Map<String, dynamic> answers) {
    return _repository.submitQuizResponse(quizId, answers);
  }
}
