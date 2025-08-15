import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../constants/app_theme.dart';
import '../models/daily_health_log.dart';
import '../models/device_data.dart';

class HealthSummaryCard extends StatelessWidget {
  final AsyncValue<List<DailyHealthLog>> dailyLogsAsync;
  final AsyncValue<List<DeviceData>> deviceDataAsync;

  const HealthSummaryCard({
    super.key,
    required this.dailyLogsAsync,
    required this.deviceDataAsync,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppTheme.healthGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.successColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.health_and_safety,
                color: Colors.white,
                size: 24,
              ),
              const SizedBox(width: 8),
              const Text(
                'Health Summary',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Today',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Progress indicators
          _buildProgressRow(
            'Steps',
            _getStepsProgress(),
            Icons.directions_walk,
          ),
          const SizedBox(height: 12),
          _buildProgressRow(
            'Sleep',
            _getSleepProgress(),
            Icons.bedtime,
          ),
          const SizedBox(height: 12),
          _buildProgressRow(
            'Activity',
            _getActivityProgress(),
            Icons.fitness_center,
          ),
        ],
      ),
    );
  }

  Widget _buildProgressRow(String label, double progress, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          color: Colors.white,
          size: 16,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${(progress * 100).round()}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.white.withOpacity(0.3),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          ),
        ),
      ],
    );
  }

  double _getStepsProgress() {
    return deviceDataAsync.when(
      data: (data) {
        if (data.isEmpty) return 0.0;
        final steps = data.first.steps ?? 0;
        // Assuming 10,000 steps is the daily goal
        return (steps / 10000).clamp(0.0, 1.0);
      },
      loading: () => 0.0,
      error: (_, __) => 0.0,
    );
  }

  double _getSleepProgress() {
    return dailyLogsAsync.when(
      data: (logs) {
        if (logs.isEmpty) return 0.0;
        final sleepHours = logs.first.sleepHours ?? 0;
        // Assuming 8 hours is the daily goal
        return (sleepHours / 8).clamp(0.0, 1.0);
      },
      loading: () => 0.0,
      error: (_, __) => 0.0,
    );
  }

  double _getActivityProgress() {
    return dailyLogsAsync.when(
      data: (logs) {
        if (logs.isEmpty) return 0.0;
        final activity = logs.first.physicalActivity;
        // Simple scoring based on activity level
        if (activity == null) return 0.0;
        switch (activity.toLowerCase()) {
          case 'high':
            return 1.0;
          case 'medium':
            return 0.7;
          case 'low':
            return 0.4;
          default:
            return 0.0;
        }
      },
      loading: () => 0.0,
      error: (_, __) => 0.0,
    );
  }
} 