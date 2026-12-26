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

/// Writes the bridge of the plugin from `pigeons/feedback.dart`: the Dart
/// file in `lib/`, the Kotlin and the Swift files, without the comments
/// Pigeon writes in the native files, and with the list comparison of the
/// Dart file walking indexes instead of records and `// ignore_for_file: type=lint`
/// as its only `ignore` comment.
///
/// Run it from the folder of `fiber_app` with
/// `dart run tool/generate_bridge.dart` after the contract changes, and
/// `dart run tool/generate_bridge.dart --check` to fail when the files
/// differ from the contract.
library;

import 'dart:io';

import 'bridge/dart_ignores.dart';
import 'bridge/dart_records.dart';
import 'bridge/native_comments.dart';

const String _contract = 'pigeons/feedback.dart';

const String _dartOutput = 'lib/src/values/feedback/native/feedback_api.g.dart';

const List<String> _nativeOutputs = <String>[
  'android/src/main/kotlin/dev/fiber/fiber_app/FeedbackApi.g.kt',
  'ios/fiber_app/Sources/fiber_app/FeedbackApi.g.swift',
];

Future<void> main(List<String> arguments) async {
  final isCheck = arguments.contains('--check');
  final before = <String, String>{
    for (final path in <String>[_dartOutput, ..._nativeOutputs])
      path: File(path).existsSync() ? File(path).readAsStringSync() : '',
  };
  await _run(<String>['run', 'pigeon', '--input', _contract]);
  for (final path in _nativeOutputs) {
    final file = File(path);
    file.writeAsStringSync(withoutComments(file.readAsStringSync()));
  }
  final dart = File(_dartOutput);
  dart.writeAsStringSync(withOnlyTypeLintIgnore(withoutRecords(dart.readAsStringSync())));
  await _run(<String>['format', '--line-length', '120', _dartOutput]);
  final changed = <String>[
    for (final MapEntry(:key, :value) in before.entries)
      if (File(key).readAsStringSync() != value) key,
  ];
  if (!isCheck) {
    stdout.writeln('The bridge of $_contract is written.');
    return;
  }
  for (final MapEntry(:key, :value) in before.entries) {
    File(key).writeAsStringSync(value);
  }
  if (changed.isEmpty) {
    stdout.writeln('The bridge matches $_contract.');
    return;
  }
  stderr.writeln('The bridge differs from $_contract: ${changed.join(', ')}. Run dart run tool/generate_bridge.dart.');
  exitCode = 1;
}

/// Runs `dart` with [arguments], and exits with its code when it fails.
Future<void> _run(List<String> arguments) async {
  final result = await Process.run(Platform.resolvedExecutable, arguments);
  if (result.exitCode == 0) return;
  stderr
    ..write(result.stdout)
    ..write(result.stderr);
  exit(result.exitCode);
}
