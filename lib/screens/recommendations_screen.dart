import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../constants/app_theme.dart';
import '../providers/recommendation_provider.dart';
import '../models/recommendation.dart';
import '../widgets/recommendation_card.dart';

class RecommendationsScreen extends ConsumerWidget {
  const RecommendationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recommendationsAsync = ref.watch(recommendationProvider);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Health Tips'),
        backgroundColor: AppTheme.surfaceColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.read(recommendationProvider.notifier).refresh(),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(recommendationProvider.notifier).refresh(),
        child: recommendationsAsync.when(
          data: (recommendations) => _buildContent(context, ref, recommendations),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stack) => _buildErrorWidget(context, error),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, WidgetRef ref, List<Recommendation> recommendations) {
    final activeRecommendations = ref.read(recommendationProvider.notifier).getActiveRecommendations();
    final highPriorityRecommendations = ref.read(recommendationProvider.notifier).getHighPriorityRecommendations();
    final completedRecommendations = recommendations.where((r) => r.isCompleted).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.lightbulb,
                  color: Colors.white,
                  size: 24,
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'AI Health Recommendations',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${recommendations.length} tips',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // High Priority Recommendations
          if (highPriorityRecommendations.isNotEmpty) ...[
            _buildSectionHeader('High Priority', Icons.priority_high, AppTheme.errorColor),
            const SizedBox(height: 16),
            ...highPriorityRecommendations.map((recommendation) => 
              RecommendationCard(recommendation: recommendation)
            ),
            const SizedBox(height: 24),
          ],

          // Active Recommendations
          if (activeRecommendations.isNotEmpty) ...[
            _buildSectionHeader('Active Tips', Icons.lightbulb, AppTheme.primaryColor),
            const SizedBox(height: 16),
            ...activeRecommendations.map((recommendation) => 
              RecommendationCard(recommendation: recommendation)
            ),
            const SizedBox(height: 24),
          ],

          // Completed Recommendations
          if (completedRecommendations.isNotEmpty) ...[
            _buildSectionHeader('Completed', Icons.check_circle, AppTheme.successColor),
            const SizedBox(height: 16),
            ...completedRecommendations.map((recommendation) => 
              RecommendationCard(recommendation: recommendation)
            ),
          ],

          // Empty State
          if (recommendations.isEmpty) _buildEmptyState(context),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, Color color) {
    return Row(
      children: [
        Icon(
          icon,
          color: color,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.lightbulb_outline,
            size: 80,
            color: AppTheme.textTertiary,
          ),
          const SizedBox(height: 16),
          const Text(
            'No recommendations available',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Complete your health profile to receive personalized recommendations',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorWidget(BuildContext context, Object error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 80,
            color: AppTheme.errorColor,
          ),
          const SizedBox(height: 16),
          const Text(
            'Error loading recommendations',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            error.toString(),
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
} 