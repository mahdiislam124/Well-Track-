import 'package:hive_flutter/hive_flutter.dart';
import '../models/daily_health_log.dart';

class HiveService {
  static const String _dailyLogsBoxName = 'daily_logs';
  static Box<dynamic>? _dailyLogsBox;

  /// Initialize Hive and open boxes
  static Future<void> init() async {
    await Hive.initFlutter();
    
    // Register adapters
    Hive.registerAdapter(DailyHealthLogAdapter());
    
    // Open boxes
    _dailyLogsBox = await Hive.openBox(_dailyLogsBoxName);
  }

  /// Get the daily logs box
  static Box<dynamic> get dailyLogsBox {
    if (_dailyLogsBox == null) {
      throw Exception('Hive not initialized. Call HiveService.init() first.');
    }
    return _dailyLogsBox!;
  }

  /// Save a daily health log
  static Future<void> saveDailyLog(DailyHealthLog log) async {
    final box = dailyLogsBox;
    await box.put(log.date, log.toJson());
  }

  /// Get a daily health log by date
  static DailyHealthLog? getDailyLog(String date) {
    final box = dailyLogsBox;
    final data = box.get(date);
    if (data != null) {
      return DailyHealthLog.fromJson(Map<String, dynamic>.from(data));
    }
    return null;
  }

  /// Get all daily logs
  static List<DailyHealthLog> getAllDailyLogs() {
    final box = dailyLogsBox;
    final logs = <DailyHealthLog>[];
    
    for (final key in box.keys) {
      final data = box.get(key);
      if (data != null) {
        logs.add(DailyHealthLog.fromJson(Map<String, dynamic>.from(data)));
      }
    }
    
    // Sort by date (newest first)
    logs.sort((a, b) => b.date.compareTo(a.date));
    return logs;
  }

  /// Get logs for the past N days
  static List<DailyHealthLog> getLogsForPastDays(int days) {
    final allLogs = getAllDailyLogs();
    final now = DateTime.now();
    final cutoffDate = now.subtract(Duration(days: days));
    
    return allLogs.where((log) {
      final logDate = DateTime.parse(log.date);
      return logDate.isAfter(cutoffDate) || logDate.isAtSameMomentAs(cutoffDate);
    }).toList();
  }

  /// Delete a daily log
  static Future<void> deleteDailyLog(String date) async {
    final box = dailyLogsBox;
    await box.delete(date);
  }

  /// Clear all logs
  static Future<void> clearAllLogs() async {
    final box = dailyLogsBox;
    await box.clear();
  }

  /// Get summary of past 7 days for LLM
  static String getPastWeekSummary() {
    final logs = getLogsForPastDays(7);
    if (logs.isEmpty) {
      return 'No health data available for the past 7 days.';
    }

    final summary = StringBuffer();
    summary.writeln('Health Summary for the Past 7 Days:');
    summary.writeln('=====================================');

    for (final log in logs) {
      summary.writeln('\nDate: ${log.date}');
      summary.writeln('Sleep: ${log.sleepHours} hours (Quality: ${log.sleepQuality}/10)');
      summary.writeln('Steps: ${log.steps}');
      summary.writeln('Heart Rate: ${log.heartRate} bpm');
      summary.writeln('Meals: ${log.meals}');
      summary.writeln('Physical Activity: ${log.physicalActivity}');
      if (log.symptoms.isNotEmpty) {
        summary.writeln('Symptoms: ${log.symptoms}');
      }
    }

    // Calculate averages
    if (logs.isNotEmpty) {
      final avgSleepHours = logs.map((l) => l.sleepHours).reduce((a, b) => a + b) / logs.length;
      final avgSteps = logs.map((l) => l.steps).reduce((a, b) => a + b) / logs.length;
      final avgHeartRate = logs.map((l) => l.heartRate).reduce((a, b) => a + b) / logs.length;
      final avgSleepQuality = logs.map((l) => l.sleepQuality).reduce((a, b) => a + b) / logs.length;

      summary.writeln('\n=====================================');
      summary.writeln('7-Day Averages:');
      summary.writeln('Average Sleep: ${avgSleepHours.toStringAsFixed(1)} hours');
      summary.writeln('Average Steps: ${avgSteps.toStringAsFixed(0)}');
      summary.writeln('Average Heart Rate: ${avgHeartRate.toStringAsFixed(0)} bpm');
      summary.writeln('Average Sleep Quality: ${avgSleepQuality.toStringAsFixed(1)}/10');
    }

    return summary.toString();
  }

  /// Close all boxes
  static Future<void> close() async {
    await _dailyLogsBox?.close();
  }
} 