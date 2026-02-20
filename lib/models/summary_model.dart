class Summary {
  final String id;
  final String userId;
  final String title;
  final String content;
  final int agendaCount;
  final int completedCount;
  final DateTime createdAt;

  Summary({
    required this.id,
    required this.userId,
    required this.title,
    required this.content,
    required this.agendaCount,
    required this.completedCount,
    required this.createdAt,
  });

  // Convert to JSON for storage
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'content': content,
      'agendaCount': agendaCount,
      'completedCount': completedCount,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Create from JSON
  factory Summary.fromMap(Map<String, dynamic> map) {
    return Summary(
      id: map['id'] as String,
      userId: map['userId'] as String,
      title: map['title'] as String,
      content: map['content'] as String,
      agendaCount: map['agendaCount'] as int? ?? 0,
      completedCount: map['completedCount'] as int? ?? 0,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  // Copy with modifications
  Summary copyWith({
    String? id,
    String? userId,
    String? title,
    String? content,
    int? agendaCount,
    int? completedCount,
    DateTime? createdAt,
  }) {
    return Summary(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      content: content ?? this.content,
      agendaCount: agendaCount ?? this.agendaCount,
      completedCount: completedCount ?? this.completedCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  double getCompletionPercentage() {
    if (agendaCount == 0) return 0;
    return (completedCount / agendaCount) * 100;
  }
}
