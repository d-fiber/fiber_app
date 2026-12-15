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
import 'package:yaml/yaml.dart';

/// The `pubspec_overrides.yaml` a temporary project that depends on this
/// package by path needs, by file name: the overrides by path of this
/// package, such as a clone of `fiber_app_lints` not released yet, made
/// absolute. Empty when this package overrides nothing.
///
/// ```dart
/// final app = packageWith({'pubspec.yaml': pubspec, ...localOverrides()});
/// ```
Map<String, String> localOverrides() {
  final file = File('pubspec_overrides.yaml');
  if (!file.existsSync()) return const <String, String>{};
  final yaml = loadYaml(file.readAsStringSync());
  final overrides = yaml is YamlMap ? yaml['dependency_overrides'] : null;
  if (overrides is! YamlMap) return const <String, String>{};
  final text = StringBuffer('dependency_overrides:\n');
  for (final MapEntry(:key, :value) in overrides.entries) {
    final path = value is YamlMap ? value['path'] : null;
    if (path is! String) continue;
    text
      ..writeln('  $key:')
      ..writeln('    path: ${p.normalize(p.absolute(path))}');
  }
  return <String, String>{'pubspec_overrides.yaml': text.toString()};
}
