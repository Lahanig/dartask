import 'dart:convert';
import 'dart:io';

import '../models/todo.dart';

class TodoService {
  late final File _file;
  final List<Todo> _todos = [];

  List<Todo> get todos => List.unmodifiable(_todos);

  TodoService({String? filePath}) {
    if (filePath != null) {
      _file = File(filePath);
      _file.parent.createSync(recursive: true);
    } else {
      final home = Platform.environment['HOME'] ?? ".";
      final dir = Directory('$home/.local/share/dartask');

      if (!dir.existsSync()) dir.createSync(recursive: true);

      _file = File('${dir.path}/tasks.json');
    }
    _load();
  }

  void _load() {
    _todos.clear();
    if (!_file.existsSync()) return;
    final content = _file.readAsStringSync();
    if (content.trim().isEmpty) return;

    final List<dynamic> decoded = jsonDecode(content);
    _todos.addAll(decoded.map((e) => Todo.fromJson(e)));
  }

  void _save() {
    const encoder = JsonEncoder.withIndent('  ');
    _file.writeAsStringSync(
      encoder.convert(_todos.map((e) => e.toJson()).toList()),
    );
  }

  Todo add(String title, int priority) {
    final nextId = _todos.isEmpty ? 1 : _todos.last.id + 1;
    final todo = Todo(id: nextId, title: title, priority: priority);
    _todos.add(todo);
    _save();
    return todo;
  }

  List<Todo> getTodos() {
    return todos;
  }
}
