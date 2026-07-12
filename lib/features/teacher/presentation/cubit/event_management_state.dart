import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/teacher_event_entity.dart';

part 'event_management_state.freezed.dart';

@freezed
class EventManagementState with _$EventManagementState {
  const factory EventManagementState.initial() = _Initial;
  const factory EventManagementState.loading() = _Loading;
  const factory EventManagementState.loaded(List<TeacherEventEntity> events) = _Loaded;
  const factory EventManagementState.error(Failure failure) = _Error;
}
