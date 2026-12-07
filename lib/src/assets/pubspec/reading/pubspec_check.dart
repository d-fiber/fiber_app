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

import 'package:fiber_app_lints/assets.dart';
import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

/// Checks that the pubspec [yaml] of the app at [project] can be read and
/// edited safely.
///
/// Throws an [InvalidPubspec] when it is not valid YAML, when its top is
/// not a map, when `flutter:` is not a map, when `flutter: assets:`,
/// `flutter: fonts:` or `flutter: shaders:` is not a list, when an asset
/// entry is neither a path nor a map with a `path`, or when the
/// `fiber_app: assets:` settings are malformed. Throws a [FolderDeclaredAsFile] when an
/// entry names a folder of the app without its trailing `/`.
void checkPubspec({required String yaml, required String project}) {
  final flutter = switch (_documentOf(yaml)) {
    final Map<Object?, Object?> document => document['flutter'],
    _ => throw const InvalidPubspec('does not hold a map at its top'),
  };
  jsonModelsOf(yaml);
  switch (flutter) {
    case null:
      return;
    case final Map<Object?, Object?> flutter:
      _checkList(section: 'fonts', value: flutter['fonts']);
      _checkList(section: 'shaders', value: flutter['shaders']);
      _checkAssets(assets: flutter['assets'], project: project);
    default:
      throw const InvalidPubspec('has a flutter: entry that is not a map');
  }
}

/// The document of [yaml].
///
/// Throws an [InvalidPubspec] when [yaml] is not valid YAML.
Object? _documentOf(String yaml) {
  try {
    return loadYaml(yaml);
  } on YamlException catch (error) {
    throw InvalidPubspec(
      'is not valid YAML (line ${(error.span?.start.line ?? 0) + 1}: '
      '${error.message})',
    );
  }
}

/// Throws an [InvalidPubspec] when [value], the value of
/// `flutter: <section>:`, is there and is not a list.
void _checkList({required String section, required Object? value}) {
  if (value != null && value is! List<Object?>) {
    throw InvalidPubspec('has a flutter: $section: entry that is not a list');
  }
}

/// Checks [assets], the value of `flutter: assets:`, in the app at
/// [project].
void _checkAssets({required Object? assets, required String project}) {
  switch (assets) {
    case null:
      return;
    case final List<Object?> entries:
      for (final entry in entries) {
        _checkEntry(entry: entry, project: project);
      }
    default:
      throw const InvalidPubspec(
        'has a flutter: assets: entry that is not a list',
      );
  }
}

/// Checks one [entry] of `flutter: assets:` in the app at [project].
void _checkEntry({required Object? entry, required String project}) {
  final path = switch (entry) {
    final String path => path,
    {'path': final String path} => path,
    _ => throw InvalidPubspec(
      'has an asset entry, $entry, that is neither a path nor a map with a '
      'path',
    ),
  };
  if (!path.endsWith('/') &&
      FileSystemEntity.isDirectorySync(p.join(project, path))) {
    throw FolderDeclaredAsFile(path);
  }
}
