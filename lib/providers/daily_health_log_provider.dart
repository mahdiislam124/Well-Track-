import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../models/daily_health_log.dart';
import '../services/hive_service.dart';

class DailyHealthLogNotifier extends StateNotifier<AsyncValue<List<DailyHealthLog>>> {
  DailyHealthLogNotifier() : super(const AsyncValue.loading()) {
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
      await HiveService.updateDailyLog(log);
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
    return HiveService.getTodayLog();
  }

  List<DailyHealthLog> getLogsForPastDays(int days) {
    return HiveService.getLogsForPastDays(days);
  }

  String getPastWeekSummary() {
    return HiveService.getPastWeekSummary();
  }

  bool hasLogForDate(String date) {
    return HiveService.hasLogForDate(date);
  }
}

final dailyHealthLogProvider = StateNotifierProvider<DailyHealthLogNotifier, AsyncValue<List<DailyHealthLog>>>(
  (ref) => DailyHealthLogNotifier(),
); 