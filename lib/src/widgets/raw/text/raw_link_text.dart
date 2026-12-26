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

import 'package:fiber_app/src/widgets/raw/pointer/click_cursor.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// A text that works as a link, in a style and a color the app gives: a
/// tap runs [onTap], after a brief vibration, and, on desktop and the
/// web, the pointer becomes a hand over it.
///
/// What a tap does is up to the app, such as opening a screen of its
/// router: the link itself opens nothing.
///
/// It has no look of its own: the app builds its `LinkText` on it, one
/// constructor per style of its `Fonts`, generated into
/// `lib/gen/widgets/text/link_text.g.dart` by fiber forge, from the design of the project,
/// so that a screen writes:
///
/// ```dart
/// LinkText.body2(S.login.forgotPassword, onTap: () => context.navigator.forgotPassword());
/// ```
///
/// and reaches `RawLinkText` only for a style the theme has no name for:
///
/// ```dart
/// RawLinkText(data: S.login.help, style: Theme.fonts.body1.copyWith(fontSize: 40), color: Theme.colors.action.link, onTap: openHelp);
/// ```
///
/// A disabled link is drawn at half opacity and ignores taps; on desktop
/// and the web, the pointer stays the arrow of the system over it.
final class RawLinkText extends StatelessWidget {
  /// The text of the link.
  final String data;

  /// The style of the link: its font, its size, its weight.
  final TextStyle style;

  /// Called on a tap.
  final VoidCallback onTap;

  /// The color of the link, the one of [style] when null.
  final Color? color;

  /// Whether a tap runs [onTap].
  final bool isEnabled;

  /// How the lines align, the start of the line when null.
  final TextAlign? textAlign;

  /// A line drawn with the text, such as an underline, the one of [style]
  /// when null.
  final TextDecoration? decoration;

  /// Whether a tap makes the device vibrate briefly.
  final bool isHapticFeedbackOn;

  /// [data] in [style], running [onTap] on a tap.
  const RawLinkText({
    required this.data,
    required this.style,
    required this.onTap,
    super.key,
    this.color,
    this.isEnabled = true,
    this.textAlign,
    this.decoration,
    this.isHapticFeedbackOn = true,
  });

  void _tap() {
    if (isHapticFeedbackOn) HapticFeedback.mediumImpact();
    onTap();
  }

  @override
  Widget build(BuildContext context) => withClickCursor(
    child: IgnorePointer(
      ignoring: !isEnabled,
      child: Opacity(
        opacity: isEnabled ? 1 : 0.5,
        child: GestureDetector(
          onTap: _tap,
          child: Text(
            data,
            style: style.copyWith(color: color, decoration: decoration),
            textAlign: textAlign,
            softWrap: true,
            overflow: TextOverflow.visible,
            textWidthBasis: TextWidthBasis.longestLine,
          ),
        ),
      ),
    ),
    isEnabled: isEnabled,
  );
}
