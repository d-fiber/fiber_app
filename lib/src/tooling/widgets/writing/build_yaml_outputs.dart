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

import 'package:fiber_app/src/tooling/widgets/model/themed_widgets.dart';

/// [buildYaml], the `build.yaml` of fiber_app, with the outputs of the
/// builder `widgets` written from [widgetsFilePaths], so that the outputs it
/// declares never drift from the files the writer writes.
///
/// `dart run tool/build_yaml.dart` writes the file back; a test checks that
/// it is already up to date.
///
/// ```dart
/// File('build.yaml').writeAsStringSync(withWidgetsOutputs(File('build.yaml').readAsStringSync()));
/// ```
///
/// Throws a [FormatException] when [buildYaml] declares no builder
/// `widgets` with its `build_extensions` on one line.
String withWidgetsOutputs(String buildYaml) {
  final section = RegExp(
    r'^  widgets:\n(?:    .*\n)*?    build_extensions: .*$',
    multiLine: true,
  ).firstMatch(buildYaml);
  if (section == null) throw const FormatException('build.yaml declares no builder widgets with its build_extensions.');
  final outputs = [for (final path in widgetsFilePaths) '"gen/widgets/$path"'].join(', ');
  final block = section.group(0) ?? '';
  final updated = block.replaceFirst(
    RegExp(r'    build_extensions: .*$'),
    '    build_extensions: {"\$lib\$": [$outputs]}',
  );
  return buildYaml.replaceRange(section.start, section.end, updated);
}
