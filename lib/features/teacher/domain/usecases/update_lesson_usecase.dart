import '../../../../core/utils/either.dart';
import '../entities/teacher_lesson_entity.dart';
import '../repositories/teacher_repository.dart';

class UpdateLessonUseCase {
  final TeacherRepository _repository;

  UpdateLessonUseCase(this._repository);

  Future<Result<TeacherLessonEntity>> call(int id, String title, String? description, String? content) {
    return _repository.updateLesson(id, title, description, content);
  }
}
