class Task {
  final String id;
  final String title;
  final bool isCompleted;
  final DateTime createdAt;

  const Task({
    required this.id,
    required this.title,
    required this.isCompleted,
    required this.createdAt,
  });

  // CopyWith allows us to create a modified copy of an existing Task.
  // This is crucial for immutability.
  Task copyWith({
    String? id,
    String? title,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // Factory constructor for creating a Task from a JSON map.
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String,
      title: json['title'] as String,
      isCompleted: json['isCompleted'] as bool,
      // Convert the stored ISO-8601 string back to a DateTime object
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  // Convert the Task object to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isCompleted': isCompleted,
      // Store DateTime as an ISO-8601 string so JSON can handle it
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
