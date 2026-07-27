import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/error/exception_mapper.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/either.dart';
import '../../domain/entities/asset_entity.dart';
import '../../domain/entities/lesson_entity.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/entities/event_entity.dart';
import '../../domain/entities/quiz_entity.dart';
import '../../domain/entities/quiz_question_entity.dart';
import '../../domain/entities/church_entity.dart';
import '../../domain/repositories/learner_repository.dart';
import '../models/asset_dto.dart';
import '../models/lesson_dto.dart';
import '../models/profile_dto.dart';
import '../models/event_dto.dart';
import '../models/quiz_dto.dart';
import '../models/church_dto.dart';
import '../datasources/local/learner_local_datasource.dart';
import '../datasources/remote/learner_remote_datasource.dart';

class LearnerRepositoryImpl implements LearnerRepository {
  final LearnerRemoteDataSource _remoteDataSource;
  final LearnerLocalDataSource _localDataSource;

  LearnerRepositoryImpl({
    required LearnerRemoteDataSource remoteDataSource,
    required LearnerLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  Future<Result<T>> _guard<T>(Future<T> Function() call) async {
    try {
      return Right(await call());
    } on AppException catch (e) {
      return Left(ExceptionMapper.toFailure(e));
    } on DioException catch (e) {
      if (e.error is AppException) {
        return Left(ExceptionMapper.toFailure(e.error as AppException));
      }
      return Left(UnknownFailure(e.message ?? e.toString()));
    } catch (e, st) {
      // ignore: avoid_print
      print('[LearnerRepository] Unexpected error: $e\n$st');
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<ProfileEntity>> getProfile({bool forceRefresh = false}) async {
    return _guard(() async {
      if (!forceRefresh) {
        final cached = await _localDataSource.getCachedProfile();
        if (cached != null) return _mapProfileDto(cached);
      }
      final dto = await _remoteDataSource.getProfile();
      await _localDataSource.cacheProfile(dto);
      return _mapProfileDto(dto);
    });
  }

  @override
  Future<Result<List<LessonEntity>>> getLessons({bool forceRefresh = false}) async {
    return _guard(() async {
      if (!forceRefresh) {
        final cached = await _localDataSource.getCachedLessons();
        if (cached != null && cached.isNotEmpty) {
          return cached.map(_mapLessonDto).toList();
        }
      }
      final dtos = await _remoteDataSource.getLessons();
      await _localDataSource.cacheLessons(dtos);
      return dtos.map(_mapLessonDto).toList();
    });
  }

  @override
  Future<Result<List<EventEntity>>> getEvents({bool forceRefresh = false}) async {
    return _guard(() async {
      if (!forceRefresh) {
        final cached = await _localDataSource.getCachedEvents();
        if (cached != null && cached.isNotEmpty) {
          return cached.map(_mapEventDto).toList();
        }
      }
      final dtos = await _remoteDataSource.getEvents();
      await _localDataSource.cacheEvents(dtos);
      return dtos.map(_mapEventDto).toList();
    });
  }

  @override
  Future<Result<List<QuizEntity>>> getQuizzes({bool forceRefresh = false}) async {
    return _guard(() async {
      if (!forceRefresh) {
        final cached = await _localDataSource.getCachedQuizzes();
        if (cached != null && cached.isNotEmpty) {
          return cached.map(_mapQuizDto).toList();
        }
      }
      final dtos = await _remoteDataSource.getQuizzes();
      await _localDataSource.cacheQuizzes(dtos);
      return dtos.map(_mapQuizDto).toList();
    });
  }

  @override
  Future<Result<void>> submitQuizResponse(int quizId, Map<String, dynamic> answers) async {
    return _guard(() async {
      await _remoteDataSource.submitQuizResponse(quizId, answers);
    });
  }

  @override
  Future<Result<ChurchEntity>> getMyChurch({bool forceRefresh = false}) async {
    return _guard(() async {
      if (!forceRefresh) {
        final cached = await _localDataSource.getCachedChurch();
        if (cached != null) return _mapChurchDto(cached);
      }
      final dto = await _remoteDataSource.getMyChurch();
      await _localDataSource.cacheChurch(dto);
      return _mapChurchDto(dto);
    });
  }

  @override
  Future<Result<ChurchEntity>> joinChurch(String inviteCode) async {
    return _guard(() async {
      final dto = await _remoteDataSource.joinChurch(inviteCode);
      await _localDataSource.cacheChurch(dto);
      return _mapChurchDto(dto);
    });
  }

  @override
  Future<Result<void>> claimPoints() async {
    return _guard(() async {
      await _remoteDataSource.claimPoints();
    });
  }

  // ─── Lesson Content ────────────────────────────────────────

  @override
  Future<Result<List<AssetEntity>>> getLessonAssets(int lessonId) async {
    return _guard(() async {
      final dtos = await _remoteDataSource.getLessonAssets(lessonId);
      return dtos.map(_mapAssetDto).toList();
    });
  }

  @override
  Future<Result<AssetUrlEntity>> getAssetUrl(int assetId) async {
    return _guard(() async {
      final dto = await _remoteDataSource.getAssetUrl(assetId);
      return AssetUrlEntity(
        url: dto.url,
        mimeType: dto.mimeType,
        fileSize: dto.fileSize,
      );
    });
  }

  // ─── Active Quiz ───────────────────────────────────────────

  @override
  Future<Result<List<QuizQuestionEntity>>> getQuizQuestions(String quizUrl) async {
    return _guard(() async {
      return await _remoteDataSource.getQuizJson(quizUrl);
    });
  }

  // ─── DTO → Entity mappers ─────────────────────────────────

  ProfileEntity _mapProfileDto(ProfileDto dto) => ProfileEntity(
        id: dto.id,
        username: dto.username,
        role: dto.role,
        points: dto.points,
        churchId: dto.churchId,
        imageUrl: dto.imageUrl,
      );

  LessonEntity _mapLessonDto(LessonDto dto) => LessonEntity(
        id: dto.id,
        title: dto.title,
        description: dto.description,
        imageUrl: dto.imageUrl,
        createdBy: dto.createdBy,
        createdAt: dto.createdAt,
      );

  EventEntity _mapEventDto(EventDto dto) => EventEntity(
        id: dto.id,
        title: dto.title,
        dateTime: dto.dateTime,
        churchId: dto.churchId,
        createdBy: dto.createdBy,
        hasPoints: dto.hasPoints,
        points: dto.points,
        imageUrl: dto.imageUrl,
        createdAt: dto.createdAt,
        repeatedEventId: dto.repeatedEventId,
      );

  QuizEntity _mapQuizDto(QuizDto dto) => QuizEntity(
        id: dto.id,
        churchId: dto.churchId,
        title: dto.title,
        quizUrl: dto.quizUrl,
        totalScore: dto.totalScore,
        hasPoints: dto.hasPoints,
        points: dto.points,
        openAt: dto.openAt,
        closeAt: dto.closeAt,
        duration: dto.duration,
        createdBy: dto.createdBy,
        createdAt: dto.createdAt,
      );

  ChurchEntity _mapChurchDto(ChurchDto dto) => ChurchEntity(
        name: dto.name!,
        imageUrl: dto.imageUrl,
      );

  AssetEntity _mapAssetDto(AssetDto dto) => AssetEntity(
        id: dto.id,
        assetType: dto.assetType,
        originalFilename: dto.originalFilename,
        duration: dto.duration,
        fileSize: dto.fileSize,
      );
}

