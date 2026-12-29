import 'dart:convert';
import 'dart:io';

import 'package:args/command_runner.dart';
import 'package:dart_console/dart_console.dart';

import '../services/todo_service.dart';
import '../models/todo.dart';

class ListCommand extends Command<void> {
  final TodoService service;

  String _formatTitle(Todo todo) {
    if (!stdout.hasTerminal || Platform.environment.containsKey('NO_COLOR')) {
      return todo.title;
    }

    if (todo.status == TodoStatus.done) {
      return '\x1B[9m\x1B[90m${todo.title}\x1B[0m';
    }

    return todo.title;
  }

  @override
  final name = "ls";

  @override
  final description = "print todo list";

  ListCommand(this.service) {
    argParser.addFlag(
      'json',
      abbr: 'j',
      negatable: false,
      help: 'Output the list of tasks in JSON format (convenient for widgets)',
    );
  }

  @override
  void run() {
    final todos = service.getTodos();
    final isJson = argResults?['json'] as bool? ?? false;

    if (isJson) {
      final jsonOutput = jsonEncode(todos.map((t) => t.toJson()).toList());
      print(jsonOutput);
      return;
    }

    if (!stdout.hasTerminal) {
      for (final todo in todos) {
        print(
          '${todo.id}\t${todo.priority}\t${todo.status.label}\t${todo.title}',
        );
      }

      return;
    }

    final table = Table()
      ..borderColor = ConsoleColor.cyan
      ..borderStyle = BorderStyle.rounded
      ..headerStyle = FontStyle.bold
      ..insertColumn(header: 'ID', alignment: TextAlignment.right)
      ..insertColumn(header: 'Task')
      ..insertColumn(header: 'Priority')
      ..insertColumn(header: 'Status');

    for (var todo in todos) {
      table.insertRow([
        todo.id,
        _formatTitle(todo),
        todo.priority.toString(),
        todo.status.label,
      ]);
    }

    if (todos.isEmpty) {
      return print("No tasks found.");
    }

    print(table.render());
  }
}
