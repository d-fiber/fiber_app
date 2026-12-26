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

import 'package:fiber_app_lints/strings.dart';
import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

/// The library through which the package of the generated file [output]
/// sees `format`, read from the `dependencies` of the closest
/// `pubspec.yaml` above it.
///
/// A file outside a package, or a pubspec that cannot be read, gives
/// [FormatLibrary.none], so the generated file still compiles.
///
/// ```dart
/// await formatLibraryFor('lib/gen/app/strings.g.dart'); // FormatLibrary.fiberApp in an app
/// ```
Future<FormatLibrary> formatLibraryFor(String output) async {
  final pubspec = _pubspecAbove(p.dirname(p.absolute(output)));
  if (pubspec == null) return FormatLibrary.none;
  try {
    final yaml = loadYaml(await pubspec.readAsString());
    if (yaml is! YamlMap) return FormatLibrary.none;
    final dependencies = yaml['dependencies'];
    if (dependencies is! YamlMap) return FormatLibrary.none;
    return FormatLibrary.ofDependencies(dependencies.keys.whereType<String>());
  } on FileSystemException {
    return FormatLibrary.none;
  } on YamlException {
    return FormatLibrary.none;
  }
}

/// The `pubspec.yaml` of [folder] or of the closest folder above it,
/// `null` when none has one.
File? _pubspecAbove(String folder) {
  final pubspec = File(p.join(folder, 'pubspec.yaml'));
  if (pubspec.existsSync()) return pubspec;
  final parent = p.dirname(folder);
  return parent == folder ? null : _pubspecAbove(parent);
}
