import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../core/network/auth_interceptor.dart';
import '../../core/network/dio_client.dart';
import '../../core/network/error_interceptor.dart';
import '../../core/network/refresh_interceptor.dart';
import '../../core/storage/hive_cache.dart';
import '../../core/storage/prefs_storage.dart';
import '../../core/storage/secure_token_storage.dart';

import '../../features/auth/data/datasources/remote/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/get_session_usecase.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/domain/usecases/signup_usecase.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';

import '../../features/learner/data/datasources/remote/learner_remote_datasource.dart';
import '../../features/learner/data/datasources/local/learner_local_datasource.dart';
import '../../features/learner/data/repositories/learner_repository_impl.dart';
import '../../features/learner/domain/repositories/learner_repository.dart';
import '../../features/learner/domain/usecases/get_profile_usecase.dart';
import '../../features/learner/domain/usecases/get_lessons_usecase.dart';
import '../../features/learner/domain/usecases/get_events_usecase.dart';
import '../../features/learner/domain/usecases/get_quizzes_usecase.dart';
import '../../features/learner/domain/usecases/submit_quiz_response_usecase.dart';
import '../../features/learner/domain/usecases/get_my_church_usecase.dart';
import '../../features/learner/domain/usecases/join_church_usecase.dart';
import '../../features/learner/domain/usecases/claim_points_usecase.dart';
import '../../features/learner/domain/usecases/get_lesson_assets_usecase.dart';
import '../../features/learner/domain/usecases/get_asset_url_usecase.dart';
import '../../features/learner/domain/usecases/get_quiz_questions_usecase.dart';
import '../../features/learner/presentation/cubit/profile_cubit.dart';
import '../../features/learner/presentation/cubit/lessons_cubit.dart';
import '../../features/learner/presentation/cubit/events_cubit.dart';
import '../../features/learner/presentation/cubit/quizzes_cubit.dart';
import '../../features/learner/presentation/cubit/church_cubit.dart';
import '../../features/learner/presentation/cubit/points_cubit.dart';
import '../../features/learner/presentation/cubit/lesson_content_cubit.dart';
import '../../features/learner/presentation/cubit/active_quiz_cubit.dart';

import '../../features/teacher/data/datasources/remote/teacher_remote_datasource.dart';
import '../../features/teacher/data/repositories/teacher_repository_impl.dart';
import '../../features/teacher/domain/repositories/teacher_repository.dart';
import '../../features/teacher/domain/usecases/get_teacher_lessons_usecase.dart';
import '../../features/teacher/domain/usecases/create_lesson_usecase.dart';
import '../../features/teacher/domain/usecases/update_lesson_usecase.dart';
import '../../features/teacher/domain/usecases/delete_lesson_usecase.dart';
import '../../features/teacher/domain/usecases/get_learners_usecase.dart';
import '../../features/teacher/domain/usecases/award_points_usecase.dart';
import '../../features/teacher/domain/usecases/get_teacher_events_usecase.dart';
import '../../features/teacher/domain/usecases/create_teacher_event_usecase.dart';
import '../../features/teacher/domain/usecases/update_teacher_event_usecase.dart';
import '../../features/teacher/domain/usecases/delete_teacher_event_usecase.dart';
import '../../features/teacher/domain/usecases/get_teacher_quizzes_usecase.dart';
import '../../features/teacher/domain/usecases/create_teacher_quiz_usecase.dart';
import '../../features/teacher/domain/usecases/update_teacher_quiz_usecase.dart';
import '../../features/teacher/domain/usecases/delete_teacher_quiz_usecase.dart';
import '../../features/teacher/presentation/cubit/lesson_management_cubit.dart';
import '../../features/teacher/presentation/cubit/learner_management_cubit.dart';
import '../../features/teacher/presentation/cubit/event_management_cubit.dart';
import '../../features/teacher/presentation/cubit/quiz_management_cubit.dart';

