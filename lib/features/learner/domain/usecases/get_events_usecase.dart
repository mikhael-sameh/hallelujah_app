import '../../../../core/utils/either.dart';
import '../entities/event_entity.dart';
import '../repositories/learner_repository.dart';

class GetEventsUseCase {
  final LearnerRepository _repository;

  GetEventsUseCase(this._repository);

  Future<Result<List<EventEntity>>> call({bool forceRefresh = false}) {
    return _repository.getEvents(forceRefresh: forceRefresh);
  }
}
