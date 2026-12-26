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

import 'package:fiber_app/src/tooling/commands/strings/errors/command_failure.dart';
import 'package:fiber_app/src/tooling/commands/strings/options/string_options.dart';
import 'package:fiber_app/src/tooling/shared/files/project_path.dart';
import 'package:fiber_app_lints/strings.dart';
import 'package:path/path.dart' as p;

/// The Dart code of the package a command runs in, which uses the strings:
/// its `lib` folder, and its `test` folder with `--include-test`.
final class PackageCode {
  /// The package, as the command reaches it.
  final String _project;

  /// The folders read, from the root of the package.
  final List<String> _folders;

  /// The generated file, left aside since it names every string.
  final String _generatedFile;

  const PackageCode._({required this._project, required this._folders, required this._generatedFile});

  /// The code of the package at [project], as [options] select it.
  ///
  /// Throws a [MissingLibFolder] when [project] has no `lib`: the command
  /// does not run from the root of a package, and would find every string
  /// unused.
  factory PackageCode.of({required String project, required StringOptions options}) {
    if (!Directory(pathInProject(project: project, path: _libFolder)).existsSync()) {
      throw MissingLibFolder(p.normalize(p.absolute(project)));
    }
    return PackageCode._(
      project: project,
      folders: [_libFolder, if (options.isIncludingTests) _testFolder],
      generatedFile: options.output,
    );
  }

  /// The keys of the strings of [table] this code never reaches, in the
  /// order of the table.
  Future<List<StringKey>> unusedStringsOf(StringTable table) async {
    final usages = StringUsages();
    await usages.addFolders(project: _project, folders: _folders, generated: _generatedFile);
    return usages.unusedIn(table);
  }
}

/// The folder of the code of a package.
const String _libFolder = 'lib';

/// The folder of the tests of a package.
const String _testFolder = 'test';
