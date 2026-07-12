import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/admin_ban_entity.dart';

part 'admin_ban_management_state.freezed.dart';

@freezed
class AdminBanManagementState with _$AdminBanManagementState {
  const factory AdminBanManagementState.initial() = _Initial;
  const factory AdminBanManagementState.loading() = _Loading;
  const factory AdminBanManagementState.loaded(List<AdminBanEntity> bans) = _Loaded;
  const factory AdminBanManagementState.error(Failure failure) = _Error;
}
