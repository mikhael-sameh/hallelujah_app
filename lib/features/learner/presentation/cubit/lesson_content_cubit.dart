import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/lesson_entity.dart';
import '../../domain/usecases/get_lesson_assets_usecase.dart';
import '../../domain/usecases/get_asset_url_usecase.dart';
import 'lesson_content_state.dart';

class LessonContentCubit extends Cubit<LessonContentState> {
  final GetLessonAssetsUseCase _getLessonAssets;
  final GetAssetUrlUseCase _getAssetUrl;

  LessonContentCubit({
    required GetLessonAssetsUseCase getLessonAssets,
    required GetAssetUrlUseCase getAssetUrl,
  })  : _getLessonAssets = getLessonAssets,
        _getAssetUrl = getAssetUrl,
        super(const LessonContentState.initial());

  /// Load lesson assets for the given lesson.
  Future<void> loadContent(LessonEntity lesson) async {
    emit(const LessonContentState.loading());

    final assetsResult = await _getLessonAssets(lesson.id);
    if (isClosed) return;

    assetsResult.fold(
      (failure) => emit(LessonContentState.error(failure)),
      (assets) => emit(LessonContentState.loaded(
        lesson: lesson,
        assets: assets,
      )),
    );
  }

  /// Fetch a signed download URL for an asset, then return it.
  Future<String?> getDownloadUrl(int assetId) async {
    final result = await _getAssetUrl(assetId);
    if (isClosed) return null;

    return result.fold(
      (failure) => null,
      (assetUrl) => assetUrl.url,
    );
  }
}
