import 'package:dart_console/dart_console.dart';
import 'package:args/command_runner.dart';
import 'package:dartask/commands/add_command.dart';
import 'package:dartask/commands/print_command.dart';
import 'package:dartask/services/todo_service.dart';
import 'package:dartask/utils/tokenizer.dart';

void main(List<String> arguments) async {
  final service = TodoService();
  final runner = CommandRunner<void>('dt', 'CLI todo list')
    ..addCommand(AddCommand(service))
    ..addCommand(PrintCommand(service));

  if (arguments.isNotEmpty) {
    await _runSafe(runner, arguments);
    return;
  }

  final console = Console();

  console.clearScreen();
  console.resetCursorPosition();

  console.setForegroundColor(ConsoleColor.green);
  console.writeLine("Welcome to CLI!", TextAlignment.left);
  console.resetColorAttributes();

  while (true) {
    console.write('\$ ');
    final line = console.readLine(cancelOnBreak: true);
    if (line == null || line.trim() == 'exit') break;
    if (line.trim().isEmpty) continue;

    await _runSafe(runner, tokenize(line));
  }
}

Future<void> _runSafe(CommandRunner<void> runner, List<String> args) async {
  try {
    await runner.run(args);
  } on UsageException catch (e) {
    print(e.message);
  }
}
