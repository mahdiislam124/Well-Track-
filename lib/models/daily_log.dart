class DailyLog {
  final String id;
  final String userId;
  final DateTime date;
  final List<String>? meals;
  final double? sleepHours;
  final String? activity;
  final List<String>? symptoms;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  DailyLog({
    required this.id,
    required this.userId,
    required this.date,
    this.meals,
    this.sleepHours,
    this.activity,
    this.symptoms,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DailyLog.fromJson(Map<String, dynamic> json) {
    return DailyLog(
      id: json['id'],
      userId: json['user_id'],
      date: DateTime.parse(json['date']),
      meals: json['meals'] != null ? List<String>.from(json['meals']) : null,
      sleepHours: json['sleep_hours']?.toDouble(),
      activity: json['activity'],
      symptoms: json['symptoms'] != null ? List<String>.from(json['symptoms']) : null,
      notes: json['notes'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'date': date.toIso8601String().split('T')[0], // YYYY-MM-DD format
      'meals': meals,
      'sleep_hours': sleepHours,
      'activity': activity,
      'symptoms': symptoms,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  DailyLog copyWith({
    String? id,
    String? userId,
    DateTime? date,
    List<String>? meals,
    double? sleepHours,
    String? activity,
    List<String>? symptoms,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DailyLog(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      date: date ?? this.date,
      meals: meals ?? this.meals,
      sleepHours: sleepHours ?? this.sleepHours,
      activity: activity ?? this.activity,
      symptoms: symptoms ?? this.symptoms,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
} 