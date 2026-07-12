import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_admin_churches_usecase.dart';
import '../../domain/usecases/verify_church_usecase.dart';
import 'admin_church_management_state.dart';

class AdminChurchManagementCubit extends Cubit<AdminChurchManagementState> {
  final GetAdminChurchesUseCase _getChurches;
  final VerifyChurchUseCase _verifyChurch;

  AdminChurchManagementCubit({
    required GetAdminChurchesUseCase getChurches,
    required VerifyChurchUseCase verifyChurch,
  })  : _getChurches = getChurches,
        _verifyChurch = verifyChurch,
        super(const AdminChurchManagementState.initial());

  Future<void> fetchChurches() async {
    emit(const AdminChurchManagementState.loading());
    final result = await _getChurches();
    result.fold(
      (failure) => emit(AdminChurchManagementState.error(failure)),
      (churches) => emit(AdminChurchManagementState.loaded(churches)),
    );
  }

  Future<void> verifyChurch(int churchId) async {
    emit(const AdminChurchManagementState.loading());
    final result = await _verifyChurch(churchId);
    result.fold(
      (failure) => emit(AdminChurchManagementState.error(failure)),
      (_) => fetchChurches(),
    );
  }
}
