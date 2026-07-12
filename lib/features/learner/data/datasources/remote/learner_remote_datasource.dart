import 'package:dio/dio.dart';
import '../../models/lesson_dto.dart';
import '../../models/profile_dto.dart';
import '../../models/event_dto.dart';
import '../../models/quiz_dto.dart';
import '../../models/church_dto.dart';

abstract class LearnerRemoteDataSource {
  Future<ProfileDto> getProfile();
  Future<List<LessonDto>> getLessons();
  Future<List<EventDto>> getEvents();
  Future<List<QuizDto>> getQuizzes();
  Future<void> submitQuizResponse(int quizId, Map<String, dynamic> answers);
  Future<ChurchDto> getMyChurch();
  Future<ChurchDto> joinChurch(String inviteCode);
  Future<void> claimPoints();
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
    await _dio.post('/quizzes/$quizId/responses', data: {'answers': answers});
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
}
