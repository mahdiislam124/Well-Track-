import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../constants/app_theme.dart';
import '../providers/daily_log_provider.dart';
import '../models/daily_health_log.dart';

class DailyLogScreen extends ConsumerStatefulWidget {
  const DailyLogScreen({super.key});

  @override
  ConsumerState<DailyLogScreen> createState() => _DailyLogScreenState();
}

class _DailyLogScreenState extends ConsumerState<DailyLogScreen> {
  final _formKey = GlobalKey<FormState>();
  final _mealsController = TextEditingController();
  final _sleepHoursController = TextEditingController();
  final _activityController = TextEditingController();
  final _symptomsController = TextEditingController();
  final _stepsController = TextEditingController();
  final _heartRateController = TextEditingController();
  final _sleepQualityController = TextEditingController();
  final _notesController = TextEditingController();
  
  String _selectedActivity = 'Low';
  List<String> _selectedSymptoms = [];
  bool _isLoading = false;

  final List<String> _activityLevels = ['Low', 'Medium', 'High'];
  final List<String> _symptomOptions = [
    'Headache', 'Fatigue', 'Nausea', 'Dizziness', 'Fever',
    'Cough', 'Sore throat', 'Muscle pain', 'Joint pain', 'Anxiety'
  ];

  @override
  void initState() {
    super.initState();
    _loadTodayLog();
  }

  @override
  void dispose() {
    _mealsController.dispose();
    _sleepHoursController.dispose();
    _activityController.dispose();
    _symptomsController.dispose();
    _stepsController.dispose();
    _heartRateController.dispose();
    _sleepQualityController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _loadTodayLog() {
    final todayLog = ref.read(dailyLogProvider.notifier).getTodayLog();
    if (todayLog != null) {
      _mealsController.text = todayLog.meals;
      _sleepHoursController.text = todayLog.sleepHours.toString();
      _selectedActivity = todayLog.physicalActivity;
      _selectedSymptoms = todayLog.symptoms.isNotEmpty ? todayLog.symptoms.split(', ') : [];
      _stepsController.text = todayLog.steps.toString();
      _heartRateController.text = todayLog.heartRate.toString();
      _sleepQualityController.text = todayLog.sleepQuality.toString();
    } else {
      // Ensure _selectedActivity has a valid default value when no log exists
      _selectedActivity = 'Low';
    }
  }

  Future<void> _saveLog() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final today = DateTime.now().toIso8601String().split('T')[0];
      
      final meals = _mealsController.text.isNotEmpty 
          ? _mealsController.text
          : '';

      final sleepHours = double.tryParse(_sleepHoursController.text) ?? 0.0;
      if (sleepHours < 0 || sleepHours > 24) {
        throw Exception('Sleep hours must be between 0 and 24');
      }

      final todayLog = ref.read(dailyLogProvider.notifier).getTodayLog();
      
      if (todayLog != null) {
        // Update existing log
        final updatedLog = todayLog.copyWith(
          meals: meals,
          sleepHours: sleepHours,
          physicalActivity: _selectedActivity,
          symptoms: _selectedSymptoms.isNotEmpty ? _selectedSymptoms.join(', ') : '',
        );
        await ref.read(dailyLogProvider.notifier).updateDailyLog(updatedLog);
      } else {
        // Create new log
        final newLog = DailyHealthLog(
          date: today,
          meals: meals,
          sleepHours: sleepHours,
          physicalActivity: _selectedActivity,
          symptoms: _selectedSymptoms.isNotEmpty ? _selectedSymptoms.join(', ') : '',
          steps: int.tryParse(_stepsController.text) ?? 0,
          heartRate: int.tryParse(_heartRateController.text) ?? 0,
          sleepQuality: double.tryParse(_sleepQualityController.text) ?? 0.0,
        );
        await ref.read(dailyLogProvider.notifier).addDailyLog(newLog);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Daily log saved successfully!'),
            backgroundColor: AppTheme.successColor,
          ),
        );
        
        // Clear form
        _clearForm();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving log: ${e.toString()}'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _clearForm() {
    _mealsController.clear();
    _sleepHoursController.clear();
    _activityController.clear();
    _symptomsController.clear();
    _stepsController.clear();
    _heartRateController.clear();
    _sleepQualityController.clear();
    _notesController.clear();
    setState(() {
      _selectedActivity = 'Low';
      _selectedSymptoms.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Daily Log'),
        backgroundColor: AppTheme.surfaceColor,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.edit_note,
                      color: Colors.white,
                      size: 24,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Track your daily health',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Meals Section
              _buildSectionHeader('Meals', Icons.restaurant),
              const SizedBox(height: 8),
              TextFormField(
                controller: _mealsController,
                decoration: const InputDecoration(
                  hintText: 'What did you eat today? (separate with commas)',
                  prefixIcon: Icon(Icons.restaurant_menu),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 20),

              // Sleep Section
              _buildSectionHeader('Sleep', Icons.bedtime),
              const SizedBox(height: 8),
              TextFormField(
                controller: _sleepHoursController,
                decoration: const InputDecoration(
                  hintText: 'How many hours did you sleep?',
                  prefixIcon: Icon(Icons.bedtime),
                  suffixText: 'hours',
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value != null && value.isNotEmpty) {
                    final hours = double.tryParse(value);
                    if (hours == null || hours < 0 || hours > 24) {
                      return 'Please enter a valid number between 0 and 24';
                    }
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Activity Level Section
              _buildSectionHeader('Activity Level', Icons.fitness_center),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: DropdownButtonFormField<String>(
                  value: _selectedActivity,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    prefixIcon: Icon(Icons.fitness_center),
                  ),
                  items: _activityLevels.map((level) => DropdownMenuItem(
                    value: level,
                    child: Text(level),
                  )).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedActivity = value!;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty || !_activityLevels.contains(value)) {
                      return 'Please select an activity level';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Symptoms Section
              _buildSectionHeader('Symptoms', Icons.medical_services),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  children: _symptomOptions.map((symptom) => CheckboxListTile(
                    title: Text(symptom),
                    value: _selectedSymptoms.contains(symptom),
                    onChanged: (checked) {
                      setState(() {
                        if (checked!) {
                          _selectedSymptoms.add(symptom);
                        } else {
                          _selectedSymptoms.remove(symptom);
                        }
                      });
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  )).toList(),
                ),
              ),
              const SizedBox(height: 20),

              // Notes Section
              _buildSectionHeader('Notes', Icons.note),
              const SizedBox(height: 8),
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  hintText: 'Any additional notes about your day...',
                  prefixIcon: Icon(Icons.note),
                ),
                maxLines: 4,
              ),
              const SizedBox(height: 32),

              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _saveLog,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: AppTheme.primaryColor,
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Text(
                          'Save Daily Log',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 100), // Bottom padding
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          color: AppTheme.primaryColor,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }
} 