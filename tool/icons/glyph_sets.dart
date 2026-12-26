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

/// The icon sets the catalogs draw from: where their fonts and their names
/// are on disk, so that a test can load the fonts and find each glyph.
///
/// Flutter tests draw every text in a test font, so a glyph shows as a box
/// until its real font is loaded. [GlyphSets.load] reads each font from the
/// package that ships it, as `.dart_tool/package_config.json` locates it,
/// and loads it under the name an `IconData` of the set asks for.
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'icon_table.dart';

/// One set of glyphs: its font and the names of its glyphs.
enum GlyphSet {
  /// The Material icons of Flutter, `Icons`.
  material(family: 'MaterialIcons', package: null, className: 'Icons'),

  /// The Material Symbols, `Symbols`, in their outlined style.
  symbols(family: 'MaterialSymbolsOutlined', package: 'material_symbols_icons', className: 'Symbols'),

  /// The Material Symbols in their rounded style, `Symbols` named with
  /// `_rounded`.
  symbolsRounded(family: 'MaterialSymbolsRounded', package: 'material_symbols_icons', className: 'Symbols'),

  /// The Cupertino icons of Flutter, `CupertinoIcons`.
  cupertino(family: 'CupertinoIcons', package: 'cupertino_icons', className: 'CupertinoIcons'),

  /// The regular Fluent UI System icons.
  fluentRegular(family: 'FluentSystemIcons-Regular', package: 'fluentui_system_icons', className: null),

  /// The filled Fluent UI System icons.
  fluentFilled(family: 'FluentSystemIcons-Filled', package: 'fluentui_system_icons', className: null),

  /// The Yaru icons, which `fiber_app` ships.
  yaru(family: 'YaruIcons', package: 'fiber_app', className: null),

  /// The Lucide icons, `LucideIcons`.
  lucide(family: 'lucide', package: 'flutter_lucide', className: 'LucideIcons');

  /// The font family of the glyphs, as an `IconData` names it.
  final String family;

  /// The package of the font, or null for a font of Flutter.
  final String? package;

  /// The class that names the glyphs in Dart, or null when the catalogs
  /// write their code points.
  final String? className;

  const GlyphSet({required this.family, required this.package, required this.className});

  /// The glyph at [codePoint] drawn black in a square [side] wide, as `Icon` draws it with the variations of
  /// `IconThemeData.fallback`.
  ///
  /// The measuring reads its code points at run time, where an `IconData` takes constants only, so that a release
  /// build keeps the glyphs an app names.
  Widget drawn({required int codePoint, required double side}) => SizedBox(
    width: side,
    height: side,
    child: Center(
      child: RichText(
        overflow: TextOverflow.visible,
        textDirection: TextDirection.ltr,
        text: TextSpan(
          text: String.fromCharCode(codePoint),
          style: TextStyle(
            fontVariations: const <FontVariation>[
              FontVariation('FILL', 0),
              FontVariation('wght', 400),
              FontVariation('GRAD', 0),
              FontVariation('opsz', 48),
            ],
            inherit: false,
            color: const Color(0xFF000000),
            fontSize: side,
            fontFamily: family,
            package: package,
            height: 1,
            leadingDistribution: TextLeadingDistribution.even,
          ),
        ),
      ),
    ),
  );

  /// The set [data] draws from.
  static GlyphSet of(IconData data) =>
      values.firstWhere((set) => set.family == data.fontFamily && set.package == data.fontPackage);
}

/// A glyph of a set, with its name in the set.
final class NamedGlyph {
  /// The set of the glyph.
  final GlyphSet set;

  /// The name of the glyph, such as `add_circle_24_regular`.
  final String name;

  /// The code point of the glyph in the font of [set].
  final int codePoint;

  /// The glyph [name] of [set], at [codePoint].
  const NamedGlyph({required this.set, required this.name, required this.codePoint});
}

/// The glyphs of every set, by name, read from the packages that ship them.
final class GlyphSets {
  /// The folder of each package the sets come from, by package name.
  final Map<String, Directory> _packages;

  /// The folder of the Flutter SDK.
  final Directory _flutterRoot;

  /// The code point of each glyph of each set, by its name.
  final Map<GlyphSet, Map<String, int>> _codePoints = <GlyphSet, Map<String, int>>{};

  GlyphSets._({required this._packages, required this._flutterRoot});

  /// The sets of the packages `fiber_app` depends on, from the folder of
  /// `fiber_app`.
  factory GlyphSets.read() {
    final config = jsonDecode(File('.dart_tool/package_config.json').readAsStringSync()) as Map<String, Object?>;
    final packages = <String, Directory>{};
    final base = Directory('.dart_tool').absolute.uri;
    for (final entry in config['packages']! as List<Object?>) {
      final package = entry! as Map<String, Object?>;
      packages[package['name']! as String] = Directory.fromUri(base.resolve(package['rootUri']! as String));
    }
    final flutter = packages['flutter']!;
    final sets = GlyphSets._(packages: packages, flutterRoot: flutter.parent.parent);
    sets._readNames();
    return sets;
  }

