import 'dart:async';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../constants/app_theme.dart';
import '../providers/ai_health_provider.dart';
import '../providers/daily_log_provider.dart';
import '../providers/device_data_provider.dart';

class StressAlertWidget extends ConsumerStatefulWidget {
  const StressAlertWidget({super.key});

  @override
  ConsumerState<StressAlertWidget> createState() => _StressAlertWidgetState();
}

class _StressAlertWidgetState extends ConsumerState<StressAlertWidget> {
  Timer? _stressCheckTimer;
  Map<String, dynamic>? _currentStressData;
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    _startStressMonitoring();
  }

  @override
  void dispose() {
    _stressCheckTimer?.cancel();
    super.dispose();
  }

  void _startStressMonitoring() {
    // Check stress levels every 5 minutes
    _stressCheckTimer = Timer.periodic(const Duration(minutes: 5), (timer) {
      _checkStressLevels();
    });
    
    // Initial check
    _checkStressLevels();
  }

  Future<void> _checkStressLevels() async {
    try {
      final dailyLogs = ref.read(dailyLogProvider.notifier).state.value ?? [];
      final deviceData = ref.read(deviceDataProvider.notifier).state.value ?? [];
      
      // Get current heart rate (simulated for demo)
      final currentHeartRate = _getCurrentHeartRate(deviceData);
      
      final stressData = await ref.read(aiHealthProvider.notifier).detectStressPatterns(
        dailyLogs: dailyLogs,
        deviceData: deviceData,
        currentHeartRate: currentHeartRate,
      );

      if (mounted) {
        setState(() {
          _currentStressData = stressData;
          
          // Show alert if stress level is high or moderate
          if (stressData['alert'] != null && stressData['stressLevel'] > 0.5) {
            _isVisible = true;
          } else {
            _isVisible = false;
          }
        });
      }
    } catch (e) {
      print('Error checking stress levels: $e');
    }
  }

  int _getCurrentHeartRate(List<dynamic> deviceData) {
    // Simulate current heart rate based on recent data
    if (deviceData.isNotEmpty) {
      final recentData = deviceData.first;
      if (recentData.heartRate != null) {
        // Add some variation to simulate real-time changes
        final baseRate = recentData.heartRate!;
        final variation = (DateTime.now().millisecond % 20) - 10;
        return (baseRate + variation).clamp(60, 120);
      }
    }
    return 75; // Default heart rate
  }

  @override
  Widget build(BuildContext context) {
    if (!_isVisible || _currentStressData == null) {
      return const SizedBox.shrink();
    }

    final stressLevel = _currentStressData!['stressLevel'] as double;
    final alert = _currentStressData!['alert'] as String?;
    final recommendations = _currentStressData!['recommendations'] as List<String>?;

    if (alert == null || recommendations == null) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: _getStressGradient(stressLevel),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: _getStressColor(stressLevel).withOpacity(0.3),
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
              Icon(
                _getStressIcon(stressLevel),
                color: Colors.white,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Stress Alert',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white),
                onPressed: () {
                  setState(() {
                    _isVisible = false;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            alert,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Quick Actions:',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          ...recommendations.take(3).map((recommendation) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                const Icon(
                  Icons.check_circle_outline,
                  color: Colors.white,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    recommendation,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          )),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    // Navigate to stress management screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Opening stress management tools...'),
                        backgroundColor: AppTheme.primaryColor,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: _getStressColor(stressLevel),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Manage Stress'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _isVisible = false;
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Dismiss'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  LinearGradient _getStressGradient(double stressLevel) {
    if (stressLevel > 0.7) {
      return const LinearGradient(
        colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else if (stressLevel > 0.5) {
      return const LinearGradient(
        colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else {
      return const LinearGradient(
        colors: [Color(0xFF10B981), Color(0xFF059669)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }
  }

  Color _getStressColor(double stressLevel) {
    if (stressLevel > 0.7) {
      return const Color(0xFFEF4444);
    } else if (stressLevel > 0.5) {
      return const Color(0xFFF59E0B);
    } else {
      return const Color(0xFF10B981);
    }
  }

  IconData _getStressIcon(double stressLevel) {
    if (stressLevel > 0.7) {
      return Icons.warning_rounded;
    } else if (stressLevel > 0.5) {
      return Icons.info_outline;
    } else {
      return Icons.check_circle_outline;
    }
  }
}
