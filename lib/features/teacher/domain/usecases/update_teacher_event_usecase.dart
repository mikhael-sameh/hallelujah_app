import '../../../../core/utils/either.dart';
import '../entities/teacher_event_entity.dart';
import '../repositories/teacher_repository.dart';

class UpdateTeacherEventUseCase {
  final TeacherRepository _repository;

  UpdateTeacherEventUseCase(this._repository);

  Future<Result<TeacherEventEntity>> call(int id, String title, String? description, String eventDate) {
    return _repository.updateEvent(id, title, description, eventDate);
  }
}
