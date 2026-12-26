import 'dart:io';

import 'package:test/test.dart';
import 'package:dartask/models/todo.dart';
import 'package:dartask/services/todo_service.dart';
import 'package:dartask/utils/tokenizer.dart';

void main() {
  group('Tokenizer', () {
    test('splits a simple command without quotes', () {
      expect(tokenize('ls'), ['ls']);
    });

    test('keeps double-quoted text as a single argument', () {
      expect(tokenize('add "grab coffee" 2'), ['add', 'grab coffee', '2']);
    });

    test('supports single quotes and ignores extra whitespace', () {
      expect(tokenize("  add   'buy milk'   3  "), ['add', 'buy milk', '3']);
    });
  });

  group('Todo Model', () {
    test('serializes to JSON and deserializes back accurately', () {
      final original = Todo(
        id: 1,
        title: 'Write unit tests',
        priority: 2,
        isDone: true,
      );
      final json = original.toJson();
      final restored = Todo.fromJson(json);

      expect(restored.id, 1);
      expect(restored.title, 'Write unit tests');
      expect(restored.priority, 2);
      expect(restored.isDone, isTrue);
    });
  });

  group('TodoService', () {
    late Directory tempDir;
    late String testFilePath;

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('dartask_test_');
      testFilePath = '${tempDir.path}/tasks.json';
    });

    tearDown(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    test('starts with an empty list when file does not exist', () {
      final service = TodoService(filePath: testFilePath);
      expect(service.getTodos(), isEmpty);
    });

    test('adds tasks, assigns incremental IDs, and persists to disk', () {
      final service = TodoService(filePath: testFilePath);

      final t1 = service.add('First task', 1);
      final t2 = service.add('Second task', 3);

      expect(t1.id, 1);
      expect(t2.id, 2);
      expect(File(testFilePath).existsSync(), isTrue);

      final reloadedService = TodoService(filePath: testFilePath);
      final tasks = reloadedService.getTodos();

      expect(tasks.length, 2);
      expect(tasks.first.title, 'First task');
      expect(tasks.last.title, 'Second task');
      expect(tasks.last.priority, 3);
    });
  });
}
