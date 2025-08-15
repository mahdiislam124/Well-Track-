import 'package:flutter/material.dart';

class Recommendation {
  final String id;
  final String userId;
  final String title;
  final String description;
  final String priority; // 'low', 'medium', 'high', 'critical'
  final String category; // 'nutrition', 'exercise', 'sleep', 'mental_health', 'general'
  final List<String> actions;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;

  Recommendation({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.priority,
    required this.category,
    required this.actions,
    this.isCompleted = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Recommendation.fromJson(Map<String, dynamic> json) {
    return Recommendation(
      id: json['id'],
      userId: json['user_id'],
      title: json['title'],
      description: json['description'],
      priority: json['priority'],
      category: json['category'],
      actions: List<String>.from(json['actions']),
      isCompleted: json['is_completed'] ?? false,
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
      'priority': priority,
      'category': category,
      'actions': actions,
      'is_completed': isCompleted,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  Recommendation copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    String? priority,
    String? category,
    List<String>? actions,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Recommendation(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      actions: actions ?? this.actions,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Color get priorityColor {
    switch (priority) {
      case 'critical':
        return Colors.red;
      case 'high':
        return Colors.orange;
      case 'medium':
        return Colors.yellow;
      case 'low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
} 