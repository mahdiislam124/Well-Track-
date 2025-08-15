import 'dart:io';
import 'dart:convert';
import 'dart:math';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/daily_health_log.dart';
import '../models/device_data.dart';

class AIHealthService {
  static bool _isInitialized = false;
  
  static Future<bool> initialize() async {
    try {
      if (_isInitialized) return true;
      
      final status = await Permission.storage.request();
      if (!status.isGranted) return false;
      
      _isInitialized = true;
      return true;
    } catch (e) {
      print('Error initializing AI service: $e');
      return false;
    }
  }
  
  static Future<String> analyzeHealthData({
    required List<DailyHealthLog> dailyLogs,
    required List<DeviceData> deviceData,
    required int currentHeartRate,
    required double currentStressLevel,
  }) async {
    if (!_isInitialized) {
      return 'AI service not initialized. Please try again later.';
    }
    
    try {
      // Analyze health patterns using intelligent rules
      final analysis = _performIntelligentHealthAnalysis(
        dailyLogs: dailyLogs,
        deviceData: deviceData,
        currentHeartRate: currentHeartRate,
        currentStressLevel: currentStressLevel,
      );
      
      return analysis;
    } catch (e) {
      return 'Unable to analyze health data at the moment. Please try again later.';
    }
  }
  
  static String _performIntelligentHealthAnalysis({
    required List<DailyHealthLog> dailyLogs,
    required List<DeviceData> deviceData,
    required int currentHeartRate,
    required double currentStressLevel,
  }) {
    if (dailyLogs.isEmpty && deviceData.isEmpty) {
      return 'Welcome to WellTrack! Start logging your daily health data to receive personalized insights and recommendations.';
    }
    
    final analysis = StringBuffer();
    analysis.writeln('🔍 **Health Analysis Report**\n');
    
    // Sleep Analysis
    if (dailyLogs.isNotEmpty) {
      final sleepAnalysis = _analyzeSleepPatterns(dailyLogs);
      analysis.writeln('😴 **Sleep Patterns:**');
      if (sleepAnalysis['averageSleepHours'] > 0) {
        if (sleepAnalysis['averageSleepHours'] < 7.0) {
          analysis.writeln('⚠️ Your average sleep is ${sleepAnalysis['averageSleepHours'].toStringAsFixed(1)} hours, which is below the recommended 7-9 hours.');
        } else if (sleepAnalysis['averageSleepHours'] > 9.0) {
          analysis.writeln('ℹ️ Your average sleep is ${sleepAnalysis['averageSleepHours'].toStringAsFixed(1)} hours, which is above the recommended range.');
        } else {
          analysis.writeln('✅ Your average sleep of ${sleepAnalysis['averageSleepHours'].toStringAsFixed(1)} hours is within the healthy range.');
        }
        
        if (sleepAnalysis['sleepQuality'] > 0) {
          if (sleepAnalysis['sleepQuality'] < 6.0) {
            analysis.writeln('⚠️ Sleep quality could be improved. Consider creating a better bedtime routine.');
          } else if (sleepAnalysis['sleepQuality'] < 8.0) {
            analysis.writeln('ℹ️ Sleep quality is moderate. Small improvements could enhance your rest.');
          } else {
            analysis.writeln('✅ Excellent sleep quality! Keep up the good habits.');
          }
        }
      }
      analysis.writeln('');
    }
    
    // Activity Analysis
    if (deviceData.isNotEmpty) {
      final activityAnalysis = _analyzeActivityPatterns(dailyLogs, deviceData);
      analysis.writeln('🚶 **Activity Insights:**');
      if (activityAnalysis['averageSteps'] > 0) {
        if (activityAnalysis['averageSteps'] < 5000) {
          analysis.writeln('⚠️ Your average daily steps (${activityAnalysis['averageSteps'].round()}) are below the recommended 10,000 steps.');
        } else if (activityAnalysis['averageSteps'] < 8000) {
          analysis.writeln('ℹ️ Your average daily steps (${activityAnalysis['averageSteps'].round()}) are moderate. Aim for 10,000 for optimal health.');
        } else {
          analysis.writeln('✅ Great activity level! Your average of ${activityAnalysis['averageSteps'].round()} steps daily is excellent.');
        }
      }
      
      if (activityAnalysis['activityLevel'] == 'Low') {
        analysis.writeln('💡 Consider adding more physical activity to your daily routine.');
      }
      analysis.writeln('');
    }
    
    // Heart Rate Analysis
    if (currentHeartRate > 0) {
      analysis.writeln('❤️ **Heart Rate Analysis:**');
      if (currentHeartRate < 60) {
        analysis.writeln('ℹ️ Your current heart rate (${currentHeartRate} BPM) is below normal resting range. This could indicate excellent fitness or consult a doctor if concerned.');
      } else if (currentHeartRate > 100) {
        analysis.writeln('⚠️ Your current heart rate (${currentHeartRate} BPM) is elevated. Consider stress management techniques or consult a doctor if persistent.');
      } else {
        analysis.writeln('✅ Your current heart rate (${currentHeartRate} BPM) is within the normal resting range.');
      }
      analysis.writeln('');
    }
    
    // Stress Level Analysis
    if (currentStressLevel > 0.5) {
      analysis.writeln('😰 **Stress Alert:**');
      if (currentStressLevel > 0.7) {
        analysis.writeln('🚨 High stress detected! Your body is showing signs of elevated stress levels.');
      } else {
        analysis.writeln('⚠️ Moderate stress detected. Consider taking a break and practicing relaxation techniques.');
      }
      analysis.writeln('');
    }
    
    // Overall Health Score
    final healthScore = _calculateOverallHealthScore(dailyLogs, deviceData, currentHeartRate, currentStressLevel);
    analysis.writeln('📊 **Overall Health Score: ${healthScore}/100**');
    
    if (healthScore >= 80) {
      analysis.writeln('🌟 Excellent! You\'re maintaining great health habits.');
    } else if (healthScore >= 60) {
      analysis.writeln('👍 Good progress! There are areas for improvement.');
    } else {
      analysis.writeln('💪 Room for improvement. Focus on one health goal at a time.');
    }
    
    return analysis.toString();
  }
  
