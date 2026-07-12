import '../../../../core/utils/either.dart';
import '../entities/teacher_learner_entity.dart';
import '../repositories/teacher_repository.dart';

class GetLearnersUseCase {
  final TeacherRepository _repository;

  GetLearnersUseCase(this._repository);

  Future<Result<List<TeacherLearnerEntity>>> call() {
    return _repository.getLearners();
  }
}
