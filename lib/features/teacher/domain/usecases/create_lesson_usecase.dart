import '../../../../core/utils/either.dart';
import '../entities/teacher_lesson_entity.dart';
import '../repositories/teacher_repository.dart';

class CreateLessonUseCase {
  final TeacherRepository _repository;

  CreateLessonUseCase(this._repository);

  Future<Result<TeacherLessonEntity>> call(String title, String? description, String? content) {
    return _repository.createLesson(title, description, content);
  }
}
