import '../../../../core/utils/either.dart';
import '../repositories/teacher_repository.dart';

class DeleteLessonUseCase {
  final TeacherRepository _repository;

  DeleteLessonUseCase(this._repository);

  Future<Result<void>> call(int id) {
    return _repository.deleteLesson(id);
  }
}
