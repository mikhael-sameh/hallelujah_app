import '../../../../core/utils/either.dart';
import '../entities/teacher_quiz_entity.dart';
import '../repositories/teacher_repository.dart';

class UpdateTeacherQuizUseCase {
  final TeacherRepository _repository;

  UpdateTeacherQuizUseCase(this._repository);

  Future<Result<TeacherQuizEntity>> call(int id, String title, String? description) {
    return _repository.updateQuiz(id, title, description);
  }
}
