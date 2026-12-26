import 'package:args/command_runner.dart';

import '../services/todo_service.dart';

class AddCommand extends Command<void> {
  final TodoService service;

  @override
  final name = 'add';

  @override
  final description = 'Add task: add "<text>" [priority]';

  AddCommand(this.service);

  @override
  void run() {
    final args = argResults!.rest;
    if (args.isEmpty) {
      usageException('Provide the text of the task.');
    }

    final title = args[0];
    final priority = args.length > 1 ? int.tryParse(args[1]) ?? 1 : 1;

    final created = service.add(title, priority);

    print(
      'Added [#${created.id}]: "${created.title}" (priority ${created.priority})',
    );
  }
}
