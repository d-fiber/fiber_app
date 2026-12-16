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

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../tool/icons/font_outlines.dart';
import '../../../tool/icons/glyph_ink.dart';
import '../../../tool/icons/glyph_sets.dart';
import '../../../tool/icons/outline_reach.dart';

const int _heartFill = 0xf443;

const int _docOnClipboardFill = 0xf633;

/// A glyph of each set, the Cupertino one aside, whose font lays its lines
/// out the same on every system.
const Map<GlyphSet, List<int>> _sample = <GlyphSet, List<int>>{
  GlyphSet.material: <int>[0xe047, 0xf04c5, 0xe1b9],
  GlyphSet.symbols: <int>[0xe5ca, 0xe87d],
  GlyphSet.fluentRegular: <int>[0xf295, 0xf639],
  GlyphSet.fluentFilled: <int>[0xf6b3],
  GlyphSet.yaru: <int>[0xe0a1, 0xe16e],
  GlyphSet.lucide: <int>[0xe4dd, 0xe851],
};

void main() {
  late GlyphSets sets;
  late FontOutlines cupertino;

  setUpAll(() {
    sets = GlyphSets.read();
    cupertino = FontOutlines.parse(sets.fontOf(GlyphSet.cupertino));
  });

  group('FontOutlines', () {
    test('reads the glyph, the advance and the box of the curves of a TrueType glyph', () {
      // Act
      final glyph = cupertino.glyphOf(_heartFill)!;
      final ink = cupertino.inkOf(glyph)!;

      // Assert
      expect(cupertino.unitsPerEm, 512);
      expect(glyph, 587);
      expect(cupertino.advanceOf(glyph), 426);
      expect(<double>[ink.left, ink.bottom, ink.right, ink.top], <double>[0, -5, 426, 389]);
    });

    test('reads the two vertical metrics and which one the font asks for', () {
      // Act
      final apple = cupertino.metricsOn(isApple: true);
      final elsewhere = cupertino.metricsOn(isApple: false);

      // Assert
      expect(cupertino.isUsingTypoMetrics, isTrue);
      expect(<int>[apple.ascent, apple.descent], <int>[454, 74]);
      expect(<int>[elsewhere.ascent, elsewhere.descent], <int>[448, 64]);
    });

    test('reads the box of the cubic curves of a CFF glyph', () {
      // Arrange
      final material = FontOutlines.parse(sets.fontOf(GlyphSet.material));

      // Act
      final square = material.inkOf(material.glyphOf(0xe047)!)!;
      final curved = material.inkOf(material.glyphOf(0xf04c5)!)!;

      // Assert
      expect(<double>[square.left, square.bottom, square.right, square.top], <double>[107, 107, 405, 405]);
      expect(curved.left, closeTo(53.31, 0.01));
      expect(<double>[curved.bottom, curved.right, curved.top], <double>[0, 448, 512]);
    });

    test('has no glyph for a code point the font does not draw', () {
      // Act
      final glyph = cupertino.glyphOf(0x41);

      // Assert
      expect(glyph, isNull);
    });
  });

  group('outlineReach', () {
    test('places a glyph lower on a system that follows the typographic metrics', () {
      // Act
      final apple = outlineReach(font: cupertino, codePoint: _docOnClipboardFill, side: 256, isApple: true);
      final elsewhere = outlineReach(font: cupertino, codePoint: _docOnClipboardFill, side: 256, isApple: false);

      // Assert
      expect(apple, 129);
      expect(elsewhere, 128);
    });

    test('refuses a code point the font does not draw', () {
      // Act
      double reach() => outlineReach(font: cupertino, codePoint: 0x41, side: 256, isApple: true);

      // Assert
      expect(reach, throwsStateError);
    });

    testWidgets('agrees within a pixel and a half with the ink an Icon draws, for every kind of font', (tester) async {
      // Arrange
      await tester.runAsync(sets.load);
      useMeasuringView(tester);
      final gaps = <String>[];

      // Act
      for (final MapEntry(key: set, value: codePoints) in _sample.entries) {
        final font = FontOutlines.parse(sets.fontOf(set));
        for (final codePoint in codePoints) {
          final reach = outlineReach(font: font, codePoint: codePoint, side: GlyphInk.side, isApple: false);
          final ink = await GlyphInk.measure(
            tester,
            Icon(set.glyph(codePoint), size: GlyphInk.side, color: const Color(0xFF000000)),
          );
          if ((ink.reach - reach).abs() > 1)
            gaps.add('${set.name} ${codePoint.toRadixString(16)}: $reach, ${ink.reach}');
        }
      }

      // Assert
      expect(gaps, isEmpty);
    });
  });
}