  static int _calculateOverallHealthScore(
    List<DailyHealthLog> dailyLogs,
    List<DeviceData> deviceData,
    int currentHeartRate,
    double currentStressLevel,
  ) {
    int score = 0;
    
    // Sleep score (25 points)
    if (dailyLogs.isNotEmpty) {
      final sleepAnalysis = _analyzeSleepPatterns(dailyLogs);
      if (sleepAnalysis['averageSleepHours'] >= 7.0 && sleepAnalysis['averageSleepHours'] <= 9.0) {
        score += 15;
      } else if (sleepAnalysis['averageSleepHours'] >= 6.0 && sleepAnalysis['averageSleepHours'] <= 10.0) {
        score += 10;
      } else {
        score += 5;
      }
      
      if (sleepAnalysis['sleepQuality'] >= 8.0) {
        score += 10;
      } else if (sleepAnalysis['sleepQuality'] >= 6.0) {
        score += 7;
      } else {
        score += 3;
      }
    }
    
    // Activity score (25 points)
    if (deviceData.isNotEmpty) {
      final activityAnalysis = _analyzeActivityPatterns(dailyLogs, deviceData);
      if (activityAnalysis['averageSteps'] >= 8000) {
        score += 15;
      } else if (activityAnalysis['averageSteps'] >= 5000) {
        score += 10;
      } else {
        score += 5;
      }
      
      if (activityAnalysis['activityLevel'] != 'Low') {
        score += 10;
      } else {
        score += 5;
      }
    }
    
    // Heart rate score (25 points)
    if (currentHeartRate >= 60 && currentHeartRate <= 100) {
      score += 25;
    } else if (currentHeartRate >= 50 && currentHeartRate <= 110) {
      score += 20;
    } else {
      score += 10;
    }
    
    // Stress score (25 points)
    if (currentStressLevel <= 0.3) {
      score += 25;
    } else if (currentStressLevel <= 0.5) {
      score += 20;
    } else if (currentStressLevel <= 0.7) {
      score += 15;
    } else {
      score += 5;
    }
    
    return score;
  }
  
