import 'dart:io';

import 'package:test/test.dart';
import 'package:dartask/models/todo.dart';
import 'package:dartask/services/todo_service.dart';
import 'package:dartask/utils/tokenizer.dart';

void main() {
  group('TodoStatus tests', () {
    test('tryParse parses valid statuses case-insensitively', () {
      expect(TodoStatus.tryParse('pending'), TodoStatus.pending);
      expect(TodoStatus.tryParse('inProgress'), TodoStatus.inProgress);
      expect(TodoStatus.tryParse('inprogress'), TodoStatus.inProgress);
      expect(TodoStatus.tryParse('DONE'), TodoStatus.done);
    });

    test('tryParse returns null on invalid or null input', () {
      expect(TodoStatus.tryParse(null), isNull);
      expect(TodoStatus.tryParse(''), isNull);
      expect(TodoStatus.tryParse('unknown'), isNull);
    });
  });

  group('Todo model tests', () {
    test('default values are set correctly', () {
      final todo = Todo(id: 1, title: 'Test task');
      expect(todo.id, 1);
      expect(todo.title, 'Test task');
      expect(todo.priority, 1);
      expect(todo.status, TodoStatus.pending);
    });

    test('toJson serializes status as string name', () {
      final todo = Todo(
        id: 2,
        title: 'Write tests',
        priority: 3,
        status: TodoStatus.inProgress,
      );

      final json = todo.toJson();
      expect(json, {
        'id': 2,
        'title': 'Write tests',
        'priority': 3,
        'status': 'in Progress',
      });
    });

    test('fromJson deserializes status correctly', () {
      final json = {
        'id': 3,
        'title': 'Release v0.4.0',
        'priority': 2,
        'status': 'done',
      };

      final todo = Todo.fromJson(json);
      expect(todo.id, 3);
      expect(todo.title, 'Release v0.4.0');
      expect(todo.priority, 2);
      expect(todo.status, TodoStatus.done);
    });

    test('fromJson migrates legacy isDone boolean', () {
      final legacyDone = Todo.fromJson({
        'id': 4,
        'title': 'Old done task',
        'isDone': true,
      });
      final legacyPending = Todo.fromJson({
        'id': 5,
        'title': 'Old open task',
        'isDone': false,
      });

      expect(legacyDone.status, TodoStatus.done);
      expect(legacyPending.status, TodoStatus.pending);
    });
  });

  group('TodoService tests', () {
    late Directory tempDir;
    late String testFilePath;
    late TodoService service;

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('dartask_test_');
      testFilePath = '${tempDir.path}/todos.json';
      service = TodoService(filePath: testFilePath);
    });

    tearDown(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    test('add and getTodos persist tasks with default pending status', () {
      service.add('Learn Dart enums', 2);
      final todos = service.getTodos();

      expect(todos.length, 1);
      expect(todos.first.id, 1);
      expect(todos.first.title, 'Learn Dart enums');
      expect(todos.first.priority, 2);
      expect(todos.first.status, TodoStatus.pending);
    });

    test('edit updates title, priority, and status', () {
      service.add('Initial title', 1);

      service.edit(
        1,
        newTitle: 'Updated title',
        newPriority: 3,
        newStatus: TodoStatus.inProgress,
      );

      final updated = service.getTodos().first;
      expect(updated.title, 'Updated title');
      expect(updated.priority, 3);
      expect(updated.status, TodoStatus.inProgress);
    });

    test('remove deletes task and keeps remaining IDs fixed', () {
      service.add('Task 1', 1);
      service.add('Task 2', 1);
      service.remove(1);

      final todos = service.getTodos();
      expect(todos.length, 1);
      expect(todos.first.id, 2);
    });
  });

  group('Tokenizer tests', () {
    test('splits arguments respecting quotes', () {
      final tokens = tokenize('add "Buy milk and bread" -p 2');
      expect(tokens, ['add', 'Buy milk and bread', '-p', '2']);
    });
  });
}
