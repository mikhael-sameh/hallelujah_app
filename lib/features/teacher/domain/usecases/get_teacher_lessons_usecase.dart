import '../../../../core/utils/either.dart';
import '../entities/teacher_lesson_entity.dart';
import '../repositories/teacher_repository.dart';

class GetTeacherLessonsUseCase {
  final TeacherRepository _repository;

  GetTeacherLessonsUseCase(this._repository);

  Future<Result<List<TeacherLessonEntity>>> call() {
    return _repository.getTeacherLessons();
  }
}
