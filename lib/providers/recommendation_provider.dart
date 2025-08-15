import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../models/recommendation.dart';

class RecommendationNotifier extends StateNotifier<AsyncValue<List<Recommendation>>> {
  RecommendationNotifier() : super(const AsyncValue.loading()) {
    _loadRecommendations();
  }

  Future<void> _loadRecommendations() async {
    try {
      state = const AsyncValue.loading();
      // Mock data for now
      final recommendations = [
        Recommendation(
          id: '1',
          userId: 'user1',
          title: 'Increase Daily Steps',
          description: 'Try to reach 10,000 steps today for better cardiovascular health.',
          category: 'exercise',
          priority: 'high',
          actions: ['Walk for 30 minutes', 'Take stairs instead of elevator'],
          isCompleted: false,
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          updatedAt: DateTime.now(),
        ),
        Recommendation(
          id: '2',
          userId: 'user1',
          title: 'Improve Sleep Quality',
          description: 'Aim for 7-9 hours of quality sleep tonight.',
          category: 'sleep',
          priority: 'medium',
          actions: ['Avoid screens before bed', 'Create a bedtime routine'],
          isCompleted: false,
          createdAt: DateTime.now().subtract(const Duration(hours: 6)),
          updatedAt: DateTime.now(),
        ),
      ];
      state = AsyncValue.data(recommendations);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> addRecommendation(Recommendation recommendation) async {
    try {
      // TODO: Implement recommendation storage in Hive
      final currentRecommendations = state.value ?? [];
      state = AsyncValue.data([recommendation, ...currentRecommendations]);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateRecommendation(Recommendation recommendation) async {
    try {
      // TODO: Implement recommendation storage in Hive
      final currentRecommendations = state.value ?? [];
      final updatedRecommendations = currentRecommendations.map((r) => 
        r.id == recommendation.id ? recommendation : r
      ).toList();
      state = AsyncValue.data(updatedRecommendations);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> deleteRecommendation(String id) async {
    try {
      // TODO: Implement recommendation storage in Hive
      final currentRecommendations = state.value ?? [];
      final updatedRecommendations = currentRecommendations.where((r) => r.id != id).toList();
      state = AsyncValue.data(updatedRecommendations);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> toggleRecommendationCompletion(String id) async {
    try {
      final currentRecommendations = state.value ?? [];
      final recommendation = currentRecommendations.where((r) => r.id == id).firstOrNull;
      if (recommendation == null) return;
      
      final updatedRecommendation = recommendation.copyWith(isCompleted: !recommendation.isCompleted);
      
      await updateRecommendation(updatedRecommendation);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> refresh() async {
    await _loadRecommendations();
  }

  List<Recommendation> getActiveRecommendations() {
    return state.value?.where((r) => !r.isCompleted).toList() ?? [];
  }

  List<Recommendation> getRecommendationsByPriority(String priority) {
    return state.value?.where((r) => r.priority == priority).toList() ?? [];
  }

  List<Recommendation> getRecommendationsByCategory(String category) {
    return state.value?.where((r) => r.category == category).toList() ?? [];
  }

  List<Recommendation> getHighPriorityRecommendations() {
    return state.value?.where((r) => 
      (r.priority == 'high' || r.priority == 'critical') && !r.isCompleted
    ).toList() ?? [];
  }
}

final recommendationProvider = StateNotifierProvider<RecommendationNotifier, AsyncValue<List<Recommendation>>>(
  (ref) => RecommendationNotifier(),
); 