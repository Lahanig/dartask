import 'package:args/command_runner.dart';

import '../services/todo_service.dart';
import '../models/todo.dart';

class EditCommand extends Command<void> {
  final TodoService service;

  @override
  final name = "edit";

  @override
  final description =
      'Edit task: edit <id> [text] [-p priority] [-s pending|in-progress|done]';

  EditCommand(this.service) {
    argParser
      ..addOption('priority', abbr: 'p', help: 'New priority for the task')
      ..addOption(
        'status',
        abbr: 's',
        help: 'New completion status (pending|in-progress|done)',
      );
  }

  @override
  void run() {
    final args = argResults!.rest;
    if (args.isEmpty) {
      usageException('Error: task ID is required.');
    }

    final id = int.tryParse(args[0]);
    if (id == null) {
      usageException('Error: invalid task ID "${args[0]}".');
    }

    final String? newTitle = args.length > 1
        ? args.skip(1).join(' ').trim()
        : null;

    final rawPriority = argResults!['priority'] as String?;
    int? priority;
    if (rawPriority != null) {
      priority = int.tryParse(rawPriority);
      if (priority == null) {
        usageException(
          'Error: priority must be a valid integer, got "$rawPriority".',
        );
      }
    }

    final String? rawStatus = argResults!['status'] as String?;
    TodoStatus? status;
    if (rawStatus != null) {
      status = TodoStatus.tryParse(rawStatus);
      if (status == null) {
        usageException(
          'Error: invalid status "$rawStatus". Allowed: pending, in-progress, done.',
        );
      }
    }

    if (newTitle == null && priority == null && status == null) {
      usageException('Error: provide new text, -p, or -s to update the task.');
    }

    final edited = service.edit(
      id,
      newTitle: newTitle,
      newPriority: priority,
      newStatus: status,
    );

    print(
      'Edited [#${edited.id}]: "${edited.title}" '
      '(priority: ${edited.priority}) (status: ${edited.status.label})',
    );
  }
}
