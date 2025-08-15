import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../constants/app_theme.dart';
import '../providers/ai_health_provider.dart';
import '../providers/daily_log_provider.dart';
import '../providers/device_data_provider.dart';

class AIInsightsWidget extends ConsumerStatefulWidget {
  const AIInsightsWidget({super.key});

  @override
  ConsumerState<AIInsightsWidget> createState() => _AIInsightsWidgetState();
}

class _AIInsightsWidgetState extends ConsumerState<AIInsightsWidget> {
  String? _currentAnalysis;
  List<String> _recommendations = [];
  bool _isAnalyzing = false;

  @override
  void initState() {
    super.initState();
    _generateInsights();
  }

  Future<void> _generateInsights() async {
    if (mounted) {
      setState(() {
        _isAnalyzing = true;
      });
    }

    try {
      final dailyLogs = ref.read(dailyLogProvider.notifier).state.value ?? [];
      final deviceData = ref.read(deviceDataProvider.notifier).state.value ?? [];
      
      // Get current heart rate (simulated)
      final currentHeartRate = _getCurrentHeartRate(deviceData);
      
      // Generate AI-powered insights
      final analysis = await ref.read(aiHealthProvider.notifier).analyzeHealthData(
        dailyLogs: dailyLogs,
        deviceData: deviceData,
        currentHeartRate: currentHeartRate,
        currentStressLevel: 0.5, // Default stress level
      );

      final recommendations = await ref.read(aiHealthProvider.notifier).generateHealthRecommendations(
        dailyLogs: dailyLogs,
        deviceData: deviceData,
      );

      if (mounted) {
        setState(() {
          _currentAnalysis = analysis;
          _recommendations = recommendations;
          _isAnalyzing = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isAnalyzing = false;
        });
      }
    }
  }

  int _getCurrentHeartRate(List<dynamic> deviceData) {
    if (deviceData.isNotEmpty) {
      final recentData = deviceData.first;
      if (recentData.heartRate != null) {
        final baseRate = recentData.heartRate!;
        final variation = (DateTime.now().millisecond % 20) - 10;
        return (baseRate + variation).clamp(60, 120);
      }
    }
    return 75;
  }

  @override
  Widget build(BuildContext context) {
    final aiStatus = ref.watch(aiHealthProvider);
    
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.3),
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
                Icons.psychology,
                color: Colors.white,
                size: 24,
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'AI Health Insights',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.refresh, color: Colors.white),
                onPressed: _isAnalyzing ? null : _generateInsights,
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // AI Status
          aiStatus.when(
            data: (data) => _buildAIStatus(data['isReady'] == true),
            loading: () => const _LoadingIndicator(),
            error: (_, __) => _buildAIError(),
          ),
          
          const SizedBox(height: 20),
          
          // Health Analysis
          if (_currentAnalysis != null) ...[
            _buildSectionHeader('Health Analysis', Icons.analytics),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _currentAnalysis!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
          
          // Recommendations
          if (_recommendations.isNotEmpty) ...[
            _buildSectionHeader('Personalized Recommendations', Icons.lightbulb),
            const SizedBox(height: 12),
            ..._recommendations.map((recommendation) => _buildRecommendationItem(recommendation)),
          ],
          
          // Generate Button
          if (_currentAnalysis == null && !_isAnalyzing) ...[
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _generateInsights,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppTheme.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Generate AI Insights'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAIStatus(bool isReady) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isReady ? Colors.green.withOpacity(0.2) : Colors.orange.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isReady ? Colors.green : Colors.orange,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isReady ? Icons.check_circle : Icons.schedule,
            color: isReady ? Colors.green : Colors.orange,
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            isReady ? 'AI Ready' : 'AI Initializing',
            style: TextStyle(
              color: isReady ? Colors.green : Colors.orange,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAIError() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.red, width: 1),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error, color: Colors.red, size: 16),
          SizedBox(width: 8),
          Text(
            'AI Service Error',
            style: TextStyle(
              color: Colors.red,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendationItem(String recommendation) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.tips_and_updates,
            color: Colors.white,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              recommendation,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingIndicator extends StatelessWidget {
  const _LoadingIndicator();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blue, width: 1),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
          ),
          SizedBox(width: 8),
          Text(
            'AI Loading...',
            style: TextStyle(
              color: Colors.blue,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
