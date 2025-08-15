import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../services/ai_health_service.dart';
import '../models/daily_health_log.dart';
import '../models/device_data.dart';

class AIHealthNotifier extends StateNotifier<AsyncValue<Map<String, dynamic>>> {
  AIHealthNotifier() : super(const AsyncValue.loading()) {
    _initializeAI();
  }

  Future<void> _initializeAI() async {
    try {
      state = const AsyncValue.loading();
      final success = await AIHealthService.initialize();
      
      if (success) {
        state = AsyncValue.data({
          'isReady': true,
          'status': 'AI service initialized successfully',
        });
      } else {
        state = AsyncValue.error(
          'Failed to initialize AI service',
          StackTrace.current,
        );
      }
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<String> analyzeHealthData({
    required List<DailyHealthLog> dailyLogs,
    required List<DeviceData> deviceData,
    required int currentHeartRate,
    required double currentStressLevel,
  }) async {
    try {
      if (!AIHealthService.isReady) {
        return 'AI service not ready. Please wait for initialization to complete.';
      }

      final analysis = await AIHealthService.analyzeHealthData(
        dailyLogs: dailyLogs,
        deviceData: deviceData,
        currentHeartRate: currentHeartRate,
        currentStressLevel: currentStressLevel,
      );

      return analysis;
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
      return 'Error analyzing health data. Please try again.';
    }
  }

  Future<Map<String, dynamic>> detectStressPatterns({
    required List<DailyHealthLog> dailyLogs,
    required List<DeviceData> deviceData,
    required int currentHeartRate,
  }) async {
    try {
      if (!AIHealthService.isReady) {
        return {
          'stressLevel': 0.0,
          'isElevated': false,
          'alert': 'AI service not ready',
          'recommendations': ['Please wait for AI service to initialize'],
          'baselineHeartRate': 70,
          'currentHeartRate': currentHeartRate,
        };
      }

      final stressAnalysis = await AIHealthService.detectStressPatterns(
        dailyLogs: dailyLogs,
        deviceData: deviceData,
        currentHeartRate: currentHeartRate,
      );

      return stressAnalysis;
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
      return {
        'stressLevel': 0.0,
        'isElevated': false,
        'alert': 'Error analyzing stress patterns',
        'recommendations': ['Please try again later'],
        'baselineHeartRate': 70,
        'currentHeartRate': currentHeartRate,
      };
    }
  }

  Future<List<String>> generateHealthRecommendations({
    required List<DailyHealthLog> dailyLogs,
    required List<DeviceData> deviceData,
  }) async {
    try {
      if (!AIHealthService.isReady) {
        return [
          'AI service is initializing. Please wait for personalized recommendations.',
          'In the meantime, focus on maintaining a regular sleep schedule.',
          'Stay active throughout the day.',
        ];
      }

      final recommendations = await AIHealthService.generateHealthRecommendations(
        dailyLogs: dailyLogs,
        deviceData: deviceData,
      );

      return recommendations;
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
      return [
        'Unable to generate recommendations at the moment.',
        'Please try again later.',
      ];
    }
  }

  Future<void> refresh() async {
    await _initializeAI();
  }

  bool get isReady => AIHealthService.isReady;

  @override
  void dispose() {
    AIHealthService.dispose();
    super.dispose();
  }
}

final aiHealthProvider = StateNotifierProvider<AIHealthNotifier, AsyncValue<Map<String, dynamic>>>(
  (ref) => AIHealthNotifier(),
);
