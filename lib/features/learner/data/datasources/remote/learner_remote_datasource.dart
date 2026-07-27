import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../core/constants/api_constants.dart';
import '../../models/lesson_dto.dart';
import '../../models/profile_dto.dart';
import '../../models/event_dto.dart';
import '../../models/quiz_dto.dart';
import '../../models/church_dto.dart';
import '../../models/asset_dto.dart';
import '../../../domain/entities/quiz_question_entity.dart';

abstract class LearnerRemoteDataSource {
  Future<ProfileDto> getProfile();
  Future<List<LessonDto>> getLessons();
  Future<List<EventDto>> getEvents();
  Future<List<QuizDto>> getQuizzes();
  Future<void> submitQuizResponse(int quizId, Map<String, dynamic> answers);
  Future<ChurchDto> getMyChurch();
  Future<ChurchDto> joinChurch(String inviteCode);
  Future<void> claimPoints();

  // ─── Lesson Content ────────────────────────────────────────
  Future<List<AssetDto>> getLessonAssets(int lessonId);
  Future<AssetUrlDto> getAssetUrl(int assetId);

  // ─── Active Quiz ───────────────────────────────────────────
  Future<List<QuizQuestionEntity>> getQuizJson(String quizUrl);
}

class LearnerRemoteDataSourceImpl implements LearnerRemoteDataSource {
  final Dio _dio;

  LearnerRemoteDataSourceImpl(this._dio);

  @override
  Future<ProfileDto> getProfile() async {
    final response = await _dio.get('/profile');
    return ProfileDto.fromJson(response.data['data']);
  }

  @override
  Future<List<LessonDto>> getLessons() async {
    final response = await _dio.get('/lessons');
    final List<dynamic> data = response.data['data'];
    return data.map((json) => LessonDto.fromJson(json)).toList();
  }

  @override
  Future<List<EventDto>> getEvents() async {
    final response = await _dio.get('/events');
    final List<dynamic> data = response.data['data'];
    return data.map((json) => EventDto.fromJson(json)).toList();
  }

  @override
  Future<List<QuizDto>> getQuizzes() async {
    final response = await _dio.get('/quizzes');
    final List<dynamic> data = response.data['data'];
    return data.map((json) => QuizDto.fromJson(json)).toList();
  }

  @override
  Future<void> submitQuizResponse(int quizId, Map<String, dynamic> answers) async {
    await _dio.post('/quizzes/$quizId/responses', data: {'responses': answers});
  }

  @override
  Future<ChurchDto> getMyChurch() async {
    final response = await _dio.get('/my-church');
    final data = response.data['data'];
    if (data == null || (data is Map && data.isEmpty)) {
      throw Exception('No church found');
    }
    return ChurchDto.fromJson(data);
  }

  @override
  Future<ChurchDto> joinChurch(String inviteCode) async {
    final response = await _dio.post('/church/join', data: {'invite_code': inviteCode});
    return ChurchDto.fromJson(response.data['data']);
  }

  @override
  Future<void> claimPoints() async {
    await _dio.post('/points/claim');
  }

  // ─── Lesson Content ────────────────────────────────────────

  @override
  Future<List<AssetDto>> getLessonAssets(int lessonId) async {
    final response = await _dio.get('/lessons/$lessonId/assets');
    final List<dynamic> data = response.data['data'];
    return data.map((json) => AssetDto.fromJson(json)).toList();
  }

  @override
  Future<AssetUrlDto> getAssetUrl(int assetId) async {
    final response = await _dio.get('/assets/$assetId/url');
    return AssetUrlDto.fromJson(response.data['data']);
  }

  // ─── Active Quiz ───────────────────────────────────────────

  String _resolveUrl(String url) {
    if (url.isEmpty) return url;

    // 1. Map 127.0.0.1 or localhost to 10.0.2.2 if backend points to the emulator IP
    String resolved = url;
    final baseUri = Uri.tryParse(ApiConstants.baseUrl);
    if (baseUri != null && baseUri.host == '10.0.2.2') {
      resolved = resolved
          .replaceAll('127.0.0.1', '10.0.2.2')
          .replaceAll('localhost', '10.0.2.2');
    }

    // 2. Resolve relative path to base authority
    if (!resolved.startsWith('http://') && !resolved.startsWith('https://')) {
      if (baseUri != null) {
        final authority = '${baseUri.scheme}://${baseUri.host}${baseUri.hasPort ? ':${baseUri.port}' : ''}';
        if (resolved.startsWith('/')) {
          resolved = '$authority$resolved';
        } else {
          resolved = '$authority/$resolved';
        }
      }
    }
    return resolved;
  }

  List<dynamic> _extractQuestionsList(dynamic data) {
    if (data is List) {
      return data;
    }
    if (data is Map) {
      final map = Map<String, dynamic>.from(data);
      if (map['questions'] is List) {
        return map['questions'] as List;
      }
      if (map['data'] is Map && map['data']['questions'] is List) {
        return map['data']['questions'] as List;
      }
      if (map['data'] is List) {
        return map['data'] as List;
      }
    }
    return [];
  }

  @override
  Future<List<QuizQuestionEntity>> getQuizJson(String quizUrl) async {
    final resolvedUrl = _resolveUrl(quizUrl);

    // Dynamically fetch the JSON file using the URL provided by the backend
    final response = await _dio.get(resolvedUrl);
    final data = response.data;

    dynamic decodedData;
    if (data is String) {
      decodedData = jsonDecode(data);
    } else {
      decodedData = data;
    }

    final List<dynamic> questionsList = _extractQuestionsList(decodedData);
    return questionsList
        .map((q) => QuizQuestionEntity.fromJson(Map<String, dynamic>.from(q)))
        .toList();
  }
}
