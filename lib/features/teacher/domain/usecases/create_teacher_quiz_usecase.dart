import '../../../../core/utils/either.dart';
import '../entities/teacher_quiz_entity.dart';
import '../repositories/teacher_repository.dart';

class CreateTeacherQuizUseCase {
  final TeacherRepository _repository;

  CreateTeacherQuizUseCase(this._repository);

  Future<Result<TeacherQuizEntity>> call(String title, String? description) {
    return _repository.createQuiz(title, description);
  }
}
