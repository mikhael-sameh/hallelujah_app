import 'package:dartz/dartz.dart';

import '../../../../core/error/exception_mapper.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/either.dart';
import '../../domain/entities/teacher_lesson_entity.dart';
import '../../domain/entities/teacher_learner_entity.dart';
import '../../domain/entities/teacher_event_entity.dart';
import '../../domain/entities/teacher_quiz_entity.dart';
import '../../domain/repositories/teacher_repository.dart';
import '../datasources/remote/teacher_remote_datasource.dart';
import '../models/teacher_lesson_dto.dart';
import '../models/teacher_learner_dto.dart';
import '../models/teacher_event_dto.dart';
import '../models/teacher_quiz_dto.dart';

class TeacherRepositoryImpl implements TeacherRepository {
  final TeacherRemoteDataSource _remoteDataSource;

  TeacherRepositoryImpl({required TeacherRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  Future<Result<T>> _guard<T>(Future<T> Function() call) async {
    try {
      return Right(await call());
    } on AppException catch (e) {
      return Left(ExceptionMapper.toFailure(e));
    } catch (e, st) {
      // ignore: avoid_print
      print('[TeacherRepository] Unexpected error: $e\n$st');
      return Left(UnknownFailure(e.toString()));
    }
  }

  // --- Lessons ---
  @override
  Future<Result<List<TeacherLessonEntity>>> getTeacherLessons() async {
    return _guard<List<TeacherLessonEntity>>(() async {
      final dtos = await _remoteDataSource.getTeacherLessons();
      return dtos.map((dto) => _mapLessonDto(dto)).toList();
    });
  }

  @override
  Future<Result<TeacherLessonEntity>> createLesson(String title, String? description, String? content) async {
    return _guard<TeacherLessonEntity>(() async {
      final dto = await _remoteDataSource.createLesson(title, description, content);
      return _mapLessonDto(dto);
    });
  }

  @override
  Future<Result<TeacherLessonEntity>> updateLesson(int id, String title, String? description, String? content) async {
    return _guard<TeacherLessonEntity>(() async {
      final dto = await _remoteDataSource.updateLesson(id, title, description, content);
      return _mapLessonDto(dto);
    });
  }

  @override
  Future<Result<void>> deleteLesson(int id) async {
    return _guard<void>(() async {
      await _remoteDataSource.deleteLesson(id);
    });
  }

  // --- Learners ---
  @override
  Future<Result<List<TeacherLearnerEntity>>> getLearners() async {
    return _guard<List<TeacherLearnerEntity>>(() async {
      final dtos = await _remoteDataSource.getLearners();
      return dtos.map((dto) => _mapLearnerDto(dto)).toList();
    });
  }

  @override
  Future<Result<void>> awardPointsToLearner(int learnerId, int points) async {
    return _guard<void>(() async {
      await _remoteDataSource.awardPointsToLearner(learnerId, points);
    });
  }

  // --- Events ---
  @override
  Future<Result<List<TeacherEventEntity>>> getTeacherEvents() async {
    return _guard<List<TeacherEventEntity>>(() async {
      final dtos = await _remoteDataSource.getTeacherEvents();
      return dtos.map((dto) => _mapEventDto(dto)).toList();
    });
  }

  @override
  Future<Result<TeacherEventEntity>> createEvent(String title, String? description, String eventDate) async {
    return _guard<TeacherEventEntity>(() async {
      final dto = await _remoteDataSource.createEvent(title, description, eventDate);
      return _mapEventDto(dto);
    });
  }

  @override
  Future<Result<TeacherEventEntity>> updateEvent(int id, String title, String? description, String eventDate) async {
    return _guard<TeacherEventEntity>(() async {
      final dto = await _remoteDataSource.updateEvent(id, title, description, eventDate);
      return _mapEventDto(dto);
    });
  }

  @override
  Future<Result<void>> deleteEvent(int id) async {
    return _guard<void>(() async {
      await _remoteDataSource.deleteEvent(id);
    });
  }

  // --- Quizzes ---
  @override
  Future<Result<List<TeacherQuizEntity>>> getTeacherQuizzes() async {
    return _guard<List<TeacherQuizEntity>>(() async {
      final dtos = await _remoteDataSource.getTeacherQuizzes();
      return dtos.map((dto) => _mapQuizDto(dto)).toList();
    });
  }

  @override
  Future<Result<TeacherQuizEntity>> createQuiz(String title, String? description) async {
    return _guard<TeacherQuizEntity>(() async {
      final dto = await _remoteDataSource.createQuiz(title, description);
      return _mapQuizDto(dto);
    });
  }

  @override
  Future<Result<TeacherQuizEntity>> updateQuiz(int id, String title, String? description) async {
    return _guard<TeacherQuizEntity>(() async {
      final dto = await _remoteDataSource.updateQuiz(id, title, description);
      return _mapQuizDto(dto);
    });
  }

  @override
  Future<Result<void>> deleteQuiz(int id) async {
    return _guard<void>(() async {
      await _remoteDataSource.deleteQuiz(id);
    });
  }

  // --- Mappers ---
  TeacherLessonEntity _mapLessonDto(TeacherLessonDto dto) => TeacherLessonEntity(
        id: dto.id,
        title: dto.title,
        description: dto.description,
        content: dto.content,
        coverImageUrl: dto.coverImageUrl,
        watcherCount: dto.watcherCount,
      );

  TeacherLearnerEntity _mapLearnerDto(TeacherLearnerDto dto) => TeacherLearnerEntity(
        id: dto.id,
        username: dto.username,
        email: dto.email,
        totalPoints: dto.totalPoints,
        currentStreak: dto.currentStreak,
        profileImageUrl: dto.profileImageUrl,
      );

  TeacherEventEntity _mapEventDto(TeacherEventDto dto) => TeacherEventEntity(
        id: dto.id,
        title: dto.title,
        description: dto.description,
        eventDate: dto.eventDate,
        coverImageUrl: dto.coverImageUrl,
        isPublished: dto.isPublished,
      );

  TeacherQuizEntity _mapQuizDto(TeacherQuizDto dto) => TeacherQuizEntity(
        id: dto.id,
        title: dto.title,
        description: dto.description,
        totalQuestions: dto.totalQuestions,
        isPublished: dto.isPublished,
      );
}
