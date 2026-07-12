import '../../../../core/utils/either.dart';
import '../entities/lesson_entity.dart';
import '../repositories/learner_repository.dart';

class GetLessonsUseCase {
  final LearnerRepository _repository;

  GetLessonsUseCase(this._repository);

  Future<Result<List<LessonEntity>>> call({bool forceRefresh = false}) {
    return _repository.getLessons(forceRefresh: forceRefresh);
  }
}
