import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/error/failures.dart';

part 'points_state.freezed.dart';

@freezed
sealed class PointsState with _$PointsState {
  const factory PointsState.initial() = _Initial;
  const factory PointsState.claiming() = _Claiming;
  const factory PointsState.success() = _Success;
  const factory PointsState.error(Failure failure) = _Error;
}
