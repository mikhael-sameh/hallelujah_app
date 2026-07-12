import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_profile_usecase.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final GetProfileUseCase _getProfile;

  ProfileCubit({
    required GetProfileUseCase getProfile,
  })  : _getProfile = getProfile,
        super(const ProfileState.initial());

  Future<void> fetchProfile({bool forceRefresh = false}) async {
    emit(const ProfileState.loading());
    final result = await _getProfile(forceRefresh: forceRefresh);
    result.fold(
      (failure) => emit(ProfileState.error(failure)),
      (profile) => emit(ProfileState.loaded(profile)),
    );
  }
}
