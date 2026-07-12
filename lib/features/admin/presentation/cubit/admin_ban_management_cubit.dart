import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_admin_bans_usecase.dart';
import '../../domain/usecases/unban_user_usecase.dart';
import 'admin_ban_management_state.dart';

class AdminBanManagementCubit extends Cubit<AdminBanManagementState> {
  final GetAdminBansUseCase _getBans;
  final UnbanUserUseCase _unbanUser;

  AdminBanManagementCubit({
    required GetAdminBansUseCase getBans,
    required UnbanUserUseCase unbanUser,
  })  : _getBans = getBans,
        _unbanUser = unbanUser,
        super(const AdminBanManagementState.initial());

  Future<void> fetchBans() async {
    emit(const AdminBanManagementState.loading());
    final result = await _getBans();
    result.fold(
      (failure) => emit(AdminBanManagementState.error(failure)),
      (bans) => emit(AdminBanManagementState.loaded(bans)),
    );
  }

  Future<void> unbanUser(int banId) async {
    emit(const AdminBanManagementState.loading());
    final result = await _unbanUser(banId);
    result.fold(
      (failure) => emit(AdminBanManagementState.error(failure)),
      (_) => fetchBans(),
    );
  }
}
