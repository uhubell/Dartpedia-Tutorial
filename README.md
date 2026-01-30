DARTPEDIA CLI

Dartpedia is a simple command-line application written in Dart that allows users to search and read Wikipedia articles from the terminal.

This project is intended as a demo/tutorial to demonstrate how to build a Dart CLI application with commands, logging, and error handling.

1. REQUIREMENTS

Dart SDK 3.0 or higher

Internet connection

2. Check Dart installation:

dart --version

3. PROJECT STRUCTURE
cli/
├── bin/
│   └── cli.dart
├── lib/
│   ├── cli.dart
│   └── src/
│       ├── logger.dart
│       └── commands/
│           ├── search.dart
│           └── get_article.dart
├── logs/
└── pubspec.yaml

4. USAGE

Search Wikipedia:

dart run bin/cli.dart search dart


Search with "I'm Feeling Lucky":

dart run bin/cli.dart search dart --im-feeling-lucky


Read an article by title:

dart run bin/cli.dart article cat

5. LOGGING

Log files are written to cli/logs

Log files are created only when warnings or errors occur

File name format:

YYYY_M_D_errors.txt

NOTES

This is an educational project, not a production tool

Wikipedia API may return valid results even for unusual search terms

Logging behavior is intentionally minimal

LICENSE

Free to use for learning and experimentation.