  static Future<Map<String, dynamic>> detectStressPatterns({
    required List<DailyHealthLog> dailyLogs,
    required List<DeviceData> deviceData,
    required int currentHeartRate,
  }) async {
    try {
      final recentHeartRates = deviceData
          .where((data) => data.heartRate != null)
          .take(10)
          .map((data) => data.heartRate!)
          .toList();
      
      final baselineHeartRate = recentHeartRates.isNotEmpty
          ? recentHeartRates.reduce((a, b) => a + b) / recentHeartRates.length
          : 70.0;
      
      final isElevatedHeartRate = currentHeartRate > baselineHeartRate * 1.2;
      final isResting = _isUserResting(dailyLogs);
      final stressLevel = _calculateStressLevel(
        currentHeartRate: currentHeartRate,
        baselineHeartRate: baselineHeartRate,
        isResting: isResting,
      );
      
      String? stressAlert;
      List<String> recommendations = [];
      
      if (stressLevel > 0.7) {
        stressAlert = 'High stress detected! Your heart rate is elevated.';
        recommendations = [
          'Take deep breaths for 2-3 minutes',
          'Step away from current activity',
          'Practice progressive muscle relaxation',
          'Consider a short walk or stretch',
        ];
      } else if (stressLevel > 0.5) {
        stressAlert = 'Moderate stress detected.';
        recommendations = [
          'Take a few deep breaths',
          'Check your posture',
          'Consider a short break',
        ];
      }
      
      return {
        'stressLevel': stressLevel,
        'isElevated': isElevatedHeartRate,
        'alert': stressAlert,
        'recommendations': recommendations,
        'baselineHeartRate': baselineHeartRate.round(),
        'currentHeartRate': currentHeartRate,
      };
    } catch (e) {
      return {
        'stressLevel': 0.0,
        'isElevated': false,
        'alert': null,
        'recommendations': [],
        'baselineHeartRate': 70,
        'currentHeartRate': currentHeartRate,
      };
    }
  }
  
  static Future<List<String>> generateHealthRecommendations({
    required List<DailyHealthLog> dailyLogs,
    required List<DeviceData> deviceData,
  }) async {
    try {
      final sleepAnalysis = _analyzeSleepPatterns(dailyLogs);
      final activityAnalysis = _analyzeActivityPatterns(dailyLogs, deviceData);
      
      final recommendations = <String>[];
      
      if (sleepAnalysis['averageSleepHours'] < 7.0) {
        recommendations.add('Aim for 7-9 hours of sleep per night for optimal health');
      }
      if (sleepAnalysis['sleepQuality'] < 7.0) {
        recommendations.add('Improve sleep quality by avoiding screens before bed and creating a relaxing bedtime routine');
      }
      
      if (activityAnalysis['averageSteps'] < 8000) {
        recommendations.add('Try to reach 10,000 steps daily for better cardiovascular health');
      }
      if (activityAnalysis['activityLevel'] == 'Low') {
        recommendations.add('Consider adding moderate physical activity to your daily routine');
      }
      
      recommendations.addAll([
        'Stay hydrated throughout the day',
        'Take regular breaks from sitting every hour',
        'Practice stress management techniques like deep breathing',
        'Maintain a balanced diet with plenty of fruits and vegetables',
      ]);
      
      return recommendations;
    } catch (e) {
      return [
        'Maintain a regular sleep schedule',
        'Stay active throughout the day',
        'Practice stress management techniques',
      ];
    }
  }
  
