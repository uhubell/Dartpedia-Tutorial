import 'dart:io';
import 'package:logging/logging.dart';

Logger initFileLogger(String name) {
  final logger = Logger(name);

  final logsDir = Directory('logs');
  if (!logsDir.existsSync()) {
    logsDir.createSync(recursive: true);
  }

  final now = DateTime.now();
  final fileName =
      '${now.year}_${now.month}_${now.day}_${name}.txt';
  final file = File('${logsDir.path}/$fileName');

  Logger.root.level = Level.ALL;
  Logger.root.onRecord.listen((record) {
    file.writeAsStringSync(
      '[${record.level.name}] ${record.time}: ${record.message}\n',
      mode: FileMode.append,
    );
  });

  return logger;
}
