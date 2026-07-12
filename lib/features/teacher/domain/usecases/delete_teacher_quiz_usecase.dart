import '../../../../core/utils/either.dart';
import '../repositories/teacher_repository.dart';

class DeleteTeacherQuizUseCase {
  final TeacherRepository _repository;

  DeleteTeacherQuizUseCase(this._repository);

  Future<Result<void>> call(int id) {
    return _repository.deleteQuiz(id);
  }
}
