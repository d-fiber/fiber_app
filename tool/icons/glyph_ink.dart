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

/// Measures how far the ink of a glyph reaches in its square, the way a
/// designer measures an icon: draw it in a square with a border, and grow
/// it until it touches the border.
library;

import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// The ink of a glyph drawn by an `Icon` in its square.
final class GlyphInk {
  /// The side of the square the glyph is measured in, in pixels.
  static const double side = 256;

  /// The opacity from which a pixel counts as ink, the middle of the
  /// smoothed edge of a stroke.
  static const int _inkAlpha = 128;

  /// How far the ink reaches from the center of the square, toward the edge
  /// it comes closest to, in pixels: half of [side] when it touches it.
  final double reach;

  /// The ink that reaches [reach] pixels from the center.
  const GlyphInk(this.reach);

  /// The scale that grows the glyph until its ink touches the edge of its
  /// square, rounded to two decimals.
  double get scale => (side / 2 / reach * 100).roundToDouble() / 100;

  /// Draws [icon] with an `Icon` of [side] pixels, [scale]d, in a canvas
  /// three times as wide around it so that no ink is cut, and finds its ink.
  ///
  /// Throws a [StateError] when the glyph has no ink: its font is not
  /// loaded, or it has no glyph at that code point.
  static Future<GlyphInk> measure(WidgetTester tester, Widget icon) async {
    final boundary = GlobalKey();
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Align(
          alignment: Alignment.topLeft,
          child: RepaintBoundary(
            key: boundary,
            child: SizedBox.square(
              dimension: side * 3,
              child: Center(
                child: SizedBox.square(dimension: side, child: icon),
              ),
            ),
          ),
        ),
      ),
    );
    final render = boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final pixels = await tester.runAsync(() async {
      final image = await render.toImage();
      final bytes = await image.toByteData();
      image.dispose();
      return bytes!;
    });
    return GlyphInk._of(pixels: pixels!, width: (side * 3).toInt());
  }

  /// The ink of the RGBA [pixels] of a square [width] pixels wide.
  factory GlyphInk._of({required ByteData pixels, required int width}) {
    final rgba = pixels.buffer.asUint8List(pixels.offsetInBytes, pixels.lengthInBytes);
    var left = width;
    var top = width;
    var right = -1;
    var bottom = -1;
    for (var y = 0; y < width; y++) {
      for (var x = 0; x < width; x++) {
        if (rgba[(y * width + x) * 4 + 3] < _inkAlpha) continue;
        left = math.min(left, x);
        right = math.max(right, x);
        top = math.min(top, y);
        bottom = math.max(bottom, y);
      }
    }
    if (right < 0) throw StateError('The glyph has no ink.');
    final center = width / 2;
    final reach = <double>[center - left, right + 1 - center, center - top, bottom + 1 - center].reduce(math.max);
    return GlyphInk(reach);
  }
}

/// A view as large as the canvas of [GlyphInk.measure], at one pixel per
/// logical pixel, for the time of a test.
void useMeasuringView(WidgetTester tester) {
  tester.view
    ..physicalSize = const ui.Size(GlyphInk.side * 3, GlyphInk.side * 3)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}
