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

import 'package:fiber_app/src/values/design/icon/icon_glyph.dart';
import 'package:fiber_app/src/widgets/raw/text/rich_text_icon_position.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// One piece of a `RawRichText`: a text, and, when it needs them, its
/// own style, color, icon or action.
///
/// A piece with an [onTap] is a link: a tap runs it, after a brief
/// vibration, and, on desktop and the web, the pointer becomes a hand over
/// it, or stays the arrow of the system over a disabled one.
///
/// ```dart
/// RichTextItem(text: S.signUp.accept);
/// RichTextItem(text: S.signUp.terms, onTap: openTerms);
/// RichTextItem(text: S.common.next, icon: FamilyIcons.arrowRight.current, iconPosition: RichTextIconPosition.right, onTap: next);
/// RichTextItem(text: S.cart.total, style: Theme.fonts.body1Strong);
/// ```
final class RichTextItem {
  /// The text of the piece.
  final String text;

  /// The style of the piece, such as another font of the theme, the style
  /// of the line when null.
  final TextStyle? style;

  /// The color of the text and of the icon; when null, the link color of
  /// the line for a piece with an [onTap], its text color otherwise.
  final Color? color;

  /// The glyph of an icon beside the text, at 0.7 of the size of its font,
  /// such as the `current` glyph of an icon of `FamilyIcons`; none when
  /// null.
  final IconGlyph? icon;

  /// The side of the text the [icon] sits on.
  final RichTextIconPosition iconPosition;

  /// Called on a tap, which makes the piece a link; none when null.
  final VoidCallback? onTap;

  /// Whether a tap runs [onTap]. A disabled link with no [color] of its
  /// own is drawn at half opacity.
  final bool isEnabled;

  /// Whether a tap makes the device vibrate briefly.
  final bool isHapticFeedbackOn;

  /// A piece showing [text].
  const RichTextItem({
    required this.text,
    this.style,
    this.color,
    this.icon,
    this.iconPosition = RichTextIconPosition.left,
    this.onTap,
    this.isEnabled = true,
    this.isHapticFeedbackOn = true,
  });

  /// Whether a tap on the item does something: it has an [onTap] and is
  /// enabled.
  ///
  /// ```dart
  /// RichTextItem(text: 'Terms', onTap: openTerms).isTappable; // true
  /// ```
  bool get isTappable => onTap != null && isEnabled;

  /// Runs [onTap], after a haptic feedback when [isHapticFeedbackOn].
  ///
  /// ```dart
  /// GestureDetector(onTap: item.isTappable ? item.tap : null, child: label);
  /// ```
  void tap() {
    if (isHapticFeedbackOn) HapticFeedback.mediumImpact();
    onTap?.call();
  }
}
