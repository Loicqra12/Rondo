import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rondo_mobile/features/events/event_service.dart';

// Service Provider
final eventServiceProvider = Provider((ref) => EventService());

// Events State (List of events)
final eventsProvider = FutureProvider<List<dynamic>>((ref) async {
  final eventService = ref.watch(eventServiceProvider);
  return await eventService.getEvents();
});
