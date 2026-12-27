import 'package:args/command_runner.dart';

import '../services/todo_service.dart';

class RemoveCommand extends Command<void> {
  final TodoService service;

  @override
  final name = "rm";

  @override
  final description = "remove todo by id";

  RemoveCommand(this.service);

  @override
  void run() {
    final args = argResults!.rest;
    if (args.isEmpty) {
      usageException('Provide the id of the task.');
    }

    final id = args[0];

    service.remove(int.parse(id));

    print('Removed [$id]');
  }
}
