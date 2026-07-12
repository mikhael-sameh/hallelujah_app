import 'dart:convert';
import 'package:hive/hive.dart';
import '../../models/lesson_dto.dart';
import '../../models/profile_dto.dart';
import '../../models/event_dto.dart';
import '../../models/quiz_dto.dart';
import '../../models/church_dto.dart';

abstract class LearnerLocalDataSource {
  Future<ProfileDto?> getCachedProfile();
  Future<void> cacheProfile(ProfileDto profile);

  Future<List<LessonDto>?> getCachedLessons();
  Future<void> cacheLessons(List<LessonDto> lessons);

  Future<List<EventDto>?> getCachedEvents();
  Future<void> cacheEvents(List<EventDto> events);

  Future<List<QuizDto>?> getCachedQuizzes();
  Future<void> cacheQuizzes(List<QuizDto> quizzes);

  Future<ChurchDto?> getCachedChurch();
  Future<void> cacheChurch(ChurchDto church);
}

class LearnerLocalDataSourceImpl implements LearnerLocalDataSource {
  final Box _box;

  LearnerLocalDataSourceImpl(this._box);

  static const _profileKey = 'profile_cache';
  static const _lessonsKey = 'lessons_cache';
  static const _eventsKey = 'events_cache';
  static const _quizzesKey = 'quizzes_cache';
  static const _churchKey = 'church_cache';

  @override
  Future<ProfileDto?> getCachedProfile() async {
    final String? jsonStr = _box.get(_profileKey);
    if (jsonStr != null) return ProfileDto.fromJson(jsonDecode(jsonStr));
    return null;
  }

  @override
  Future<void> cacheProfile(ProfileDto profile) async {
    await _box.put(_profileKey, jsonEncode(profile.toJson()));
  }

  @override
  Future<List<LessonDto>?> getCachedLessons() async {
    final String? jsonStr = _box.get(_lessonsKey);
    if (jsonStr != null) {
      final List<dynamic> list = jsonDecode(jsonStr);
      return list.map((e) => LessonDto.fromJson(e)).toList();
    }
    return null;
  }

  @override
  Future<void> cacheLessons(List<LessonDto> lessons) async {
    final list = lessons.map((e) => e.toJson()).toList();
    await _box.put(_lessonsKey, jsonEncode(list));
  }

  @override
  Future<List<EventDto>?> getCachedEvents() async {
    final String? jsonStr = _box.get(_eventsKey);
    if (jsonStr != null) {
      final List<dynamic> list = jsonDecode(jsonStr);
      return list.map((e) => EventDto.fromJson(e)).toList();
    }
    return null;
  }

  @override
  Future<void> cacheEvents(List<EventDto> events) async {
    final list = events.map((e) => e.toJson()).toList();
    await _box.put(_eventsKey, jsonEncode(list));
  }

  @override
  Future<List<QuizDto>?> getCachedQuizzes() async {
    final String? jsonStr = _box.get(_quizzesKey);
    if (jsonStr != null) {
      final List<dynamic> list = jsonDecode(jsonStr);
      return list.map((e) => QuizDto.fromJson(e)).toList();
    }
    return null;
  }

  @override
  Future<void> cacheQuizzes(List<QuizDto> quizzes) async {
    final list = quizzes.map((e) => e.toJson()).toList();
    await _box.put(_quizzesKey, jsonEncode(list));
  }

  @override
  Future<ChurchDto?> getCachedChurch() async {
    final String? jsonStr = _box.get(_churchKey);
    if (jsonStr != null) return ChurchDto.fromJson(jsonDecode(jsonStr));
    return null;
  }

  @override
  Future<void> cacheChurch(ChurchDto church) async {
    await _box.put(_churchKey, jsonEncode(church.toJson()));
  }
}
