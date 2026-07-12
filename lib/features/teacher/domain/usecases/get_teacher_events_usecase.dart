import '../../../../core/utils/either.dart';
import '../entities/teacher_event_entity.dart';
import '../repositories/teacher_repository.dart';

class GetTeacherEventsUseCase {
  final TeacherRepository _repository;

  GetTeacherEventsUseCase(this._repository);

  Future<Result<List<TeacherEventEntity>>> call() {
    return _repository.getTeacherEvents();
  }
}
