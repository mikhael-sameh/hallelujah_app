import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_teacher_events_usecase.dart';
import '../../domain/usecases/create_teacher_event_usecase.dart';
import '../../domain/usecases/update_teacher_event_usecase.dart';
import '../../domain/usecases/delete_teacher_event_usecase.dart';
import 'event_management_state.dart';

class EventManagementCubit extends Cubit<EventManagementState> {
  final GetTeacherEventsUseCase _getEvents;
  final CreateTeacherEventUseCase _createEvent;
  final UpdateTeacherEventUseCase _updateEvent;
  final DeleteTeacherEventUseCase _deleteEvent;

  EventManagementCubit({
    required GetTeacherEventsUseCase getEvents,
    required CreateTeacherEventUseCase createEvent,
    required UpdateTeacherEventUseCase updateEvent,
    required DeleteTeacherEventUseCase deleteEvent,
  })  : _getEvents = getEvents,
        _createEvent = createEvent,
        _updateEvent = updateEvent,
        _deleteEvent = deleteEvent,
        super(const EventManagementState.initial());

  Future<void> fetchEvents() async {
    emit(const EventManagementState.loading());
    final result = await _getEvents();
    result.fold(
      (failure) => emit(EventManagementState.error(failure)),
      (events) => emit(EventManagementState.loaded(events)),
    );
  }

  Future<void> createEvent(String title, String? description, String eventDate) async {
    emit(const EventManagementState.loading());
    final result = await _createEvent(title, description, eventDate);
    result.fold(
      (failure) => emit(EventManagementState.error(failure)),
      (_) => fetchEvents(),
    );
  }

  Future<void> updateEvent(int id, String title, String? description, String eventDate) async {
    emit(const EventManagementState.loading());
    final result = await _updateEvent(id, title, description, eventDate);
    result.fold(
      (failure) => emit(EventManagementState.error(failure)),
      (_) => fetchEvents(),
    );
  }

  Future<void> deleteEvent(int id) async {
    emit(const EventManagementState.loading());
    final result = await _deleteEvent(id);
    result.fold(
      (failure) => emit(EventManagementState.error(failure)),
      (_) => fetchEvents(),
    );
  }
}
