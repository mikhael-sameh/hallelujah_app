import '../../../../core/utils/either.dart';
import '../entities/teacher_lesson_entity.dart';
import '../entities/teacher_learner_entity.dart';
import '../entities/teacher_event_entity.dart';
import '../entities/teacher_quiz_entity.dart';

abstract class TeacherRepository {
  // Lessons
  Future<Result<List<TeacherLessonEntity>>> getTeacherLessons();
  Future<Result<TeacherLessonEntity>> createLesson(String title, String? description, String? content);
  Future<Result<TeacherLessonEntity>> updateLesson(int id, String title, String? description, String? content);
  Future<Result<void>> deleteLesson(int id);
  
  // Learners
  Future<Result<List<TeacherLearnerEntity>>> getLearners();
  Future<Result<void>> awardPointsToLearner(int learnerId, int points);

  // Events
  Future<Result<List<TeacherEventEntity>>> getTeacherEvents();
  Future<Result<TeacherEventEntity>> createEvent(String title, String? description, String eventDate);
  Future<Result<TeacherEventEntity>> updateEvent(int id, String title, String? description, String eventDate);
  Future<Result<void>> deleteEvent(int id);

  // Quizzes
  Future<Result<List<TeacherQuizEntity>>> getTeacherQuizzes();
  Future<Result<TeacherQuizEntity>> createQuiz(String title, String? description);
  Future<Result<TeacherQuizEntity>> updateQuiz(int id, String title, String? description);
  Future<Result<void>> deleteQuiz(int id);
}
