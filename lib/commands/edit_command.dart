import 'package:args/command_runner.dart';

import '../services/todo_service.dart';

class EditCommand extends Command<void> {
  final TodoService service;

  @override
  final name = "edit";

  @override
  final description =
      'Edit task: edit <id> [text] [-p priority] [-s true|false]';

  EditCommand(this.service) {
    argParser
      ..addOption('priority', abbr: 'p', help: 'New priority for the task')
      ..addOption(
        'status',
        abbr: 's',
        help: 'New completion status (true or false)',
      );
  }

  @override
  void run() {
    final args = argResults!.rest;
    if (args.isEmpty) {
      usageException('Provide the id of the task.');
    }

    final id = int.tryParse(args[0]);
    if (id == null) {
      usageException('Invalid task ID: "${args[0]}".');
    }

    final String? newTitle = args.length > 1 ? args.skip(1).join(' ') : null;

    final rawPriority = argResults!['priority'] as String?;
    int? priority;
    if (rawPriority != null) {
      priority = int.tryParse(rawPriority);
      if (priority == null) {
        usageException('Priority must be an integer, got "$rawPriority".');
      }
    }

    final rawStatus = argResults!['status'] as String?;
    final bool? isDone = rawStatus != null ? bool.tryParse(rawStatus) : null;

    if (newTitle == null && priority == null && isDone == null) {
      usageException('Provide new text, -p, or -s to update the task.');
    }

    final edited = service.edit(
      id,
      newTitle: newTitle,
      newPriority: priority,
      newStatus: isDone,
    );

    print(
      'Edited [#${edited.id}]: "${edited.title}" '
      '(priority ${edited.priority}) (isDone ${edited.isDone})',
    );
  }
}
