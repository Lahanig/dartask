import 'dart:io';

import 'package:args/command_runner.dart';

import '../services/todo_service.dart';

class ClearCommand extends Command<void> {
  final TodoService service;

  @override
  final name = "clear";

  @override
  final description = 'Clear tasks: clear [-d|--done] [-f|--force]';

  ClearCommand(this.service) {
    argParser
      ..addFlag(
        'done',
        abbr: 'd',
        negatable: false,
        help: 'Remove only completed tasks',
      )
      ..addFlag(
        'force',
        abbr: 'f',
        negatable: false,
        help: 'Clear all tasks without confirmation',
      );
  }

  @override
  void run() {
    final bool onlyDone = argResults!['done'] as bool;
    final bool force = argResults!['force'] as bool;

    if (onlyDone) {
      final int removed = service.clear(onlyDone: true);
      print('Cleared $removed completed task(s)');
      return;
    }

    if (!force) {
      stdout.write('Delete ALL tasks? [y/N]: ');
      final String? answer = stdin.readLineSync()?.trim().toLowerCase();
      if (answer != 'y' && answer != 'yes') {
        print("Aborted");
        return;
      }
    }

    final int removed = service.clear(onlyDone: false);
    print('Cleared $removed task(s)');
  }
}
