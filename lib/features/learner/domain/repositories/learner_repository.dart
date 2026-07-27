import '../../../../core/utils/either.dart';
import '../entities/asset_entity.dart';
import '../entities/lesson_entity.dart';
import '../entities/profile_entity.dart';
import '../entities/event_entity.dart';
import '../entities/quiz_entity.dart';
import '../entities/quiz_question_entity.dart';
import '../entities/church_entity.dart';

abstract class LearnerRepository {
  Future<Result<ProfileEntity>> getProfile({bool forceRefresh = false});
  Future<Result<List<LessonEntity>>> getLessons({bool forceRefresh = false});
  Future<Result<List<EventEntity>>> getEvents({bool forceRefresh = false});
  Future<Result<List<QuizEntity>>> getQuizzes({bool forceRefresh = false});
  Future<Result<void>> submitQuizResponse(int quizId, Map<String, dynamic> answers);
  Future<Result<ChurchEntity>> getMyChurch({bool forceRefresh = false});
  Future<Result<ChurchEntity>> joinChurch(String inviteCode);
  Future<Result<void>> claimPoints();

  // ─── Lesson Content ────────────────────────────────────────
  Future<Result<List<AssetEntity>>> getLessonAssets(int lessonId);
  Future<Result<AssetUrlEntity>> getAssetUrl(int assetId);

  // ─── Active Quiz ───────────────────────────────────────────
  Future<Result<List<QuizQuestionEntity>>> getQuizQuestions(String quizUrl);
}
