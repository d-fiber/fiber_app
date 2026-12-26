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

import 'dart:ui';

import 'package:fiber_app/mobile.dart';
import 'package:fiber_app/src/widgets/raw/control/parts/mark_painter.dart';
import 'package:flutter_test/flutter_test.dart';

const Size _size = Size(20, 20);

final class _Square extends ShapePath {
  const _Square();

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) => Path()..addRect(rect);

  @override
  void props(ParityProps props) {}
}

MarkPainter _painter({required Mark mark, double progress = 1, ShapePath? path}) =>
    MarkPainter(mark: mark, path: path, color: const Color(0xFF000000), strokeWidth: 2, progress: progress);

Future<int> _inkOf(MarkPainter painter) async {
  final recorder = PictureRecorder();
  painter.paint(Canvas(recorder), _size);
  final picture = recorder.endRecording();
  final image = picture.toImageSync(20, 20);
  final bytes = await image.toByteData();
  image.dispose();
  picture.dispose();
  var ink = 0;
  for (var index = 3; index < bytes!.lengthInBytes; index += 4) {
    if (bytes.getUint8(index) > 0) ink++;
  }
  return ink;
}

void main() {
  test('paints every kind of mark, part of it while it draws itself, and nothing before it starts', () async {
    // Arrange
    final full = <Mark, int>{};

    // Act
    for (final mark in Mark.values) {
      full[mark] = await _inkOf(_painter(mark: mark, path: const _Square()));
    }
    final half = await _inkOf(_painter(mark: Mark.check, progress: 0.5));
    final crossed = await _inkOf(_painter(mark: Mark.cross, progress: 0.3));
    final unstarted = await _inkOf(_painter(mark: Mark.dot, progress: 0));

    // Assert
    expect(full[Mark.none], 0);
    expect(full[Mark.custom], 400);
    for (final mark in <Mark>[Mark.check, Mark.dash, Mark.dot, Mark.cross]) {
      expect(full[mark], greaterThan(0), reason: '$mark');
    }
    expect(half, inExclusiveRange(0, full[Mark.check]!));
    expect(crossed, inExclusiveRange(0, full[Mark.cross]!));
    expect(unstarted, 0);
  });

  test('repaints when a value it paints changes', () {
    // Arrange
    final painter = _painter(mark: Mark.check);

    // Act
    final isSameRepainted = painter.shouldRepaint(_painter(mark: Mark.check));
    final isOtherRepainted = painter.shouldRepaint(_painter(mark: Mark.check, progress: 0.5));

    // Assert
    expect(isSameRepainted, isFalse);
    expect(isOtherRepainted, isTrue);
  });
}
