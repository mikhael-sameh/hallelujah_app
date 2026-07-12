import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/admin_church_entity.dart';

part 'admin_church_management_state.freezed.dart';

@freezed
class AdminChurchManagementState with _$AdminChurchManagementState {
  const factory AdminChurchManagementState.initial() = _Initial;
  const factory AdminChurchManagementState.loading() = _Loading;
  const factory AdminChurchManagementState.loaded(List<AdminChurchEntity> churches) = _Loaded;
  const factory AdminChurchManagementState.error(Failure failure) = _Error;
}
