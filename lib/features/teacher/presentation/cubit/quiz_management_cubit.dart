import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_teacher_quizzes_usecase.dart';
import '../../domain/usecases/create_teacher_quiz_usecase.dart';
import '../../domain/usecases/update_teacher_quiz_usecase.dart';
import '../../domain/usecases/delete_teacher_quiz_usecase.dart';
import 'quiz_management_state.dart';

class QuizManagementCubit extends Cubit<QuizManagementState> {
  final GetTeacherQuizzesUseCase _getQuizzes;
  final CreateTeacherQuizUseCase _createQuiz;
  final UpdateTeacherQuizUseCase _updateQuiz;
  final DeleteTeacherQuizUseCase _deleteQuiz;

  QuizManagementCubit({
    required GetTeacherQuizzesUseCase getQuizzes,
    required CreateTeacherQuizUseCase createQuiz,
    required UpdateTeacherQuizUseCase updateQuiz,
    required DeleteTeacherQuizUseCase deleteQuiz,
  })  : _getQuizzes = getQuizzes,
        _createQuiz = createQuiz,
        _updateQuiz = updateQuiz,
        _deleteQuiz = deleteQuiz,
        super(const QuizManagementState.initial());

  Future<void> fetchQuizzes() async {
    emit(const QuizManagementState.loading());
    final result = await _getQuizzes();
    result.fold(
      (failure) => emit(QuizManagementState.error(failure)),
      (quizzes) => emit(QuizManagementState.loaded(quizzes)),
    );
  }

  Future<void> createQuiz(String title, String? description) async {
    emit(const QuizManagementState.loading());
    final result = await _createQuiz(title, description);
    result.fold(
      (failure) => emit(QuizManagementState.error(failure)),
      (_) => fetchQuizzes(),
    );
  }

  Future<void> updateQuiz(int id, String title, String? description) async {
    emit(const QuizManagementState.loading());
    final result = await _updateQuiz(id, title, description);
    result.fold(
      (failure) => emit(QuizManagementState.error(failure)),
      (_) => fetchQuizzes(),
    );
  }

  Future<void> deleteQuiz(int id) async {
    emit(const QuizManagementState.loading());
    final result = await _deleteQuiz(id);
    result.fold(
      (failure) => emit(QuizManagementState.error(failure)),
      (_) => fetchQuizzes(),
    );
  }
}
