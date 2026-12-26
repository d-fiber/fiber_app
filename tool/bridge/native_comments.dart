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

/// [source], a Kotlin or Swift file, without its comments: `//` to the end
/// of the line and `/* */`, nested ones included. Strings keep what they
/// hold, `"""` ones too, and the lines left empty collapse to one.
///
/// ```dart
/// withoutComments('/** The api. */\ninterface Api // host\n'); // 'interface Api\n'
/// ```
String withoutComments(String source) {
  final code = StringBuffer();
  var index = 0;
  while (index < source.length) {
    if (source.startsWith('//', index)) {
      index = _endOfLine(source: source, from: index);
    } else if (source.startsWith('/*', index)) {
      index = _endOfBlock(source: source, from: index);
    } else if (source.startsWith('"""', index)) {
      final end = source.indexOf('"""', index + 3);
      final stop = end < 0 ? source.length : end + 3;
      code.write(source.substring(index, stop));
      index = stop;
    } else if (source[index] == '"') {
      final stop = _endOfString(source: source, from: index);
      code.write(source.substring(index, stop));
      index = stop;
    } else {
      code.write(source[index]);
      index++;
    }
  }
  return _tidy(code.toString());
}

/// The index of the line break that ends the line comment at [from].
int _endOfLine({required String source, required int from}) {
  final end = source.indexOf('\n', from);
  return end < 0 ? source.length : end;
}

/// The index right after the block comment at [from], nested ones counted.
int _endOfBlock({required String source, required int from}) {
  var depth = 0;
  var index = from;
  while (index < source.length) {
    if (source.startsWith('/*', index)) {
      depth++;
      index += 2;
    } else if (source.startsWith('*/', index)) {
      depth--;
      index += 2;
      if (depth == 0) return index;
    } else {
      index++;
    }
  }
  return source.length;
}

/// The index right after the string of one line that opens at [from].
int _endOfString({required String source, required int from}) {
  var index = from + 1;
  while (index < source.length && source[index] != '"' && source[index] != '\n') {
    index += source[index] == r'\' ? 2 : 1;
  }
  return index + 1;
}

/// [code] without spaces at the end of its lines, without lines left
/// empty at its start, with one empty line at most in a row, and ending
/// with one line break.
String _tidy(String code) {
  final lines = <String>[];
  for (final line in code.split('\n').map((line) => line.trimRight())) {
    if (line.isEmpty && (lines.isEmpty || lines.last.isEmpty)) continue;
    lines.add(line);
  }
  while (lines.isNotEmpty && lines.last.isEmpty) {
    lines.removeLast();
  }
  return '${lines.join('\n')}\n';
}
