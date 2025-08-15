import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../constants/app_theme.dart';
import '../providers/daily_log_provider.dart';
import '../providers/device_data_provider.dart';
import '../providers/health_event_provider.dart';
import '../providers/recommendation_provider.dart';
import '../widgets/stat_card.dart';
import '../widgets/health_summary_card.dart';
import '../widgets/upcoming_event_card.dart';
import '../widgets/recommendation_card.dart';
import '../widgets/stress_alert_widget.dart';
import '../widgets/ai_insights_widget.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dailyLogsAsync = ref.watch(dailyLogProvider);
    final deviceDataAsync = ref.watch(deviceDataProvider);
    final healthEventsAsync = ref.watch(healthEventProvider);
    final recommendationsAsync = ref.watch(recommendationProvider);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await Future.wait([
              ref.read(dailyLogProvider.notifier).refresh(),
              ref.read(deviceDataProvider.notifier).refresh(),
              ref.read(healthEventProvider.notifier).refresh(),
              ref.read(recommendationProvider.notifier).refresh(),
            ]);
          },
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverAppBar(
                expandedHeight: 120,
                floating: false,
                pinned: true,
                backgroundColor: AppTheme.surfaceColor,
                elevation: 0,
                flexibleSpace: FlexibleSpaceBar(
                  title: const Text(
                    'Hello, User!',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined),
                    onPressed: () {
                      // TODO: Implement notifications
                    },
                  ),
                  const SizedBox(width: 8),
                ],
              ),

              // Content
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Stress Alert Widget
                    const StressAlertWidget(),
                    
                    // Today's Date
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _getTodayDate(),
                        style: const TextStyle(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Health Summary Card
                    HealthSummaryCard(
                      dailyLogsAsync: dailyLogsAsync,
                      deviceDataAsync: deviceDataAsync,
                    ),
                    const SizedBox(height: 24),

                    // Quick Stats
                    const Text(
                      'Today\'s Stats',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Stats Grid
                    _buildStatsGrid(deviceDataAsync, dailyLogsAsync),
                    const SizedBox(height: 24),

                    // Upcoming Events
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Upcoming Events',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            // Navigate to events screen
                          },
                          child: const Text('View All'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Events List
                    _buildUpcomingEvents(healthEventsAsync),
                    const SizedBox(height: 24),

                    // Health Recommendations
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Health Tips',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            // Navigate to recommendations screen
                          },
                          child: const Text('View All'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Recommendations List
                    _buildRecommendations(recommendationsAsync),
                    const SizedBox(height: 24),

                    // AI Health Insights
                    const AIInsightsWidget(),
                    const SizedBox(height: 24),

                    // Bottom padding
                    const SizedBox(height: 100),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getTodayDate() {
    final now = DateTime.now();
    final days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    final months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    
    return '${days[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}';
  }

  Widget _buildStatsGrid(AsyncValue deviceDataAsync, AsyncValue dailyLogsAsync) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.2,
      children: [
        StatCard(
          title: 'Steps',
          value: deviceDataAsync.when(
            data: (data) => data.isNotEmpty ? '${data.first.steps ?? 0}' : '0',
            loading: () => '...',
            error: (_, __) => '0',
          ),
          subtitle: 'Today',
          icon: Icons.directions_walk,
          color: AppTheme.successColor,
        ),
        StatCard(
          title: 'Heart Rate',
          value: deviceDataAsync.when(
            data: (data) => data.isNotEmpty ? '${data.first.heartRate?.round() ?? 0}' : '0',
            loading: () => '...',
            error: (_, __) => '0',
          ),
          subtitle: 'BPM',
          icon: Icons.favorite,
          color: AppTheme.errorColor,
        ),
        StatCard(
          title: 'Sleep',
          value: dailyLogsAsync.when(
            data: (logs) {
              final todayLog = logs.isNotEmpty ? logs.first : null;
              return todayLog?.sleepHours?.toString() ?? '0';
            },
            loading: () => '...',
            error: (_, __) => '0',
          ),
          subtitle: 'Hours',
          icon: Icons.bedtime,
          color: AppTheme.secondaryColor,
        ),
        StatCard(
          title: 'Calories',
          value: deviceDataAsync.when(
            data: (data) => data.isNotEmpty ? '${data.first.caloriesBurned?.round() ?? 0}' : '0',
            loading: () => '...',
            error: (_, __) => '0',
          ),
          subtitle: 'Burned',
          icon: Icons.local_fire_department,
          color: AppTheme.warningColor,
        ),
      ],
    );
  }

  Widget _buildUpcomingEvents(AsyncValue healthEventsAsync) {
    return healthEventsAsync.when(
      data: (events) {
        final upcomingEvents = events.where((event) => 
          event.eventDate.isAfter(DateTime.now()) && !event.isCompleted
        ).take(3).toList();

        if (upcomingEvents.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text(
                'No upcoming events',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 16,
                ),
              ),
            ),
          );
        }

        return Column(
          children: upcomingEvents.map<Widget>((event) => 
            UpcomingEventCard(event: event)
          ).toList().cast<Widget>(),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, __) => const Center(
        child: Text('Error loading events'),
      ),
    );
  }

  Widget _buildRecommendations(AsyncValue recommendationsAsync) {
    return recommendationsAsync.when(
      data: (recommendations) {
        final activeRecommendations = recommendations
            .where((r) => !r.isCompleted)
            .take(2)
            .toList();

        if (activeRecommendations.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text(
                'No recommendations available',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 16,
                ),
              ),
            ),
          );
        }

        return Column(
          children: activeRecommendations.map<Widget>((recommendation) => 
            RecommendationCard(recommendation: recommendation)
          ).toList().cast<Widget>(),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, __) => const Center(
        child: Text('Error loading recommendations'),
      ),
    );
  }
} 