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

import 'package:yaml/yaml.dart';

/// [yaml] with [lines] added as the last item of [list], one of its block
/// lists, right after the line of its last item, at the indentation of its
/// items, in the line endings of [yaml].
///
/// [lines] are the lines of the item without indentation, the first one
/// starting with `- `. Writing them as text keeps the comment that may end
/// the last item, which a structured edit of a nested list cannot step
/// over.
///
/// Returns `null` when [list] is empty or written as a flow list
/// (`[a, b]`), which the caller edits another way.
String? appendToBlockList({
  required String yaml,
  required YamlList list,
  required List<String> lines,
}) {
  if (list.style != CollectionStyle.BLOCK || list.nodes.isEmpty) return null;
  final first = list.nodes.first.span.start;
  final dash = yaml.lastIndexOf('-', first.offset);
  final lineStart = yaml.lastIndexOf('\n', dash) + 1;
  final indent = yaml.substring(lineStart, dash);
  if (indent.trim().isNotEmpty) return null;
  var lastEnd = list.nodes.last.span.end.offset;
  while (lastEnd > 0 && ' \t\r\n'.contains(yaml[lastEnd - 1])) {
    lastEnd--;
  }
  final newlineAfter = yaml.indexOf('\n', lastEnd);
  final newline = yaml.contains('\r\n') ? '\r\n' : '\n';
  final item = [for (final line in lines) '$indent$line$newline'].join();
  if (newlineAfter == -1) return '$yaml$newline$item';
  return yaml.replaceRange(newlineAfter + 1, newlineAfter + 1, item);
}

/// [text] as a YAML scalar: as it is when YAML reads it back as the same
/// text, else between single quotes.
///
/// ```dart
/// yamlScalar('assets/fonts/Inter-Bold.ttf'); // assets/fonts/Inter-Bold.ttf
/// yamlScalar('Inter[wght].ttf'); // 'Inter[wght].ttf'
/// ```
String yamlScalar(String text) =>
    loadYaml(text) == text &&
        RegExp(r'^[A-Za-z0-9_./][A-Za-z0-9_./ \-]*$').hasMatch(text) &&
        !text.endsWith(' ')
    ? text
    : "'${text.replaceAll("'", "''")}'";
