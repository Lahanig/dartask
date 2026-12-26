class Todo {
  final int id;
  final String title;
  final int priority;
  final bool isDone;

  Todo({
    required this.id,
    required this.title,
    this.priority = 1,
    this.isDone = false,
  });

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'] as int,
      title: json['title'] as String,
      priority: json['priority'] as int? ?? 1,
      isDone: json['isDone'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'priority': priority, 'isDone': isDone};
  }
}
