import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/event_entity.dart';

part 'events_state.freezed.dart';

@freezed
sealed class EventsState with _$EventsState {
  const factory EventsState.initial() = _Initial;
  const factory EventsState.loading() = _Loading;
  const factory EventsState.loaded(List<EventEntity> events) = _Loaded;
  const factory EventsState.error(Failure failure) = _Error;
}
