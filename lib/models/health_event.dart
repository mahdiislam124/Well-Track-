class HealthEvent {
  final String id;
  final String userId;
  final String title;
  final String description;
  final DateTime eventDate;
  final String eventType; // 'appointment', 'test', 'vaccination', 'medication'
  final String? location;
  final String? doctorName;
  final bool isCompleted;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  HealthEvent({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.eventDate,
    required this.eventType,
    this.location,
    this.doctorName,
    this.isCompleted = false,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory HealthEvent.fromJson(Map<String, dynamic> json) {
    return HealthEvent(
      id: json['id'],
      userId: json['user_id'],
      title: json['title'],
      description: json['description'],
      eventDate: DateTime.parse(json['event_date']),
      eventType: json['event_type'],
      location: json['location'],
      doctorName: json['doctor_name'],
      isCompleted: json['is_completed'] ?? false,
      notes: json['notes'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'title': title,
      'description': description,
      'event_date': eventDate.toIso8601String(),
      'event_type': eventType,
      'location': location,
      'doctor_name': doctorName,
      'is_completed': isCompleted,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  HealthEvent copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    DateTime? eventDate,
    String? eventType,
    String? location,
    String? doctorName,
    bool? isCompleted,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return HealthEvent(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      eventDate: eventDate ?? this.eventDate,
      eventType: eventType ?? this.eventType,
      location: location ?? this.location,
      doctorName: doctorName ?? this.doctorName,
      isCompleted: isCompleted ?? this.isCompleted,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
} 