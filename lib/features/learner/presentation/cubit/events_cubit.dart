import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_events_usecase.dart';
import 'events_state.dart';

class EventsCubit extends Cubit<EventsState> {
  final GetEventsUseCase _getEvents;

  EventsCubit({required GetEventsUseCase getEvents})
      : _getEvents = getEvents,
        super(const EventsState.initial());

  Future<void> fetchEvents({bool forceRefresh = false}) async {
    emit(const EventsState.loading());
    final result = await _getEvents(forceRefresh: forceRefresh);
    result.fold(
      (failure) => emit(EventsState.error(failure)),
      (events) => emit(EventsState.loaded(events)),
    );
  }
}
