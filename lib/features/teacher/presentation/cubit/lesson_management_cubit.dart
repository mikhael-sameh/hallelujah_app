import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_teacher_lessons_usecase.dart';
import '../../domain/usecases/create_lesson_usecase.dart';
import '../../domain/usecases/update_lesson_usecase.dart';
import '../../domain/usecases/delete_lesson_usecase.dart';
import 'lesson_management_state.dart';

class LessonManagementCubit extends Cubit<LessonManagementState> {
  final GetTeacherLessonsUseCase _getLessons;
  final CreateLessonUseCase _createLesson;
  final UpdateLessonUseCase _updateLesson;
  final DeleteLessonUseCase _deleteLesson;

  LessonManagementCubit({
    required GetTeacherLessonsUseCase getLessons,
    required CreateLessonUseCase createLesson,
    required UpdateLessonUseCase updateLesson,
    required DeleteLessonUseCase deleteLesson,
  })  : _getLessons = getLessons,
        _createLesson = createLesson,
        _updateLesson = updateLesson,
        _deleteLesson = deleteLesson,
        super(const LessonManagementState.initial());

  Future<void> fetchLessons() async {
    emit(const LessonManagementState.loading());
    final result = await _getLessons();
    result.fold(
      (failure) => emit(LessonManagementState.error(failure)),
      (lessons) => emit(LessonManagementState.loaded(lessons)),
    );
  }

  Future<void> createLesson(String title, String? description, String? content) async {
    final result = await _createLesson(title, description, content);
    result.fold(
      (failure) => emit(LessonManagementState.error(failure)),
      (_) => fetchLessons(),
    );
  }

  Future<void> updateLesson(int id, String title, String? description, String? content) async {
    final result = await _updateLesson(id, title, description, content);
    result.fold(
      (failure) => emit(LessonManagementState.error(failure)),
      (_) => fetchLessons(),
    );
  }

  Future<void> deleteLesson(int id) async {
    final result = await _deleteLesson(id);
    result.fold(
      (failure) => emit(LessonManagementState.error(failure)),
      (_) => fetchLessons(),
    );
  }
}
