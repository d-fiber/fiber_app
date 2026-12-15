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

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/src/app/theme/mobile/fiber_icons.g.dart' as mobile;
import 'package:fiber_app/src/app/theme/mobile/theme_icon.dart';
import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../tool/icons/glyph_ink.dart';
import '../../../../tool/icons/glyph_sets.dart';

Future<List<int>> _bounds(WidgetTester tester, Widget icon) async {
  final boundary = GlobalKey();
  await tester.pumpWidget(
    Directionality(
      textDirection: TextDirection.ltr,
      child: Align(
        alignment: Alignment.topLeft,
        child: RepaintBoundary(
          key: boundary,
          child: SizedBox.square(
            dimension: GlyphInk.side * 3,
            child: Center(
              child: SizedBox.square(dimension: GlyphInk.side, child: icon),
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
  final rgba = pixels!.buffer.asUint8List();
  final width = (GlyphInk.side * 3).toInt();
  var left = width;
  var top = width;
  var right = -1;
  var bottom = -1;
  for (var y = 0; y < width; y++) {
    for (var x = 0; x < width; x++) {
      if (rgba[(y * width + x) * 4 + 3] < 128) continue;
      left = math.min(left, x);
      right = math.max(right, x);
      top = math.min(top, y);
      bottom = math.max(bottom, y);
    }
  }
  final c = width ~/ 2;
  return [c - left, right + 1 - c, c - top, bottom + 1 - c];
}

void main() {
  late GlyphSets sets;
  setUpAll(() => sets = GlyphSets.read());

  testWidgets('prints the ink of Cupertino glyphs', variant: TargetPlatformVariant.only(TargetPlatform.iOS), (
    tester,
  ) async {
    await tester.runAsync(sets.load);
    useMeasuringView(tester);
    final painter = TextPainter(
      textDirection: TextDirection.ltr,
      text: TextSpan(
        text: String.fromCharCode(CupertinoIcons.heart_fill.codePoint),
        style: const TextStyle(fontFamily: 'packages/cupertino_icons/CupertinoIcons', fontSize: 256, height: 1),
      ),
    )..layout();
    final metrics = painter.computeLineMetrics().single;
    debugPrint(
      'DIAG metrics ascent=${metrics.ascent} descent=${metrics.descent} height=${metrics.height} '
      'baseline=${metrics.baseline} size=${painter.size}',
    );
    final icons = mobile.FiberIcons.values;
    for (var index = 0; index < icons.length; index += 5) {
      final icon = icons[index] as ThemeIcon;
      final raw = await _bounds(
        tester,
        FiberIcon(icon, size: GlyphInk.side, color: const Color(0xFF000000), isScaleUsed: false),
      );
      final scaled = await _bounds(tester, FiberIcon(icon, size: GlyphInk.side, color: const Color(0xFF000000)));
      debugPrint('DIAG $index scale=${icon.ios.scale} raw=$raw scaled=$scaled');
    }
    expect(Uint8List(0), isEmpty);
  });
}
