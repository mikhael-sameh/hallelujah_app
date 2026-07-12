import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/church_entity.dart';

part 'church_state.freezed.dart';

@freezed
sealed class ChurchState with _$ChurchState {
  const factory ChurchState.initial() = _Initial;
  const factory ChurchState.loading() = _Loading;
  const factory ChurchState.loaded(ChurchEntity church) = _Loaded;
  const factory ChurchState.error(Failure failure) = _Error;
  const factory ChurchState.joinedSuccess(ChurchEntity church) = _JoinedSuccess;
}
