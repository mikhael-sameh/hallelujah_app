import 'package:dio/dio.dart';
import '../../models/teacher_lesson_dto.dart';
import '../../models/teacher_learner_dto.dart';
import '../../models/teacher_event_dto.dart';
import '../../models/teacher_quiz_dto.dart';

abstract class TeacherRemoteDataSource {
  Future<List<TeacherLessonDto>> getTeacherLessons();
  Future<TeacherLessonDto> createLesson(String title, String? description, String? content);
  Future<TeacherLessonDto> updateLesson(int id, String title, String? description, String? content);
  Future<void> deleteLesson(int id);
  
  Future<List<TeacherLearnerDto>> getLearners();
  Future<void> awardPointsToLearner(int learnerId, int points);

  Future<List<TeacherEventDto>> getTeacherEvents();
  Future<TeacherEventDto> createEvent(String title, String? description, String eventDate);
  Future<TeacherEventDto> updateEvent(int id, String title, String? description, String eventDate);
  Future<void> deleteEvent(int id);

  Future<List<TeacherQuizDto>> getTeacherQuizzes();
  Future<TeacherQuizDto> createQuiz(String title, String? description);
  Future<TeacherQuizDto> updateQuiz(int id, String title, String? description);
  Future<void> deleteQuiz(int id);
}

class TeacherRemoteDataSourceImpl implements TeacherRemoteDataSource {
  final Dio _dio;

  TeacherRemoteDataSourceImpl(this._dio);

  // --- Lessons ---
  @override
  Future<List<TeacherLessonDto>> getTeacherLessons() async {
    final response = await _dio.get('/teacher/lessons');
    final List<dynamic> data = response.data['data'];
    return data.map((json) => TeacherLessonDto.fromJson(json)).toList();
  }

  @override
  Future<TeacherLessonDto> createLesson(String title, String? description, String? content) async {
    final response = await _dio.post('/teacher/lessons', data: {
      'title': title,
      // ignore: use_null_aware_elements
      if (description != null) 'description': description,
      // ignore: use_null_aware_elements
      if (content != null) 'content': content,
    });
    return TeacherLessonDto.fromJson(response.data['data']);
  }

  @override
  Future<TeacherLessonDto> updateLesson(int id, String title, String? description, String? content) async {
    final response = await _dio.patch('/teacher/lessons/$id', data: {
      'title': title,
      // ignore: use_null_aware_elements
      if (description != null) 'description': description,
      // ignore: use_null_aware_elements
      if (content != null) 'content': content,
    });
    return TeacherLessonDto.fromJson(response.data['data']);
  }

  @override
  Future<void> deleteLesson(int id) async {
    await _dio.delete('/teacher/lessons/$id');
  }

  // --- Learners ---
  @override
  Future<List<TeacherLearnerDto>> getLearners() async {
    final response = await _dio.get('/teacher/learners');
    final List<dynamic> data = response.data['data'];
    return data.map((json) => TeacherLearnerDto.fromJson(json)).toList();
  }

  @override
  Future<void> awardPointsToLearner(int learnerId, int points) async {
    await _dio.post('/teacher/learners/$learnerId/points', data: {'points': points});
  }

  // --- Events ---
  @override
  Future<List<TeacherEventDto>> getTeacherEvents() async {
    final response = await _dio.get('/teacher/events');
    final List<dynamic> data = response.data['data'];
    return data.map((json) => TeacherEventDto.fromJson(json)).toList();
  }

  @override
  Future<TeacherEventDto> createEvent(String title, String? description, String eventDate) async {
    final response = await _dio.post('/teacher/events', data: {
      'title': title,
      'event_date': eventDate,
      // ignore: use_null_aware_elements
      if (description != null) 'description': description,
    });
    return TeacherEventDto.fromJson(response.data['data']);
  }

  @override
  Future<TeacherEventDto> updateEvent(int id, String title, String? description, String eventDate) async {
    final response = await _dio.patch('/teacher/events/$id', data: {
      'title': title,
      'event_date': eventDate,
      // ignore: use_null_aware_elements
      if (description != null) 'description': description,
    });
    return TeacherEventDto.fromJson(response.data['data']);
  }

  @override
  Future<void> deleteEvent(int id) async {
    await _dio.delete('/teacher/events/$id');
  }

  // --- Quizzes ---
  @override
  Future<List<TeacherQuizDto>> getTeacherQuizzes() async {
    final response = await _dio.get('/teacher/quizzes');
    final List<dynamic> data = response.data['data'];
    return data.map((json) => TeacherQuizDto.fromJson(json)).toList();
  }

  @override
  Future<TeacherQuizDto> createQuiz(String title, String? description) async {
    final response = await _dio.post('/teacher/quizzes', data: {
      'title': title,
      // ignore: use_null_aware_elements
      if (description != null) 'description': description,
    });
    return TeacherQuizDto.fromJson(response.data['data']);
  }

  @override
  Future<TeacherQuizDto> updateQuiz(int id, String title, String? description) async {
    final response = await _dio.patch('/teacher/quizzes/$id', data: {
      'title': title,
      // ignore: use_null_aware_elements
      if (description != null) 'description': description,
    });
    return TeacherQuizDto.fromJson(response.data['data']);
  }

  @override
  Future<void> deleteQuiz(int id) async {
    await _dio.delete('/teacher/quizzes/$id');
  }
}
