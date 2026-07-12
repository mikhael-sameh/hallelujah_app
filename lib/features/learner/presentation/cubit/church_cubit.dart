import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_my_church_usecase.dart';
import '../../domain/usecases/join_church_usecase.dart';
import 'church_state.dart';

class ChurchCubit extends Cubit<ChurchState> {
  final GetMyChurchUseCase _getMyChurch;
  final JoinChurchUseCase _joinChurch;

  ChurchCubit({
    required GetMyChurchUseCase getMyChurch,
    required JoinChurchUseCase joinChurch,
  })  : _getMyChurch = getMyChurch,
        _joinChurch = joinChurch,
        super(const ChurchState.initial());

  Future<void> fetchMyChurch({bool forceRefresh = false}) async {
    emit(const ChurchState.loading());
    final result = await _getMyChurch(forceRefresh: forceRefresh);
    result.fold(
      (failure) => emit(ChurchState.error(failure)),
      (church) => emit(ChurchState.loaded(church)),
    );
  }

  Future<void> joinChurch(String inviteCode) async {
    emit(const ChurchState.loading());
    final result = await _joinChurch(inviteCode);
    result.fold(
      (failure) => emit(ChurchState.error(failure)),
      (church) => emit(ChurchState.joinedSuccess(church)),
    );
  }
}
