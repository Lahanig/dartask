import 'package:args/command_runner.dart';

import '../services/todo_service.dart';

class AddCommand extends Command<void> {
  final TodoService service;

  @override
  final name = 'add';

  @override
  final description = 'Add task: add <text> [-p priority]';

  AddCommand(this.service) {
    argParser.addOption('priority', abbr: 'p', help: 'Priority for the task');
  }

  @override
  void run() {
    final args = argResults!.rest;
    if (args.isEmpty) {
      usageException('Error: task title is required.');
    }

    final title = args.join(' ').trim();

    if (title.isEmpty) {
      usageException('Error: task title cannot be empty.');
    }

    final rawPriority = argResults!['priority'] as String?;

    if (rawPriority != null && int.tryParse(rawPriority) == null) {
      usageException('Error: priority must be a valid integer.');
    }

    final priority = int.tryParse(rawPriority ?? '') ?? 1;

    final created = service.add(title, priority);

    print(
      'Added [#${created.id}]: "${created.title}" (priority: ${created.priority})',
    );
  }
}
