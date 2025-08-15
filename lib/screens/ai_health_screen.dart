import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../constants/app_theme.dart';
import '../providers/ai_health_provider.dart';
import '../providers/daily_log_provider.dart';
import '../providers/device_data_provider.dart';
import '../widgets/stress_alert_widget.dart';

class AIHealthScreen extends ConsumerStatefulWidget {
  const AIHealthScreen({super.key});

  @override
  ConsumerState<AIHealthScreen> createState() => _AIHealthScreenState();
}

class _AIHealthScreenState extends ConsumerState<AIHealthScreen> {
  String? _currentAnalysis;
  List<String> _recommendations = [];
  Map<String, dynamic>? _stressData;
  bool _isAnalyzing = false;

  @override
  void initState() {
    super.initState();
    _generateComprehensiveAnalysis();
  }

  Future<void> _generateComprehensiveAnalysis() async {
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
      
      // Generate comprehensive AI analysis
      final analysis = await ref.read(aiHealthProvider.notifier).analyzeHealthData(
        dailyLogs: dailyLogs,
        deviceData: deviceData,
        currentHeartRate: currentHeartRate,
        currentStressLevel: 0.5,
      );

      final recommendations = await ref.read(aiHealthProvider.notifier).generateHealthRecommendations(
        dailyLogs: dailyLogs,
        deviceData: deviceData,
      );

      final stressAnalysis = await ref.read(aiHealthProvider.notifier).detectStressPatterns(
        dailyLogs: dailyLogs,
        deviceData: deviceData,
        currentHeartRate: currentHeartRate,
      );

      if (mounted) {
        setState(() {
          _currentAnalysis = analysis;
          _recommendations = recommendations;
          _stressData = stressAnalysis;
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
    
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('AI Health Assistant'),
        backgroundColor: AppTheme.surfaceColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _isAnalyzing ? null : _generateComprehensiveAnalysis,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _generateComprehensiveAnalysis,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // AI Status Header
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.psychology,
                          color: Colors.white,
                          size: 28,
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'AI Health Assistant',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        aiStatus.when(
                          data: (data) => _buildAIStatusBadge(data['isReady'] == true),
                          loading: () => const _LoadingBadge(),
                          error: (_, __) => const _ErrorBadge(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Your personal AI health coach analyzes your data to provide personalized insights and recommendations.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Stress Alert Widget
              if (_stressData != null && _stressData!['alert'] != null) ...[
                const StressAlertWidget(),
                const SizedBox(height: 24),
              ],

              // Health Analysis Section
              if (_currentAnalysis != null) ...[
                _buildSectionCard(
                  title: 'Health Analysis',
                  icon: Icons.analytics,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _currentAnalysis!,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.6,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // Personalized Recommendations
              if (_recommendations.isNotEmpty) ...[
                _buildSectionCard(
                  title: 'Personalized Recommendations',
                  icon: Icons.lightbulb,
                  child: Column(
                    children: _recommendations.map((recommendation) => _buildRecommendationTile(recommendation)).toList(),
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // AI Features
              _buildSectionCard(
                title: 'AI Features',
                icon: Icons.smart_toy,
                child: Column(
                  children: [
                    _buildFeatureTile(
                      icon: Icons.favorite,
                      title: 'Stress Detection',
                      description: 'Real-time monitoring of stress patterns based on heart rate and activity data',
                      color: AppTheme.errorColor,
                    ),
                    _buildFeatureTile(
                      icon: Icons.bedtime,
                      title: 'Sleep Analysis',
                      description: 'AI-powered sleep pattern analysis and optimization recommendations',
                      color: AppTheme.secondaryColor,
                    ),
                    _buildFeatureTile(
                      icon: Icons.directions_walk,
                      title: 'Activity Insights',
                      description: 'Personalized activity recommendations based on your fitness level and goals',
                      color: AppTheme.successColor,
                    ),
                    _buildFeatureTile(
                      icon: Icons.psychology,
                      title: 'Health Coaching',
                      description: '24/7 AI health coaching with actionable advice and motivation',
                      color: AppTheme.primaryColor,
                    ),
                  ],
                ),
              ),

              // Generate Analysis Button
              if (_currentAnalysis == null && !_isAnalyzing) ...[
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _generateComprehensiveAnalysis,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: AppTheme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Generate AI Health Analysis',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(icon, color: AppTheme.primaryColor, size: 24),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
            child: child,
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendationTile(String recommendation) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.primaryColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.tips_and_updates,
            color: AppTheme.primaryColor,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              recommendation,
              style: const TextStyle(
                fontSize: 14,
                height: 1.4,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureTile({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAIStatusBadge(bool isReady) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
          const SizedBox(width: 6),
          Text(
            isReady ? 'Ready' : 'Loading',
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
}

class _LoadingBadge extends StatelessWidget {
  const _LoadingBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
          SizedBox(width: 6),
          Text(
            'Loading',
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

class _ErrorBadge extends StatelessWidget {
  const _ErrorBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.red, width: 1),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error, color: Colors.red, size: 16),
          SizedBox(width: 6),
          Text(
            'Error',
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
}
