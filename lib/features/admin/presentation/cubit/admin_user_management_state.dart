import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/admin_user_entity.dart';

part 'admin_user_management_state.freezed.dart';

@freezed
class AdminUserManagementState with _$AdminUserManagementState {
  const factory AdminUserManagementState.initial() = _Initial;
  const factory AdminUserManagementState.loading() = _Loading;
  const factory AdminUserManagementState.loaded(List<AdminUserEntity> users) = _Loaded;
  const factory AdminUserManagementState.error(Failure failure) = _Error;
}
