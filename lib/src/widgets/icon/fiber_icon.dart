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
import 'package:flutter/widgets.dart';

/// An icon drawn with the glyph of the system the app runs on, at a size
/// and in a color the app gives.
///
/// It has no look of its own: the app builds its `Icon` on it, one
/// constructor per icon of the catalog of its family, generated into
/// `lib/gen/widgets/icon/icon.g.dart` by `dart run fiber_app:build`. A
/// screen writes `Icon.heartFill()`, and reaches `FiberIcon` only for a size
/// or an icon the generated widget does not give:
///
/// ```dart
/// FiberIcon(FiberIcons.heartFill, size: 64, color: Theme.colors.action.primary);
/// ```
///
/// The glyph grows by its scale, so that its ink touches the edges of the
/// [size] square and every icon reads at one size; it may then draw past
/// its box, which stays [size] wide. With [useScale] off, the glyph is
/// drawn as its font draws it, to line it up with a text of the same size.
final class FiberIcon extends StatelessWidget {
  /// The icon to draw.
  final FamilyIcon icon;

  /// The side of the square of the icon, in logical pixels.
  final double size;

  /// The color of the glyph.
  final Color color;

  /// What a screen reader says for the icon, or null for an icon that only
  /// decorates and that it skips.
  final String? semanticLabel;

  /// Whether the glyph grows by its scale, on by default.
  final bool useScale;

  /// [icon], [size] wide, in [color].
  const FiberIcon(
    this.icon, {
    required this.size,
    required this.color,
    super.key,
    this.semanticLabel,
    this.useScale = true,
  });

  @override
  Widget build(BuildContext context) {
    final glyph = icon.glyph;
    return Transform.scale(
      scale: useScale ? glyph.scale : 1,
      child: Icon(glyph.data, size: size, color: color, semanticLabel: semanticLabel),
    );
  }
}
