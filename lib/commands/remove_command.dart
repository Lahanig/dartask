import 'package:args/command_runner.dart';

import '../services/todo_service.dart';

class RemoveCommand extends Command<void> {
  final TodoService service;

  @override
  final name = "rm";

  @override
  final description = "Remove task: rm <id>";

  RemoveCommand(this.service);

  @override
  void run() {
    final args = argResults!.rest;
    if (args.isEmpty) {
      usageException('Error: task ID is required.');
    }

    final int? id = int.tryParse(args[0]);
    if (id == null) {
      usageException('Error: invalid task ID "${args[0]}".');
    }

    service.remove(id);

    print('Removed [#$id]');
  }
}
