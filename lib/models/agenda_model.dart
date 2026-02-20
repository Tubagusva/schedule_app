import 'package:intl/intl.dart';

class Agenda {
  final String id;
  final String userId;
  final String title;
  final String description;
  final DateTime dateTime;
  final String priority; // 'low', 'medium', 'high'
  final String status; // 'pending', 'completed'
  final DateTime createdAt;
  final DateTime updatedAt;

  Agenda({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.priority,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  // Convert to JSON for storage
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'description': description,
      'dateTime': dateTime.toIso8601String(),
      'priority': priority,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  // Create from JSON
  factory Agenda.fromMap(Map<String, dynamic> map) {
    return Agenda(
      id: map['id'] as String,
      userId: map['userId'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      dateTime: DateTime.parse(map['dateTime'] as String),
      priority: map['priority'] as String? ?? 'medium',
      status: map['status'] as String? ?? 'pending',
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
    );
  }

  // Copy with modifications
  Agenda copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    DateTime? dateTime,
    String? priority,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Agenda(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      dateTime: dateTime ?? this.dateTime,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Format date for display
  String getFormattedDate() {
    return DateFormat('MMM dd, yyyy').format(dateTime);
  }

  String getFormattedDateTime() {
    return DateFormat('MMM dd, yyyy - hh:mm a').format(dateTime);
  }
}
