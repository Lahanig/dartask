List<String> tokenize(String input) {
  final regex = RegExp(r'''"([^"]*)"|'([^']*)'|(\S+)''');
  return regex.allMatches(input).map((m) {
    return m.group(1) ?? m.group(2) ?? m.group(3)!;
  }).toList();
}
