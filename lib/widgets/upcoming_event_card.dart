import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../models/health_event.dart';

class UpcomingEventCard extends StatelessWidget {
  final HealthEvent event;

  const UpcomingEventCard({
    super.key,
    required this.event,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getEventTypeColor().withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 60,
            decoration: BoxDecoration(
              color: _getEventTypeColor(),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      _getEventTypeIcon(),
                      color: _getEventTypeColor(),
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      event.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  event.description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 14,
                      color: AppTheme.textTertiary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _formatEventDate(),
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textTertiary,
                      ),
                    ),
                    if (event.location != null) ...[
                      const SizedBox(width: 16),
                      Icon(
                        Icons.location_on,
                        size: 14,
                        color: AppTheme.textTertiary,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          event.location!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.textTertiary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _getEventTypeColor().withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              _getEventTypeLabel(),
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: _getEventTypeColor(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getEventTypeColor() {
    switch (event.eventType.toLowerCase()) {
      case 'appointment':
        return AppTheme.primaryColor;
      case 'test':
        return AppTheme.warningColor;
      case 'vaccination':
        return AppTheme.successColor;
      case 'medication':
        return AppTheme.secondaryColor;
      default:
        return AppTheme.textTertiary;
    }
  }

  IconData _getEventTypeIcon() {
    switch (event.eventType.toLowerCase()) {
      case 'appointment':
        return Icons.medical_services;
      case 'test':
        return Icons.science;
      case 'vaccination':
        return Icons.vaccines;
      case 'medication':
        return Icons.medication;
      default:
        return Icons.event;
    }
  }

  String _getEventTypeLabel() {
    switch (event.eventType.toLowerCase()) {
      case 'appointment':
        return 'APPOINTMENT';
      case 'test':
        return 'TEST';
      case 'vaccination':
        return 'VACCINE';
      case 'medication':
        return 'MEDICATION';
      default:
        return event.eventType.toUpperCase();
    }
  }

  String _formatEventDate() {
    final now = DateTime.now();
    final eventDate = event.eventDate;
    final difference = eventDate.difference(now).inDays;

    if (difference == 0) {
      return 'Today at ${_formatTime(eventDate)}';
    } else if (difference == 1) {
      return 'Tomorrow at ${_formatTime(eventDate)}';
    } else if (difference < 7) {
      return 'In $difference days';
    } else {
      return '${eventDate.day}/${eventDate.month}/${eventDate.year}';
    }
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour;
    final minute = dateTime.minute;
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : hour == 0 ? 12 : hour;
    return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
  }
} 