import '../../features/admin/data/datasources/remote/admin_remote_datasource.dart';
import '../../features/admin/data/repositories/admin_repository_impl.dart';
import '../../features/admin/domain/repositories/admin_repository.dart';
import '../../features/admin/domain/usecases/get_admin_churches_usecase.dart';
import '../../features/admin/domain/usecases/verify_church_usecase.dart';
import '../../features/admin/domain/usecases/get_admin_users_usecase.dart';
import '../../features/admin/domain/usecases/assign_role_usecase.dart';
import '../../features/admin/domain/usecases/ban_user_usecase.dart';
import '../../features/admin/domain/usecases/get_admin_bans_usecase.dart';
import '../../features/admin/domain/usecases/unban_user_usecase.dart';
import '../../features/admin/presentation/cubit/admin_church_management_cubit.dart';
import '../../features/admin/presentation/cubit/admin_user_management_cubit.dart';
import '../../features/admin/presentation/cubit/admin_ban_management_cubit.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Storage
  sl.registerLazySingleton<SecureTokenStorage>(() => SecureTokenStorageImpl());

  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<PrefsStorage>(() => PrefsStorageImpl(prefs));

  sl.registerLazySingleton<HiveCache>(() => HiveCache());

  // Hive Box for Learner
  final learnerBox = Hive.box('learner_box');
  sl.registerLazySingleton<Box>(() => learnerBox, instanceName: 'learner_box');

  // Network Interceptors
  sl.registerLazySingleton(() => AuthInterceptor(sl()));
  sl.registerLazySingleton(() => ErrorInterceptor());

  // Dio instance registration
  sl.registerLazySingleton<Dio>(() {
    return createDio(
      sl<AuthInterceptor>(),
      RefreshInterceptor(() => sl<Dio>(), sl<SecureTokenStorage>()),
      sl<ErrorInterceptor>(),
    );
  });

  // Auth Feature
  sl.registerLazySingleton<AuthRemoteDataSource>(
          () => AuthRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(
    remoteDataSource: sl(),
    secureStorage: sl(),
    prefsStorage: sl(),
    hiveCache: sl(),
  ));
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => SignupUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => GetSessionUseCase(sl()));
  sl.registerLazySingleton(() => AuthCubit(
    getSession: sl(),
    login: sl(),
    signup: sl(),
    logout: sl(),
  ));

  // Learner Feature
  sl.registerLazySingleton<LearnerRemoteDataSource>(
          () => LearnerRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<LearnerLocalDataSource>(
          () => LearnerLocalDataSourceImpl(sl(instanceName: 'learner_box')));
  sl.registerLazySingleton<LearnerRepository>(() => LearnerRepositoryImpl(
    remoteDataSource: sl(),
    localDataSource: sl(),
  ));
  sl.registerLazySingleton(() => GetProfileUseCase(sl()));
  sl.registerLazySingleton(() => GetLessonsUseCase(sl()));
  sl.registerLazySingleton(() => GetEventsUseCase(sl()));
  sl.registerLazySingleton(() => GetQuizzesUseCase(sl()));
  sl.registerLazySingleton(() => SubmitQuizResponseUseCase(sl()));
  sl.registerLazySingleton(() => GetMyChurchUseCase(sl()));
  sl.registerLazySingleton(() => JoinChurchUseCase(sl()));
  sl.registerLazySingleton(() => ClaimPointsUseCase(sl()));
  sl.registerLazySingleton(() => GetLessonAssetsUseCase(sl()));
  sl.registerLazySingleton(() => GetAssetUrlUseCase(sl()));
  sl.registerLazySingleton(() => GetQuizQuestionsUseCase(sl()));

  sl.registerFactory(() => ProfileCubit(getProfile: sl()));
  sl.registerFactory(() => LessonsCubit(getLessons: sl()));
  sl.registerFactory(() => EventsCubit(getEvents: sl()));
  sl.registerFactory(() => QuizzesCubit(getQuizzes: sl(), submitQuizResponse: sl()));
  sl.registerFactory(() => ChurchCubit(getMyChurch: sl(), joinChurch: sl()));
  sl.registerFactory(() => PointsCubit(claimPoints: sl()));
  sl.registerFactory(() => LessonContentCubit(
    getLessonAssets: sl(),
    getAssetUrl: sl(),
  ));
  sl.registerFactory(() => ActiveQuizCubit(
    getQuizQuestions: sl(),
    submitQuizResponse: sl(),
  ));

  // Teacher Feature
  sl.registerLazySingleton<TeacherRemoteDataSource>(
    () => TeacherRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<TeacherRepository>(
    () => TeacherRepositoryImpl(remoteDataSource: sl()),
  );
  // Use cases
  sl.registerLazySingleton(() => GetTeacherLessonsUseCase(sl()));
  sl.registerLazySingleton(() => CreateLessonUseCase(sl()));
  sl.registerLazySingleton(() => UpdateLessonUseCase(sl()));
  sl.registerLazySingleton(() => DeleteLessonUseCase(sl()));
  sl.registerLazySingleton(() => GetLearnersUseCase(sl()));
  sl.registerLazySingleton(() => AwardPointsUseCase(sl()));
  sl.registerLazySingleton(() => GetTeacherEventsUseCase(sl()));
  sl.registerLazySingleton(() => CreateTeacherEventUseCase(sl()));
  sl.registerLazySingleton(() => UpdateTeacherEventUseCase(sl()));
  sl.registerLazySingleton(() => DeleteTeacherEventUseCase(sl()));
  sl.registerLazySingleton(() => GetTeacherQuizzesUseCase(sl()));
  sl.registerLazySingleton(() => CreateTeacherQuizUseCase(sl()));
  sl.registerLazySingleton(() => UpdateTeacherQuizUseCase(sl()));
  sl.registerLazySingleton(() => DeleteTeacherQuizUseCase(sl()));

  sl.registerFactory(() => LessonManagementCubit(
        getLessons: sl(),
        createLesson: sl(),
        updateLesson: sl(),
        deleteLesson: sl(),
      ));
  sl.registerFactory(() => LearnerManagementCubit(
        getLearners: sl(),
        awardPoints: sl(),
      ));
  sl.registerFactory(() => EventManagementCubit(
        getEvents: sl(),
        createEvent: sl(),
        updateEvent: sl(),
        deleteEvent: sl(),
      ));
  sl.registerFactory(() => QuizManagementCubit(
        getQuizzes: sl(),
        createQuiz: sl(),
        updateQuiz: sl(),
        deleteQuiz: sl(),
      ));
  // 6. Admin Feature
  // Data sources
  sl.registerLazySingleton<AdminRemoteDataSource>(
    () => AdminRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<AdminRepository>(
    () => AdminRepositoryImpl(remoteDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetAdminChurchesUseCase(sl()));
  sl.registerLazySingleton(() => VerifyChurchUseCase(sl()));
  sl.registerLazySingleton(() => GetAdminUsersUseCase(sl()));
  sl.registerLazySingleton(() => AssignRoleUseCase(sl()));
  sl.registerLazySingleton(() => BanUserUseCase(sl()));
  sl.registerLazySingleton(() => GetAdminBansUseCase(sl()));
  sl.registerLazySingleton(() => UnbanUserUseCase(sl()));

  // Cubits
  sl.registerFactory(() => AdminChurchManagementCubit(
        getChurches: sl(),
        verifyChurch: sl(),
      ));
  sl.registerFactory(() => AdminUserManagementCubit(
        getUsers: sl(),
        assignRole: sl(),
        banUser: sl(),
      ));
  sl.registerFactory(() => AdminBanManagementCubit(
        getBans: sl(),
        unbanUser: sl(),
      ));
}
