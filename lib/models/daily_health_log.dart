import 'package:hive/hive.dart';

part 'daily_health_log.g.dart';

@HiveType(typeId: 0)
class DailyHealthLog extends HiveObject {
  @HiveField(0)
  final String date;

  @HiveField(1)
  final double sleepHours;

  @HiveField(2)
  final String meals;

  @HiveField(3)
  final String physicalActivity;

  @HiveField(4)
  final String symptoms;

  @HiveField(5)
  final int steps;

  @HiveField(6)
  final int heartRate;

  @HiveField(7)
  final double sleepQuality;

  DailyHealthLog({
    required this.date,
    required this.sleepHours,
    required this.meals,
    required this.physicalActivity,
    required this.symptoms,
    required this.steps,
    required this.heartRate,
    required this.sleepQuality,
  });

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'sleepHours': sleepHours,
      'meals': meals,
      'physicalActivity': physicalActivity,
      'symptoms': symptoms,
      'steps': steps,
      'heartRate': heartRate,
      'sleepQuality': sleepQuality,
    };
  }

  factory DailyHealthLog.fromJson(Map<String, dynamic> json) {
    return DailyHealthLog(
      date: json['date'] as String,
      sleepHours: (json['sleepHours'] as num).toDouble(),
      meals: json['meals'] as String,
      physicalActivity: json['physicalActivity'] as String,
      symptoms: json['symptoms'] as String,
      steps: json['steps'] as int,
      heartRate: json['heartRate'] as int,
      sleepQuality: (json['sleepQuality'] as num).toDouble(),
    );
  }

  DailyHealthLog copyWith({
    String? date,
    double? sleepHours,
    String? meals,
    String? physicalActivity,
    String? symptoms,
    int? steps,
    int? heartRate,
    double? sleepQuality,
  }) {
    return DailyHealthLog(
      date: date ?? this.date,
      sleepHours: sleepHours ?? this.sleepHours,
      meals: meals ?? this.meals,
      physicalActivity: physicalActivity ?? this.physicalActivity,
      symptoms: symptoms ?? this.symptoms,
      steps: steps ?? this.steps,
      heartRate: heartRate ?? this.heartRate,
      sleepQuality: sleepQuality ?? this.sleepQuality,
    );
  }

  @override
  String toString() {
    return 'DailyHealthLog(date: $date, sleepHours: $sleepHours, meals: $meals, physicalActivity: $physicalActivity, symptoms: $symptoms, steps: $steps, heartRate: $heartRate, sleepQuality: $sleepQuality)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DailyHealthLog &&
        other.date == date &&
        other.sleepHours == sleepHours &&
        other.meals == meals &&
        other.physicalActivity == physicalActivity &&
        other.symptoms == symptoms &&
        other.steps == steps &&
        other.heartRate == heartRate &&
        other.sleepQuality == sleepQuality;
  }

  @override
  int get hashCode {
    return date.hashCode ^
        sleepHours.hashCode ^
        meals.hashCode ^
        physicalActivity.hashCode ^
        symptoms.hashCode ^
        steps.hashCode ^
        heartRate.hashCode ^
        sleepQuality.hashCode;
  }
} 