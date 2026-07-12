import '../../../../core/utils/either.dart';
import '../entities/teacher_event_entity.dart';
import '../repositories/teacher_repository.dart';

class CreateTeacherEventUseCase {
  final TeacherRepository _repository;

  CreateTeacherEventUseCase(this._repository);

  Future<Result<TeacherEventEntity>> call(String title, String? description, String eventDate) {
    return _repository.createEvent(title, description, eventDate);
  }
}
