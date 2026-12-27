import 'dart:io';

import 'package:dartask/models/todo.dart';
import 'package:dartask/services/todo_service.dart';
import 'package:dartask/utils/tokenizer.dart';
import 'package:test/test.dart';

void main() {
  group('Tokenizer', () {
    test('splits simple space-separated arguments', () {
      expect(tokenize('add Buy milk -p 2'), ['add', 'Buy', 'milk', '-p', '2']);
    });

    test('preserves quoted strings with spaces', () {
      expect(tokenize('edit 2 "добавить edit в dartask" -p 2 -s true'), [
        'edit',
        '2',
        'добавить edit в dartask',
        '-p',
        '2',
        '-s',
        'true',
      ]);
    });

    test('handles extra whitespace and empty input', () {
      expect(tokenize('   ls   '), ['ls']);
      expect(tokenize('   '), isEmpty);
    });
  });

  group('Todo model', () {
    test('serializes to and from JSON', () {
      final todo = Todo(id: 1, title: 'Test task', priority: 2, isDone: true);
      final json = todo.toJson();
      final restored = Todo.fromJson(json);

      expect(restored.id, 1);
      expect(restored.title, 'Test task');
      expect(restored.priority, 2);
      expect(restored.isDone, isTrue);
    });

    test('allows mutating fields while keeping id fixed', () {
      final todo = Todo(id: 1, title: 'Initial', priority: 1, isDone: false);
      todo.title = 'Updated';
      todo.priority = 3;
      todo.isDone = true;

      expect(todo.id, 1);
      expect(todo.title, 'Updated');
      expect(todo.priority, 3);
      expect(todo.isDone, isTrue);
    });
  });

  group('TodoService', () {
    late Directory tempDir;
    late String filePath;
    late TodoService service;

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('dartask_test_');
      filePath = '${tempDir.path}/todos.json';
      service = TodoService(filePath: filePath);
    });

    tearDown(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    test('adds tasks with incrementing IDs and persists to JSON', () {
      service.add('First task', 1);
      service.add('Second task', 3);

      final todos = service.getTodos();
      expect(todos.length, 2);
      expect(todos[0].id, 1);
      expect(todos[1].id, 2);

      // Verify persistence by loading from the same file
      final reloaded = TodoService(filePath: filePath);
      expect(reloaded.getTodos().length, 2);
      expect(reloaded.getTodos()[1].title, 'Second task');
      expect(reloaded.getTodos()[1].priority, 3);
    });

    test('getById returns matching task or throws StateError', () {
      service.add('Find me', 1);

      final found = service.getById(1);
      expect(found.title, 'Find me');

      expect(() => service.getById(99), throwsStateError);
    });

    test('edit updates fields partially and persists changes', () {
      service.add('Original title', 1);

      // Update only priority
      service.edit(1, newPriority: 3);
      expect(service.getById(1).title, 'Original title');
      expect(service.getById(1).priority, 3);
      expect(service.getById(1).isDone, isFalse);

      // Update title and status
      service.edit(1, newTitle: 'New title', newStatus: true);
      final updated = service.getById(1);
      expect(updated.title, 'New title');
      expect(updated.priority, 3);
      expect(updated.isDone, isTrue);

      // Verify persistence
      final reloaded = TodoService(filePath: filePath);
      final persisted = reloaded.getById(1);
      expect(persisted.title, 'New title');
      expect(persisted.priority, 3);
      expect(persisted.isDone, isTrue);
    });

    test('edit throws StateError when ID does not exist', () {
      expect(() => service.edit(42, newTitle: 'Ghost task'), throwsStateError);
    });

    test('removing a task does not shift remaining IDs', () {
      service.add('Task 1', 1);
      service.add('Task 2', 1);
      service.add('Task 3', 1);

      service.remove(2);

      final remaining = service.getTodos();
      expect(remaining.map((t) => t.id).toList(), [1, 3]);

      // Next added task gets ID 4 (max + 1)
      service.add('Task 4', 1);
      expect(service.getTodos().last.id, 4);
    });

    test('removing a non-existent ID throws StateError', () {
      service.add('Only task', 1);
      expect(() => service.remove(99), throwsStateError);
    });
  });
}
