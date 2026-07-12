import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_quizzes_usecase.dart';
import '../../domain/usecases/submit_quiz_response_usecase.dart';
import 'quizzes_state.dart';

class QuizzesCubit extends Cubit<QuizzesState> {
  final GetQuizzesUseCase _getQuizzes;
  final SubmitQuizResponseUseCase _submitQuizResponse;

  QuizzesCubit({
    required GetQuizzesUseCase getQuizzes,
    required SubmitQuizResponseUseCase submitQuizResponse,
  })  : _getQuizzes = getQuizzes,
        _submitQuizResponse = submitQuizResponse,
        super(const QuizzesState.initial());

  Future<void> fetchQuizzes({bool forceRefresh = false}) async {
    emit(const QuizzesState.loading());
    final result = await _getQuizzes(forceRefresh: forceRefresh);
    result.fold(
      (failure) => emit(QuizzesState.error(failure)),
      (quizzes) => emit(QuizzesState.loaded(quizzes)),
    );
  }

  Future<void> submitQuiz(int quizId, Map<String, dynamic> answers) async {
    // Optimistic update or reload could happen here
    final result = await _submitQuizResponse(quizId, answers);
    result.fold(
      (failure) => emit(QuizzesState.error(failure)),
      (_) => fetchQuizzes(forceRefresh: true),
    );
  }
}
