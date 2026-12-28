enum TodoStatus {
  pending('Pending'),
  inProgress('In Progress'),
  done('Done');

  final String label;
  const TodoStatus(this.label);

  static TodoStatus? tryParse(String? value) {
    if (value == null) return null;

    final normalized = value.toLowerCase().replaceAll(RegExp(r'[-_\s]'), '');
    for (final status in TodoStatus.values) {
      if (status.name.toLowerCase() == normalized) {
        return status;
      }
    }
    return null;
  }

  static TodoStatus fromString(String? value) {
    return tryParse(value) ?? TodoStatus.pending;
  }
}

class Todo {
  final int id;
  String title;
  int priority;
  TodoStatus status;

  Todo({
    required this.id,
    required this.title,
    this.priority = 1,
    this.status = TodoStatus.pending,
  });

  factory Todo.fromJson(Map<String, dynamic> json) {
    TodoStatus parsedStatus;
    if (json.containsKey('status')) {
      parsedStatus = TodoStatus.fromString(json['status'] as String?);
    } else if (json['isDone'] == true) {
      parsedStatus = TodoStatus.done;
    } else {
      parsedStatus = TodoStatus.pending;
    }

    return Todo(
      id: json['id'] as int,
      title: json['title'] as String,
      priority: json['priority'] as int? ?? 1,
      status: parsedStatus,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'priority': priority,
      'status': status.label,
    };
  }
}
