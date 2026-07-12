import '../../../../core/utils/either.dart';
import '../repositories/teacher_repository.dart';

class DeleteTeacherEventUseCase {
  final TeacherRepository _repository;

  DeleteTeacherEventUseCase(this._repository);

  Future<Result<void>> call(int id) {
    return _repository.deleteEvent(id);
  }
}
