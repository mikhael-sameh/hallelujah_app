import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_lessons_usecase.dart';
import 'lessons_state.dart';

class LessonsCubit extends Cubit<LessonsState> {
  final GetLessonsUseCase _getLessons;

  LessonsCubit({
    required GetLessonsUseCase getLessons,
  })  : _getLessons = getLessons,
        super(const LessonsState.initial());

  Future<void> fetchLessons({bool forceRefresh = false}) async {
    emit(const LessonsState.loading());
    final result = await _getLessons(forceRefresh: forceRefresh);
    result.fold(
      (failure) => emit(LessonsState.error(failure)),
      (lessons) => emit(LessonsState.loaded(lessons)),
    );
  }
}