  static Map<String, dynamic> _prepareHealthSummary({
    required List<DailyHealthLog> dailyLogs,
    required List<DeviceData> deviceData,
    required int currentHeartRate,
    required double currentStressLevel,
  }) {
    final recentLogs = dailyLogs.take(7).toList();
    final recentDeviceData = deviceData.take(7).toList();
    
    return {
      'recentLogs': recentLogs.map((log) => log.toJson()).toList(),
      'recentDeviceData': recentDeviceData.map((data) => data.toJson()).toList(),
      'currentHeartRate': currentHeartRate,
      'currentStressLevel': currentStressLevel,
      'analysisDate': DateTime.now().toIso8601String(),
    };
  }
  
  static String _createHealthAnalysisPrompt(Map<String, dynamic> healthSummary) {
    return '''
You are a health AI assistant. Analyze the following health data and provide personalized recommendations:

Health Data Summary:
${jsonEncode(healthSummary)}

Please provide:
1. A brief analysis of the user's health patterns
2. 3-5 specific, actionable health recommendations
3. Stress management tips if stress levels are elevated
4. Sleep optimization advice if sleep quality is poor
5. Activity suggestions based on current patterns

Keep recommendations practical, specific, and encouraging. Focus on actionable steps the user can take immediately.
''';
  }
  
  static bool _isUserResting(List<DailyHealthLog> dailyLogs) {
    if (dailyLogs.isEmpty) return false;
    
    final now = DateTime.now();
    final currentHour = now.hour;
    
    return currentHour >= 22 || currentHour <= 6;
  }
  
  static double _calculateStressLevel({
    required int currentHeartRate,
    required double baselineHeartRate,
    required bool isResting,
  }) {
    final heartRateRatio = currentHeartRate / baselineHeartRate;
    
    if (isResting && heartRateRatio > 1.3) {
      return 0.9;
    } else if (heartRateRatio > 1.2) {
      return 0.7;
    } else if (heartRateRatio > 1.1) {
      return 0.5;
    } else {
      return 0.2;
    }
  }
  
  static Map<String, dynamic> _analyzeSleepPatterns(List<DailyHealthLog> dailyLogs) {
    if (dailyLogs.isEmpty) {
      return {'averageSleepHours': 0.0, 'sleepQuality': 0.0};
    }
    
    final sleepHours = dailyLogs
        .where((log) => log.sleepHours > 0)
        .map((log) => log.sleepHours)
        .toList();
    
    final sleepQuality = dailyLogs
        .where((log) => log.sleepQuality > 0)
        .map((log) => log.sleepQuality)
        .toList();
    
    return {
      'averageSleepHours': sleepHours.isNotEmpty
          ? sleepHours.reduce((a, b) => a + b) / sleepHours.length
          : 0.0,
      'sleepQuality': sleepQuality.isNotEmpty
          ? sleepQuality.reduce((a, b) => a + b) / sleepQuality.length
          : 0.0,
    };
  }
  
  static Map<String, dynamic> _analyzeActivityPatterns(
    List<DailyHealthLog> dailyLogs,
    List<DeviceData> deviceData,
  ) {
    final steps = deviceData
        .where((data) => data.steps != null)
        .map((data) => data.steps!)
        .toList();
    
    final activityLevels = dailyLogs
        .where((log) => log.physicalActivity.isNotEmpty)
        .map((log) => log.physicalActivity)
        .toList();
    
    return {
      'averageSteps': steps.isNotEmpty
          ? steps.reduce((a, b) => a + b) / steps.length
          : 0.0,
      'activityLevel': activityLevels.isNotEmpty
          ? _getMostCommonActivity(activityLevels)
          : 'Low',
    };
  }
  
  static String _getMostCommonActivity(List<String> activityLevels) {
    final counts = <String, int>{};
    for (final level in activityLevels) {
      counts[level] = (counts[level] ?? 0) + 1;
    }
    
    String mostCommon = 'Low';
    int maxCount = 0;
    
    counts.forEach((level, count) {
      if (count > maxCount) {
        maxCount = count;
        mostCommon = level;
      }
    });
    
    return mostCommon;
  }
  
  static Future<void> dispose() async {
    try {
      _isInitialized = false;
    } catch (e) {
      print('Error disposing AI service: $e');
    }
  }
  
  static bool get isReady => _isInitialized;
}
