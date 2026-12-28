import 'dart:io';

import 'package:dart_console/dart_console.dart';
import 'package:args/command_runner.dart';
import 'package:dartask/commands/add_command.dart';
import 'package:dartask/commands/list_command.dart';
import 'package:dartask/commands/remove_command.dart';
import 'package:dartask/commands/edit_command.dart';
import 'package:dartask/services/todo_service.dart';
import 'package:dartask/utils/tokenizer.dart';

Future<void> main(List<String> arguments) async {
  final service = TodoService();
  final runner = CommandRunner<void>('dt', 'dartask')
    ..addCommand(AddCommand(service))
    ..addCommand(RemoveCommand(service))
    ..addCommand(ListCommand(service))
    ..addCommand(EditCommand(service));

  runner.argParser.addFlag(
    "interactive",
    abbr: 'i',
    negatable: false,
    help: 'Run in interactive REPL mode after executing the command.',
  );

  try {
    final results = runner.parse(arguments);
    final forceInteractive = results['interactive'] as bool;
    final hasCommand = results.command != null;

    if (hasCommand) {
      await _runSafe(runner, arguments);
      if (!forceInteractive) return;
    }

    final console = Console();

    if (!hasCommand) {
      console.clearScreen();
      console.resetCursorPosition();
    }

    console.setForegroundColor(ConsoleColor.green);
    console.writeLine("Welcome to CLI!", TextAlignment.left);
    console.resetColorAttributes();

    while (true) {
      console.write('[dartask]\$ ');
      final line = console.readLine(cancelOnBreak: true);
      if (line == null || line.trim() == 'exit') break;
      if (line.trim().isEmpty) continue;

      await _runSafe(runner, tokenize(line));
    }
  } on UsageException catch (e) {
    print(e.message);
    exitCode = 64;
  }
}

Future<void> _runSafe(CommandRunner<void> runner, List<String> args) async {
  try {
    await runner.run(args);
  } on UsageException catch (e) {
    print(e.message);
  } on StateError catch (e) {
    print(e.message);
  }
}
