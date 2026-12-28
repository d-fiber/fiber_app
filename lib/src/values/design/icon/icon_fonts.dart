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

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// The icon fonts every Fiber app carries, whatever its family: one glyph
/// of each kept for the release build, and the licences the fonts ask for.
///
/// A release build keeps, of each icon font, only the glyphs the code
/// names; a font the code never names is copied whole. Every app carries
/// the fonts of every family, so a phone app would ship the Fluent and
/// Yaru fonts of computers, megabytes it never draws. [kept] names one
/// glyph of each, so that the build cuts every font to what the app uses.
@internal
// The fonts are the same for the whole app, so their members are static.
final class IconFonts {
  /// One glyph of each icon font, the plus of each set, which no build
  /// removes.
  ///
  /// `vm:entry-point` keeps it in the builds for phones and computers. The
  /// web compilers read no such mark and drop a constant no code reads, so
  /// [registerLicenses], which every app runs at its start, goes through
  /// it: without it, a web build copies the fonts of the other families
  /// whole, and the browser downloads all of them before the first frame.
  @pragma('vm:entry-point')
  static const List<IconData> kept = <IconData>[
    IconData(0xe047, fontFamily: 'MaterialIcons'),
    IconData(0xe145, fontFamily: 'MaterialSymbolsOutlined', fontPackage: 'material_symbols_icons'),
    IconData(0xe145, fontFamily: 'MaterialSymbolsRounded', fontPackage: 'material_symbols_icons'),
    IconData(0xe145, fontFamily: 'MaterialSymbolsSharp', fontPackage: 'material_symbols_icons'),
    IconData(0xf489, fontFamily: 'CupertinoIcons', fontPackage: 'cupertino_icons'),
    IconData(0xf10a, fontFamily: 'FluentSystemIcons-Regular', fontPackage: 'fluentui_system_icons'),
    IconData(0xf10a, fontFamily: 'FluentSystemIcons-Filled', fontPackage: 'fluentui_system_icons'),
    IconData(0xe29f, fontFamily: 'YaruIcons', fontPackage: 'fiber_app'),
    IconData(0xe13d, fontFamily: 'lucide', fontPackage: 'flutter_lucide'),
  ];
  static bool _isRegistered = false;
  static const String _yaruSource =
      'The Yaru icons, drawn by the Ubuntu Yaru team, https://github.com/ubuntu/yaru.dart. '
      'The font is unchanged, except that a release build keeps only the glyphs the app uses.';
  static const String _lucideSource = 'The Lucide icons, https://lucide.dev.';

  const IconFonts._();

  /// Adds the licences of the Yaru icons of Linux and of the Lucide icons
  /// of the web to the licences of the app, which its licence page lists.
  ///
  /// The other icon sets come with the packages that ship them, whose
  /// licences Flutter adds by itself. Calling it again does nothing.
  ///
  /// It reads [kept], for the web build to keep one glyph of each font: a
  /// read the compiler cannot work out ahead, unlike `kept.isNotEmpty`.
  static void registerLicenses() {
    if (_isRegistered) return;
    _isRegistered = kept.any((icon) => icon.fontFamily != null);
    LicenseRegistry.addLicense(_licenses);
  }

  static Stream<LicenseEntry> _licenses() async* {
    yield LicenseEntryWithLineBreaks(<String>['Yaru icons'], await _text(font: 'yaru', source: _yaruSource));
    yield LicenseEntryWithLineBreaks(<String>['Lucide icons'], await _text(font: 'lucide', source: _lucideSource));
  }

  /// [source] followed by the licence of the font in `fonts/[font]/`.
  static Future<String> _text({required String font, required String source}) async {
    final licence = await rootBundle.loadString('packages/fiber_app/fonts/$font/LICENSE', cache: false);
    return '$source\n\n$licence';
  }
}
