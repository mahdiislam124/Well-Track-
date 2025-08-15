import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../models/device_data.dart';
import '../services/hive_service.dart';

class DeviceDataNotifier extends StateNotifier<AsyncValue<List<DeviceData>>> {
  DeviceDataNotifier() : super(const AsyncValue.loading()) {
    _loadDeviceData();
  }

  Future<void> _loadDeviceData() async {
    try {
      state = const AsyncValue.loading();
      // For now, return empty list since we're focusing on daily logs
      // TODO: Implement device data storage in Hive
      state = const AsyncValue.data([]);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> addDeviceData(DeviceData data) async {
    try {
      // TODO: Implement device data storage in Hive
      final currentData = state.value ?? [];
      state = AsyncValue.data([data, ...currentData]);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateDeviceData(DeviceData data) async {
    try {
      // TODO: Implement device data storage in Hive
      final currentData = state.value ?? [];
      final updatedDataList = currentData.map((d) => d.id == data.id ? data : d).toList();
      state = AsyncValue.data(updatedDataList);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> refresh() async {
    await _loadDeviceData();
  }

  DeviceData? getTodayData() {
    final today = DateTime.now();
    final todayString = today.toIso8601String().split('T')[0];
    
    final data = state.value;
    if (data == null) return null;
    
    final todayData = data.where((d) => d.date.toIso8601String().split('T')[0] == todayString).firstOrNull;
    return todayData;
  }

  int getTotalSteps() {
    final data = state.value;
    if (data == null) return 0;
    
    return data.fold<int>(0, (sum, d) => sum + (d.steps ?? 0));
  }

  double getAverageHeartRate() {
    final data = state.value?.where((d) => d.heartRate != null).toList() ?? [];
    if (data.isEmpty) return 0.0;
    
    final total = data.fold<double>(0.0, (sum, d) => sum + (d.heartRate!));
    return total / data.length;
  }

  double getAverageSleepScore() {
    final data = state.value?.where((d) => d.sleepScore != null).toList() ?? [];
    if (data.isEmpty) return 0.0;
    
    final total = data.fold<double>(0.0, (sum, d) => sum + (d.sleepScore!));
    return total / data.length;
  }
}

final deviceDataProvider = StateNotifierProvider<DeviceDataNotifier, AsyncValue<List<DeviceData>>>(
  (ref) => DeviceDataNotifier(),
); 