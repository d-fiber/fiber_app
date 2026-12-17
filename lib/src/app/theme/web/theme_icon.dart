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

import 'package:fiber_app/src/widgets/icon/family_icon.dart';
import 'package:fiber_app/src/widgets/icon/icon_glyph.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// An icon drawn with one glyph in every browser, with its measured scale.
///
/// A page has no system icons of its own, so the web draws every icon from
/// one set, Lucide. `FamilyIcons` holds every icon of the catalog of the web,
/// and the app draws them with its generated `Icon`, such as `Icon.heart()`.
/// An app writes one only for an icon of its own font:
///
/// ```dart
/// const ThemeIcon.all(IconGlyph(IconData(0xe001, fontFamily: 'BrandIcons'), scale: 1.2));
/// ```
final class ThemeIcon extends FamilyIcon with Parity {
  /// The glyph in every browser.
  @override
  final IconGlyph glyph;

  /// An icon that is [glyph] in every browser.
  const ThemeIcon.all(this.glyph);

  @override
  void props(ParityProps props) => props..value('glyph', glyph);
}
