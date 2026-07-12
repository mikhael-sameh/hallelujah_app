import '../../../../core/utils/either.dart';
import '../entities/teacher_quiz_entity.dart';
import '../repositories/teacher_repository.dart';

class GetTeacherQuizzesUseCase {
  final TeacherRepository _repository;

  GetTeacherQuizzesUseCase(this._repository);

  Future<Result<List<TeacherQuizEntity>>> call() {
    return _repository.getTeacherQuizzes();
  }
}
