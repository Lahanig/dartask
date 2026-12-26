import 'package:args/command_runner.dart';
import 'package:dart_console/dart_console.dart';

import '../services/todo_service.dart';

class PrintCommand extends Command<void> {
  final TodoService service;

  @override
  final name = "ls";

  @override
  final description = "print todo list";

  PrintCommand(this.service);

  @override
  void run() {
    final console = Console();

    final table = Table()
      ..borderColor = ConsoleColor.cyan
      ..borderStyle = BorderStyle.rounded
      ..headerStyle = FontStyle.bold
      ..insertColumn(header: 'ID', alignment: TextAlignment.right)
      ..insertColumn(header: 'Task')
      ..insertColumn(header: 'Priority')
      ..insertColumn(header: 'Status');

    for (var todo in service.getTodos()) {
      table.insertRow([todo.id, todo.title, todo.priority, todo.isDone]);
    }

    console.write(table.render());
  }
}
