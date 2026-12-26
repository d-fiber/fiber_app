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

/// Writes the catalogs `FamilyIcons` of mobile, desktop and the web from the
/// measured glyphs of the icon table.
library;

import 'glyph_sets.dart';

/// A glyph with the scale it was measured at.
final class MeasuredGlyph {
  /// The glyph.
  final NamedGlyph glyph;

  /// The scale that grows it until its ink touches the edge of its square.
  final double scale;

  /// [glyph], to be grown by [scale].
  const MeasuredGlyph({required this.glyph, required this.scale});

  /// The `IconGlyph` of this glyph, as Dart code.
  String get code {
    final data = switch (glyph.set.className) {
      final String className => '$className.${glyph.name}',
      null => 'IconData(0x${glyph.codePoint.toRadixString(16)}, fontFamily: ${_constantOf(glyph.set)})',
    };
    return 'IconGlyph($data, scale: $scale)';
  }

  static String _constantOf(GlyphSet set) => switch (set) {
    GlyphSet.fluentRegular => '_fluentRegular, fontPackage: _fluent',
    GlyphSet.fluentFilled => '_fluentFilled, fontPackage: _fluent',
    GlyphSet.yaru => '_yaru, fontPackage: _fiberApp',
    _ => throw StateError('${set.name} is named by its class.'),
  };
}

/// One icon of a catalog, with its glyphs.
final class CatalogIcon {
  /// The name of the glyph in `CupertinoIcons`, such as `add_circled`.
  final String cupertino;

  /// The glyph of each system of the family, by the name of its parameter
  /// in `MobileValue` or `DesktopValue`, such as `android` and `ios`.
  final List<CatalogGlyph> glyphs;

  /// The icon [cupertino] drawn with [glyphs].
  const CatalogIcon({required this.cupertino, required this.glyphs});

  /// The name of the icon in Dart, in camel case, such as `addCircled`.
  String get name {
    final words = cupertino.split('_');
    return words.first + words.skip(1).map((word) => word[0].toUpperCase() + word.substring(1)).join();
  }
}

/// The glyph of one system of an icon of a catalog.
final class CatalogGlyph {
  /// The parameter of `MobileValue` or `DesktopValue` the glyph goes to,
  /// such as `ios`.
  final String system;

  /// The glyph and its scale.
  final MeasuredGlyph glyph;

  /// [glyph] for [system].
  const CatalogGlyph({required this.system, required this.glyph});
}

/// The family a catalog is written for.
enum CatalogFamily {
  /// Android and iOS.
  mobile(systems: 'Android and iOS', app: 'an Android or iOS app'),

  /// macOS, Windows and Linux.
  desktop(systems: 'macOS, Windows and Linux', app: 'a macOS, Windows or Linux app'),

  /// The browsers.
  web(systems: 'every browser', app: 'a web app');

  /// The systems of the family, in a sentence.
  final String systems;

  /// An app of the family, in a sentence.
  final String app;

  const CatalogFamily({required this.systems, required this.app});

  /// The path of the catalog, from the folder of `fiber_app`.
  String get path => 'lib/src/theme/families/$name/family_icons.g.dart';

  /// The type of an icon of the catalog: the glyph of each system in a
  /// `MobileValue` or a `DesktopValue`, or the one glyph of the web.
  String get iconType => switch (this) {
    CatalogFamily.mobile => 'MobileValue<IconGlyph>',
    CatalogFamily.desktop => 'DesktopValue<IconGlyph>',
    CatalogFamily.web => 'IconGlyph',
  };
}

/// The source of the catalog of [family], with [icons].
String writeCatalog({required CatalogFamily family, required List<CatalogIcon> icons}) {
  final buffer = StringBuffer()
    ..writeln('// GENERATED CODE - DO NOT MODIFY BY HAND')
    ..writeln('// ignore_for_file: type=lint')
    ..writeln('//')
    ..writeln('// Written from tool/icons/icon_table.dart by `flutter test tool/icons/measure_icons_test.dart`,')
    ..writeln('// run from fiber/app, which measures every glyph again.')
    ..writeln();
  final valueLibrary = switch (family) {
    CatalogFamily.mobile => 'mobile_value.dart',
    CatalogFamily.desktop => 'desktop_value.dart',
    CatalogFamily.web => null,
  };
  if (valueLibrary != null) buffer.writeln("import 'package:fiber_app/src/theme/values/$valueLibrary';");
  buffer.writeln("import 'package:fiber_app/src/values/design/icon/icon_glyph.dart';");
  switch (family) {
    case CatalogFamily.mobile:
      buffer
        ..writeln("import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;")
        ..writeln("import 'package:material_ui/material_ui.dart' show Icons;")
        ..writeln("import 'package:flutter/widgets.dart' show staticIconProvider;")
        ..writeln("import 'package:material_symbols_icons/symbols.dart';");
    case CatalogFamily.desktop:
      buffer
        ..writeln("import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;")
        ..writeln("import 'package:flutter/widgets.dart' show IconData, staticIconProvider;")
        ..writeln()
        ..writeln("const String _fluent = 'fluentui_system_icons';")
        ..writeln("const String _fluentRegular = 'FluentSystemIcons-Regular';")
        ..writeln("const String _fluentFilled = 'FluentSystemIcons-Filled';")
        ..writeln("const String _fiberApp = 'fiber_app';")
        ..writeln("const String _yaru = 'YaruIcons';");
    case CatalogFamily.web:
      buffer
        ..writeln("import 'package:flutter/widgets.dart' show staticIconProvider;")
        ..writeln("import 'package:flutter_lucide/flutter_lucide.dart';");
  }
  buffer
    ..writeln()
    ..writeln('/// Every icon of ${family.app}, ${icons.length} in all, each drawn with the glyph of')
    ..writeln('/// ${family.systems} and grown by its measured scale.')
    ..writeln('///')
    ..writeln('/// An app draws them with its generated `Icon`, such as `Icon.${icons.first.name}()`.')
    ..writeln('@staticIconProvider')
    ..writeln('abstract final class FamilyIcons {');
  for (final icon in icons) {
    final value = switch (family) {
      CatalogFamily.web => icon.glyphs.single.glyph.code,
      _ => '${family.iconType}(${icon.glyphs.map((glyph) => '${glyph.system}: ${glyph.glyph.code}').join(', ')})',
    };
    buffer
      ..writeln('  /// ${icon.glyphs.map((glyph) => '${glyph.system} `${glyph.glyph.glyph.name}`').join(', ')}.')
      ..writeln('  static const ${family.iconType} ${icon.name} = $value;');
  }
  buffer
    ..writeln()
    ..writeln('  /// Every icon of the catalog, in the order of their names, for a screen that shows')
    ..writeln('  /// them all.')
    ..writeln('  ///')
    ..writeln('  /// A release build keeps the glyphs of the icons the app names, so an app that reads')
    ..writeln('  /// this list ships every glyph of the catalog.')
    ..writeln(
      '  static const List<${family.iconType}> values = '
      '<${family.iconType}>[${icons.map((icon) => icon.name).join(', ')}];',
    )
    ..writeln('}');
  return buffer.toString();
}
