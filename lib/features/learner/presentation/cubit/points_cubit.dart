import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/claim_points_usecase.dart';
import 'points_state.dart';

class PointsCubit extends Cubit<PointsState> {
  final ClaimPointsUseCase _claimPoints;

  PointsCubit({required ClaimPointsUseCase claimPoints})
      : _claimPoints = claimPoints,
        super(const PointsState.initial());

  Future<void> claimPoints() async {
    emit(const PointsState.claiming());
    final result = await _claimPoints();
    result.fold(
      (failure) => emit(PointsState.error(failure)),
      (_) => emit(const PointsState.success()),
    );
  }
}
