import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/asset_entity.dart';
import '../../domain/entities/lesson_entity.dart';

part 'lesson_content_state.freezed.dart';

@freezed
sealed class LessonContentState with _$LessonContentState {
  const factory LessonContentState.initial() = _Initial;
  const factory LessonContentState.loading() = _Loading;
  const factory LessonContentState.loaded({
    required LessonEntity lesson,
    required List<AssetEntity> assets,
    AssetUrlEntity? downloadingAssetUrl,
  }) = _Loaded;
  const factory LessonContentState.error(Failure failure) = _Error;
}