  /// The glyph named [name] in [set], such as `Icons.add_circle` in
  /// [GlyphSet.material].
  ///
  /// Throws a [StateError] when the set has no glyph of that name.
  NamedGlyph named({required GlyphSet set, required String name}) {
    final codePoint = _codePoints[set]![name];
    if (codePoint == null) throw StateError('${set.name} has no glyph named $name.');
    return NamedGlyph(set: set, name: name, codePoint: codePoint);
  }

  /// The glyph of Android of [row], in [GlyphSet.material] or
  /// [GlyphSet.symbols].
  NamedGlyph android(IconRow row) {
    final parts = row.android.split('.');
    final set = switch (parts.first) {
      'Symbols' when parts.last.endsWith('_rounded') => GlyphSet.symbolsRounded,
      'Symbols' => GlyphSet.symbols,
      _ => GlyphSet.material,
    };
    return named(set: set, name: parts.last);
  }

  /// The glyph of Windows of [row], regular or filled, or null.
  NamedGlyph? windows(IconRow row) {
    final name = row.windows;
    if (name == null) return null;
    return named(set: name.endsWith('_filled') ? GlyphSet.fluentFilled : GlyphSet.fluentRegular, name: name);
  }

  /// Loads the font of every set into the engine, so that the glyphs draw
  /// as they do in an app.
  /// The bytes of the font file of [set].
  Uint8List fontOf(GlyphSet set) => _fontFile(set).readAsBytesSync();

  Future<void> load() async {
    for (final set in GlyphSet.values) {
      final bytes = _fontFile(set).readAsBytesSync();
      final package = set.package;
      final family = package == null ? set.family : 'packages/$package/${set.family}';
      await (FontLoader(family)..addFont(Future<ByteData>.value(ByteData.sublistView(bytes)))).load();
    }
  }

  File _fontFile(GlyphSet set) => switch (set) {
    GlyphSet.material => File('${_flutterRoot.path}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf'),
    GlyphSet.symbols => File('${_package('material_symbols_icons')}/lib/fonts/MaterialSymbolsOutlined.ttf'),
    GlyphSet.symbolsRounded => File('${_package('material_symbols_icons')}/lib/fonts/MaterialSymbolsRounded.ttf'),
    GlyphSet.cupertino => File('${_package('cupertino_icons')}/assets/CupertinoIcons.ttf'),
    GlyphSet.fluentRegular => File('${_package('fluentui_system_icons')}/lib/fonts/FluentSystemIcons-Regular.ttf'),
    GlyphSet.fluentFilled => File('${_package('fluentui_system_icons')}/lib/fonts/FluentSystemIcons-Filled.ttf'),
    GlyphSet.yaru => File('fonts/yaru/yaru_icons.otf'),
    GlyphSet.lucide => File('${_package('flutter_lucide')}/lib/fonts/lucide.ttf'),
  };

  String _package(String name) => _packages[name]!.path;

  void _readNames() {
    final flutter = _packages['flutter']!.path;
    _codePoints[GlyphSet.material] = _declared(File('$flutter/lib/src/material/icons.dart'));
    final symbols = _declared(File('${_package('material_symbols_icons')}/lib/symbols.dart'));
    _codePoints[GlyphSet.symbols] = symbols;
    _codePoints[GlyphSet.symbolsRounded] = symbols;
    _codePoints[GlyphSet.cupertino] = _declared(File('$flutter/lib/src/cupertino/icons.dart'));
    final fluent = _declared(File('${_package('fluentui_system_icons')}/lib/src/fluent_icons.dart'));
    _codePoints[GlyphSet.fluentRegular] = fluent;
    _codePoints[GlyphSet.fluentFilled] = fluent;
    _codePoints[GlyphSet.lucide] = _declared(File('${_package('flutter_lucide')}/lib/src/flutter_lucide.dart'));
    _codePoints[GlyphSet.yaru] = <String, int>{for (final glyph in yaruGlyphs) glyph.name: glyph.codePoint};
  }

  /// The code point of every `static const IconData` of [source], by name.
  static Map<String, int> _declared(File source) {
    final declaration = RegExp(r'static const IconData (\w+)\s*=\s*IconData\(\s*(0x[0-9a-fA-F]+|\d+)');
    return <String, int>{
      for (final match in declaration.allMatches(source.readAsStringSync()))
        match.group(1)!: int.parse(match.group(2)!),
    };
  }
}
