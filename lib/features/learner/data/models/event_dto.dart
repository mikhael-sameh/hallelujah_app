import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_dto.freezed.dart';
part 'event_dto.g.dart';

@freezed
abstract class EventDto with _$EventDto {
  const factory EventDto({
    required int id,
    required String title,
    @JsonKey(name: 'date_time') required DateTime dateTime,
    @JsonKey(name: 'church_id') required int churchId,
    @JsonKey(name: 'created_by') required int createdBy,
    @JsonKey(name: 'has_points') required bool hasPoints,
    required int points,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'repeated_event_id') int? repeatedEventId,
  }) = _EventDto;

  factory EventDto.fromJson(Map<String, dynamic> json) => _$EventDtoFromJson(json);
}
