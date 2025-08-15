import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../models/daily_health_log.dart';
import '../services/hive_service.dart';

class DailyLogNotifier extends StateNotifier<AsyncValue<List<DailyHealthLog>>> {
  DailyLogNotifier() : super(const AsyncValue.loading()) {
    _loadDailyLogs();
  }

  Future<void> _loadDailyLogs() async {
    try {
      state = const AsyncValue.loading();
      final logs = HiveService.getAllDailyLogs();
      state = AsyncValue.data(logs);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> addDailyLog(DailyHealthLog log) async {
    try {
      await HiveService.saveDailyLog(log);
      final currentLogs = state.value ?? [];
      state = AsyncValue.data([log, ...currentLogs]);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateDailyLog(DailyHealthLog log) async {
    try {
      await HiveService.saveDailyLog(log);
      final currentLogs = state.value ?? [];
      final updatedLogs = currentLogs.map((l) => l.date == log.date ? log : l).toList();
      state = AsyncValue.data(updatedLogs);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> deleteDailyLog(String date) async {
    try {
      await HiveService.deleteDailyLog(date);
      final currentLogs = state.value ?? [];
      final updatedLogs = currentLogs.where((log) => log.date != date).toList();
      state = AsyncValue.data(updatedLogs);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> refresh() async {
    await _loadDailyLogs();
  }

  DailyHealthLog? getTodayLog() {
    final today = DateTime.now().toIso8601String().split('T')[0];
    final logs = state.value;
    if (logs == null) return null;
    
    final todayLog = logs.where((log) => log.date == today).firstOrNull;
    return todayLog;
  }

  String getPastWeekSummary() {
    return HiveService.getPastWeekSummary();
  }
}

final dailyLogProvider = StateNotifierProvider<DailyLogNotifier, AsyncValue<List<DailyHealthLog>>>(
  (ref) => DailyLogNotifier(),
); 