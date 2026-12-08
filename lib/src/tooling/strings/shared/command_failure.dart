// Copyright (C) 2026 Fiber
//
// All rights reserved. This script, including its code and logic, is the
// exclusive property of Fiber. Redistribution, reproduction,
// or modification of any part of this script is strictly prohibited
// without prior written permission from Fiber.
//
// Conditions of use:
// - The code may not be copied, duplicated, or used, in whole or in part,
//   for any purpose without explicit authorization.
// - Redistribution of this code, with or without modification, is not
//   permitted unless expressly agreed upon by Fiber.
// - The name "Fiber" and any associated branding, logos, or
//   trademarks may not be used to endorse or promote derived products
//   or services without prior written approval.
//
// Disclaimer:
// THIS SCRIPT AND ITS CODE ARE PROVIDED "AS IS" WITHOUT WARRANTY OF ANY KIND,
// EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE, OR NON-INFRINGEMENT. IN NO EVENT SHALL
// Fiber BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
// EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING BUT NOT LIMITED TO LOSS OF USE,
// DATA, PROFITS, OR BUSINESS INTERRUPTION) ARISING OUT OF OR RELATED TO THE USE
// OR INABILITY TO USE THIS SCRIPT, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
//
// Unauthorized copying or reproduction of this script, in whole or in part,
// is a violation of applicable intellectual property laws and will result
// in legal action.

import 'dart:io';

import 'package:fiber_app/src/tooling/strings/options/command_line_exception.dart';
import 'package:fiber_app/src/tooling/strings/shared/command_exit.dart';
import 'package:fiber_app_lints/strings.dart';

/// Why a command of `strings` stops before doing its work, with what it
/// tells the user and the exit code a script reads.
///
/// Throw it from any step of a command: the command prints it and sets the
/// exit code.
sealed class CommandFailure implements Exception {
  const CommandFailure();

  /// The exit code of the process.
  CommandExit get exit;

  /// The lines written on stderr, which say what is wrong and how to fix it.
  List<String> get lines;

  /// Writes [lines] on stderr and sets the exit code to [exit].
  void report() {
    lines.forEach(stderr.writeln);
    exitCode = exit.code;
  }
}

/// A command line the command cannot run, reported with the usage line.
final class WrongCommandLine extends CommandFailure {
  /// What is wrong in the command line.
  final CommandLineException mistake;

  /// The usage line of the command.
  final String usage;

  /// The failure of a command line refused for [mistake], whose command
  /// shows [usage].
  const WrongCommandLine({required this.mistake, required this.usage});

  @override
  CommandExit get exit => CommandExit.usage;

  @override
  List<String> get lines => [mistake.message, usage];
}

/// A CSV file that cannot be read: missing, a folder, or not allowed.
final class UnreadableCsvFile extends CommandFailure {
  /// The CSV file, as the command line gives it.
  final String path;

  /// What the file system answered.
  final String reason;

  /// The failure of reading the file at [path], for [reason].
  const UnreadableCsvFile({required this.path, required this.reason});

  @override
  CommandExit get exit => CommandExit.noInput;

  @override
  List<String> get lines => ['Cannot read $path: $reason'];
}

/// The CSV file of an app still at `lib/src/common/strings.csv`, where apps
/// kept it before `lib/src/common/strings/strings.csv`.
///
/// It is not read: a command that went on would write the getters from a
/// file the lints of the app no longer look at. The message names the
/// `git mv` that moves it and keeps its history.
final class CsvAtFormerPlace extends CommandFailure {
  /// The CSV file at the former place, as the command reaches it.
  final String path;

  /// The failure of the CSV file at [path].
  const CsvAtFormerPlace(this.path);

  @override
  CommandExit get exit => CommandExit.noInput;

  @override
  List<String> get lines => [
    if (path == StringsLocation.formerPath)
      StringsLocation.formerMessage
    else
      '$path: ${StringsLocation.formerMessage}',
  ];
}

/// A CSV file read but wrong: broken quoting, a bad header, an id twice in
/// a group, or a text that is not UTF-8.
final class MistakeInCsvFile extends CommandFailure {
  /// The CSV file, as the command line gives it.
  final String path;

  /// What is wrong, with the line to fix.
  final FormatException mistake;

  /// The failure of the file at [path], refused for [mistake].
  const MistakeInCsvFile({required this.path, required this.mistake});

  @override
  CommandExit get exit => CommandExit.dataError;

  @override
  List<String> get lines => ['$path: ${mistake.message}'];
}

/// A command that reads the code of the package, run from a folder
/// without `lib`.
///
/// It would find no code, and so call every string unused: `clean` would
/// then empty the CSV file.
final class MissingLibFolder extends CommandFailure {
  /// The folder the command runs from.
  final String folder;
  static const String _advice =
      'run the command from the root of the package that uses the strings.';

  /// The failure of a command run from [folder].
  const MissingLibFolder(this.folder);

  @override
  CommandExit get exit => CommandExit.noInput;

  @override
  List<String> get lines => ['No lib folder in $folder: $_advice'];
}
