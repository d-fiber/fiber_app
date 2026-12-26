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

/// Measures every glyph of the icon table and writes the catalogs
/// `FamilyIcons` of mobile, desktop and the web.
///
/// A designer gives each glyph its scale by drawing it in a square with a
/// border and growing it until it touches the border, so that glyphs of
/// different sets read at the same size. This does the same for every
/// glyph: it draws it with an `Icon` in the font of its set, finds the
/// pixels of its ink, and keeps the scale at which the ink reaches the
/// edge of the square. See `GlyphInk`.
///
/// Run it from `fiber/app` after a change to `icon_table.dart` or to the
/// version of an icon package:
///
/// ```sh
/// flutter test tool/icons/measure_icons_test.dart
/// ```
library;

import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'catalog_writer.dart';
import 'glyph_ink.dart';
import 'glyph_sets.dart';
import 'icon_table.dart';

void main() {
  testWidgets('measures every glyph and writes the catalogs', timeout: Timeout.none, (tester) async {
    final sets = GlyphSets.read();
    await tester.runAsync(sets.load);
    useMeasuringView(tester);
    final scales = <String, double>{};

    Future<MeasuredGlyph> measure(NamedGlyph glyph) async {
      final key = '${glyph.set.name}:${glyph.codePoint}';
      final scale = scales[key] ??= (await GlyphInk.measure(
        tester,
        Icon(glyph.data, size: GlyphInk.side, color: const Color(0xFF000000)),
      )).scale;
      return MeasuredGlyph(glyph: glyph, scale: scale);
    }

    final mobile = <CatalogIcon>[];
    final desktop = <CatalogIcon>[];
    final web = <CatalogIcon>[];
    for (final row in iconTable) {
      final apple = await measure(sets.named(set: GlyphSet.cupertino, name: row.cupertino));
      mobile.add(
        CatalogIcon(
          cupertino: row.cupertino,
          glyphs: [
            CatalogGlyph(system: 'android', glyph: await measure(sets.android(row))),
            CatalogGlyph(system: 'ios', glyph: apple),
          ],
        ),
      );
      final windows = sets.windows(row);
      final linux = row.linux;
      if (windows != null && linux != null) {
        desktop.add(
          CatalogIcon(
            cupertino: row.cupertino,
            glyphs: [
              CatalogGlyph(system: 'macos', glyph: apple),
              CatalogGlyph(system: 'windows', glyph: await measure(windows)),
              CatalogGlyph(
                system: 'linux',
                glyph: await measure(sets.named(set: GlyphSet.yaru, name: linux)),
              ),
            ],
          ),
        );
      }
      final lucide = row.web;
      if (lucide != null) {
        web.add(
          CatalogIcon(
            cupertino: row.cupertino,
            glyphs: [
              CatalogGlyph(
                system: 'glyph',
                glyph: await measure(sets.named(set: GlyphSet.lucide, name: lucide)),
              ),
            ],
          ),
        );
      }
    }

    final catalogs = <CatalogFamily, List<CatalogIcon>>{
      CatalogFamily.mobile: mobile,
      CatalogFamily.desktop: desktop,
      CatalogFamily.web: web,
    };
    for (final MapEntry(key: family, value: icons) in catalogs.entries) {
      File(family.path).writeAsStringSync(writeCatalog(family: family, icons: icons));
    }
    final format = await tester.runAsync(
      () => Process.run('dart', ['format', ...CatalogFamily.values.map((family) => family.path)]),
    );
    expect(format!.exitCode, 0, reason: '${format.stderr}');
    expect(mobile, hasLength(iconTable.length));
  });
}
