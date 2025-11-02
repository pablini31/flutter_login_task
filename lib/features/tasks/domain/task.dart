class Task {
  final int? id;
  final String userId;
  final String title;
  final String description;
  final bool completed;

  Task({
    this.id,
    required this.userId,
    required this.title,
    required this.description,
    this.completed = false,
  });

  factory Task.fromMap(Map<String, dynamic> m) {
    return Task(
      id: m['id'] is int ? m['id'] as int : int.tryParse('${m['id']}'),
      userId: m['user_id']?.toString() ?? '',
      title: m['title'] ?? '',
      description: m['description'] ?? '',
      completed: m['completed'] == true || m['completed'] == 1,
    );
  }

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'user_id': userId,
        'title': title,
        'description': description,
        'completed': completed,
      };
}
