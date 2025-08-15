class DeviceData {
  final String id;
  final String userId;
  final DateTime date;
  final int? steps;
  final double? heartRate;
  final double? sleepScore;
  final double? caloriesBurned;
  final double? distance; // in km
  final String? deviceType;
  final DateTime createdAt;
  final DateTime updatedAt;

  DeviceData({
    required this.id,
    required this.userId,
    required this.date,
    this.steps,
    this.heartRate,
    this.sleepScore,
    this.caloriesBurned,
    this.distance,
    this.deviceType,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DeviceData.fromJson(Map<String, dynamic> json) {
    return DeviceData(
      id: json['id'],
      userId: json['user_id'],
      date: DateTime.parse(json['date']),
      steps: json['steps'],
      heartRate: json['heart_rate']?.toDouble(),
      sleepScore: json['sleep_score']?.toDouble(),
      caloriesBurned: json['calories_burned']?.toDouble(),
      distance: json['distance']?.toDouble(),
      deviceType: json['device_type'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'date': date.toIso8601String().split('T')[0],
      'steps': steps,
      'heart_rate': heartRate,
      'sleep_score': sleepScore,
      'calories_burned': caloriesBurned,
      'distance': distance,
      'device_type': deviceType,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  DeviceData copyWith({
    String? id,
    String? userId,
    DateTime? date,
    int? steps,
    double? heartRate,
    double? sleepScore,
    double? caloriesBurned,
    double? distance,
    String? deviceType,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DeviceData(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      date: date ?? this.date,
      steps: steps ?? this.steps,
      heartRate: heartRate ?? this.heartRate,
      sleepScore: sleepScore ?? this.sleepScore,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      distance: distance ?? this.distance,
      deviceType: deviceType ?? this.deviceType,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
} 