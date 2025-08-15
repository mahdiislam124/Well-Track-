import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../models/health_event.dart';

class HealthEventNotifier extends StateNotifier<AsyncValue<List<HealthEvent>>> {
  HealthEventNotifier() : super(const AsyncValue.loading()) {
    _loadHealthEvents();
  }

  Future<void> _loadHealthEvents() async {
    try {
      state = const AsyncValue.loading();
      // Mock data for now
      final events = [
        HealthEvent(
          id: '1',
          userId: 'user1',
          title: 'Annual Checkup',
          description: 'Routine health checkup',
          eventDate: DateTime.now().add(const Duration(days: 7)),
          eventType: 'appointment',
          isCompleted: false,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        HealthEvent(
          id: '2',
          userId: 'user1',
          title: 'Blood Test',
          description: 'Fasting blood test',
          eventDate: DateTime.now().add(const Duration(days: 3)),
          eventType: 'test',
          isCompleted: false,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ];
      state = AsyncValue.data(events);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> addHealthEvent(HealthEvent event) async {
    try {
      // TODO: Implement health event storage in Hive
      final currentEvents = state.value ?? [];
      final updatedEvents = [...currentEvents, event];
      updatedEvents.sort((a, b) => a.eventDate.compareTo(b.eventDate));
      state = AsyncValue.data(updatedEvents);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateHealthEvent(HealthEvent event) async {
    try {
      // TODO: Implement health event storage in Hive
      final currentEvents = state.value ?? [];
      final updatedEvents = currentEvents.map((e) => e.id == event.id ? event : e).toList();
      updatedEvents.sort((a, b) => a.eventDate.compareTo(b.eventDate));
      state = AsyncValue.data(updatedEvents);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> deleteHealthEvent(String id) async {
    try {
      // TODO: Implement health event storage in Hive
      final currentEvents = state.value ?? [];
      final updatedEvents = currentEvents.where((event) => event.id != id).toList();
      state = AsyncValue.data(updatedEvents);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> toggleEventCompletion(String id) async {
    try {
      final currentEvents = state.value ?? [];
      final event = currentEvents.where((e) => e.id == id).firstOrNull;
      if (event == null) return;
      
      final updatedEvent = event.copyWith(isCompleted: !event.isCompleted);
      
      await updateHealthEvent(updatedEvent);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> refresh() async {
    await _loadHealthEvents();
  }

  List<HealthEvent> getUpcomingEvents() {
    final now = DateTime.now();
    return state.value?.where((event) => 
      event.eventDate.isAfter(now) && !event.isCompleted
    ).toList() ?? [];
  }

  List<HealthEvent> getTodayEvents() {
    final today = DateTime.now();
    final todayString = today.toIso8601String().split('T')[0];
    
    return state.value?.where((event) => 
      event.eventDate.toIso8601String().split('T')[0] == todayString
    ).toList() ?? [];
  }
}

final healthEventProvider = StateNotifierProvider<HealthEventNotifier, AsyncValue<List<HealthEvent>>>(
  (ref) => HealthEventNotifier(),
); 