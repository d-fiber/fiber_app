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

import 'dart:typed_data';
import 'dart:ui';

/// The outline written in [data], the `d` attribute of an SVG path.
///
/// It reads the commands M, L, H, V, C, S, Q, T, A and Z, in capitals for
/// absolute points and in small letters for relative ones; a command left
/// out repeats the one before. Anything it cannot read ends the outline
/// there.
Path parseSvgPath(String data) {
  final reader = _SvgPathReader(data);
  final path = Path();
  var current = Offset.zero;
  var start = Offset.zero;
  var lastControl = Offset.zero;
  var lastCommand = '';
  var command = '';
  while (true) {
    final next = reader.readCommand();
    if (next != null) {
      command = next;
    } else if (!reader.isNumberNext) {
      break;
    } else if (command == 'M') {
      command = 'L';
    } else if (command == 'm') {
      command = 'l';
    }
    if (command.isEmpty) break;
    final isRelative = command == command.toLowerCase();
    final base = isRelative ? current : Offset.zero;
    final upper = command.toUpperCase();
    final values = reader.readNumbers(_arguments[upper] ?? 0);
    if (values == null) break;
    switch (upper) {
      case 'M':
        current = base + Offset(values[0], values[1]);
        start = current;
        path.moveTo(current.dx, current.dy);
      case 'L':
        current = base + Offset(values[0], values[1]);
        path.lineTo(current.dx, current.dy);
      case 'H':
        current = Offset((isRelative ? current.dx : 0) + values[0], current.dy);
        path.lineTo(current.dx, current.dy);
      case 'V':
        current = Offset(current.dx, (isRelative ? current.dy : 0) + values[0]);
        path.lineTo(current.dx, current.dy);
      case 'C':
        final first = base + Offset(values[0], values[1]);
        lastControl = base + Offset(values[2], values[3]);
        current = base + Offset(values[4], values[5]);
        path.cubicTo(first.dx, first.dy, lastControl.dx, lastControl.dy, current.dx, current.dy);
      case 'S':
        final first = 'CcSs'.contains(lastCommand) ? current * 2 - lastControl : current;
        lastControl = base + Offset(values[0], values[1]);
        current = base + Offset(values[2], values[3]);
        path.cubicTo(first.dx, first.dy, lastControl.dx, lastControl.dy, current.dx, current.dy);
      case 'Q':
        lastControl = base + Offset(values[0], values[1]);
        current = base + Offset(values[2], values[3]);
        path.quadraticBezierTo(lastControl.dx, lastControl.dy, current.dx, current.dy);
      case 'T':
        lastControl = 'QqTt'.contains(lastCommand) ? current * 2 - lastControl : current;
        current = base + Offset(values[0], values[1]);
        path.quadraticBezierTo(lastControl.dx, lastControl.dy, current.dx, current.dy);
      case 'A':
        current = base + Offset(values[5], values[6]);
        path.arcToPoint(
          current,
          radius: Radius.elliptical(values[0].abs(), values[1].abs()),
          rotation: values[2],
          largeArc: values[3] != 0,
          clockwise: values[4] != 0,
        );
      case 'Z':
        path.close();
        current = start;
    }
    lastCommand = command;
    if (upper == 'Z') command = '';
  }
  return path;
}

const Map<String, int> _arguments = <String, int>{
  'M': 2,
  'L': 2,
  'H': 1,
  'V': 1,
  'C': 6,
  'S': 4,
  'Q': 4,
  'T': 2,
  'A': 7,
  'Z': 0,
};

/// Reads the commands and the numbers of the `d` attribute of an SVG path.
final class _SvgPathReader {
  static final RegExp _number = RegExp(r'[-+]?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?');
  final String data;
  int _index = 0;

  _SvgPathReader(this.data);

  /// Whether a number comes next.
  bool get isNumberNext {
    _skipSeparators();
    return _number.matchAsPrefix(data, _index) != null;
  }

  /// The command letter that comes next, or null when a number or the end
  /// comes next.
  String? readCommand() {
    _skipSeparators();
    if (_index >= data.length) return null;
    final letter = data[_index];
    if (!_arguments.containsKey(letter.toUpperCase())) return null;
    _index++;
    return letter;
  }

  /// The next [count] numbers, or null when there are fewer.
  List<double>? readNumbers(int count) {
    final numbers = <double>[];
    for (var index = 0; index < count; index++) {
      _skipSeparators();
      final match = _number.matchAsPrefix(data, _index);
      if (match == null) return null;
      _index = match.end;
      numbers.add(double.parse(match.group(0) ?? '0'));
    }
    return numbers;
  }

  void _skipSeparators() {
    while (_index < data.length && ' ,\t\n\r'.contains(data[_index])) {
      _index++;
    }
  }
}

/// [path] scaled from [viewBox], or from its own bounds when null, to fill
/// [rect].
Path fitPath({required Path path, required Rect rect, Rect? viewBox}) {
  final from = viewBox ?? path.getBounds();
  if (from.width <= 0 || from.height <= 0) return path.shift(rect.topLeft - from.topLeft);
  final scaleX = rect.width / from.width;
  final scaleY = rect.height / from.height;
  final matrix = Float64List(16)
    ..[0] = scaleX
    ..[5] = scaleY
    ..[10] = 1
    ..[15] = 1
    ..[12] = rect.left - from.left * scaleX
    ..[13] = rect.top - from.top * scaleY;
  return path.transform(matrix);
}
