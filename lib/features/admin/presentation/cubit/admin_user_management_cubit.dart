import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_admin_users_usecase.dart';
import '../../domain/usecases/assign_role_usecase.dart';
import '../../domain/usecases/ban_user_usecase.dart';
import 'admin_user_management_state.dart';

class AdminUserManagementCubit extends Cubit<AdminUserManagementState> {
  final GetAdminUsersUseCase _getUsers;
  final AssignRoleUseCase _assignRole;
  final BanUserUseCase _banUser;

  AdminUserManagementCubit({
    required GetAdminUsersUseCase getUsers,
    required AssignRoleUseCase assignRole,
    required BanUserUseCase banUser,
  })  : _getUsers = getUsers,
        _assignRole = assignRole,
        _banUser = banUser,
        super(const AdminUserManagementState.initial());

  Future<void> fetchUsers() async {
    emit(const AdminUserManagementState.loading());
    final result = await _getUsers();
    result.fold(
      (failure) => emit(AdminUserManagementState.error(failure)),
      (users) => emit(AdminUserManagementState.loaded(users)),
    );
  }

  Future<void> assignRole(int userId, String role) async {
    emit(const AdminUserManagementState.loading());
    final result = await _assignRole(userId, role);
    result.fold(
      (failure) => emit(AdminUserManagementState.error(failure)),
      (_) => fetchUsers(),
    );
  }

  Future<void> banUser(int userId, String reason, String duration) async {
    emit(const AdminUserManagementState.loading());
    final result = await _banUser(userId, reason, duration);
    result.fold(
      (failure) => emit(AdminUserManagementState.error(failure)),
      (_) => fetchUsers(),
    );
  }
}
