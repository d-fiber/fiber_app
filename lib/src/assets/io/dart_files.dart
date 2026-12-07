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

import 'package:path/path.dart' as p;

/// The Dart files under [folders] (`lib`, `test`) of the app at [project],
/// at any depth, the generated file [generated] aside, sorted by path
/// folder by folder. A missing folder is skipped.
List<File> dartFilesOf({
  required String project,
  required List<String> folders,
  required String generated,
}) {
  final skipped = p.normalize(p.join(project, generated));
  return [
    for (final folder in folders)
      for (final file in _dartFilesUnder(Directory(p.join(project, folder))))
        if (p.normalize(file.path) != skipped) file,
  ];
}

/// Every Dart file of the package at [project], the generated file
/// [generated] aside, sorted by path.
///
/// It covers `lib/`, `test/`, `integration_test/`, `bin/`, `tool/` and any
/// other folder, but the hidden ones (`.dart_tool`), `build/`, and the
/// folders that hold a package of their own (`example/` with its
/// `pubspec.yaml`), which have their own `Assets`.
List<File> packageDartFiles({
  required String project,
  required String generated,
}) {
  final skipped = p.normalize(p.join(project, generated));
  final files = <File>[];
  void visit({required Directory directory, required bool isRoot}) {
    final entries = directory.listSync(followLinks: false)
      ..sort((first, second) => first.path.compareTo(second.path));
    for (final entry in entries) {
      final base = p.basename(entry.path);
      switch (entry) {
        case File() when base.endsWith('.dart'):
          if (p.normalize(entry.path) != skipped) {
            files.add(entry);
          }
        case Directory()
            when !base.startsWith('.') &&
                !(isRoot && base == 'build') &&
                !File(p.join(entry.path, 'pubspec.yaml')).existsSync():
          visit(directory: entry, isRoot: false);
      }
    }
  }

  visit(directory: Directory(project), isRoot: true);
  return files;
}

/// The Dart files under [directory], at any depth, sorted by path, none
/// when it does not exist.
List<File> _dartFilesUnder(Directory directory) {
  if (!directory.existsSync()) return const [];
  return [
    for (final entity in directory.listSync(recursive: true))
      if (entity is File && entity.path.endsWith('.dart')) entity,
  ]..sort((first, second) => first.path.compareTo(second.path));
}
