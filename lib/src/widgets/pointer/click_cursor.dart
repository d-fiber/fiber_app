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

import 'package:fiber_app/src/app/theme/core/shown_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Whether the app shows a mouse cursor over its controls: on desktop and
/// the web, whose user points with a mouse, after the family of the theme
/// on screen; not on mobile, where a finger hovers nothing.
///
/// Over an enabled control the pointer becomes a hand. Over a disabled one
/// it stays the arrow of the system, as macOS, Windows and Linux show over
/// a disabled button and a browser over a disabled `<button>`: none of
/// them shows the forbidden sign there.
@internal
bool get isClickCursorShown => ShownTheme.current.family.isPointerUsed;

/// [child] under the hand when [isEnabled], under the arrow of the system
/// otherwise, on desktop and the web; [child] itself on mobile, with no
/// `MouseRegion` around it.
///
/// ```dart
/// withClickCursor(GestureDetector(onTap: onTap, child: label), isEnabled: isEnabled);
/// ```
@internal
Widget withClickCursor(Widget child, {required bool isEnabled}) {
  if (!isClickCursorShown) return child;
  return MouseRegion(
    cursor: _clickCursor(isEnabled: isEnabled),
    child: child,
  );
}

/// The cursor of a link inside a text: the hand when [isEnabled], the
/// arrow of the system otherwise, on desktop and the web.
///
/// On mobile, it defers to what lies under the text, since a `TextSpan`
/// with a recognizer would otherwise ask for the hand.
///
/// ```dart
/// TextSpan(text: text, recognizer: recognizer, mouseCursor: spanClickCursor(isEnabled: isEnabled));
/// ```
@internal
MouseCursor spanClickCursor({required bool isEnabled}) =>
    isClickCursorShown ? _clickCursor(isEnabled: isEnabled) : MouseCursor.defer;

MouseCursor _clickCursor({required bool isEnabled}) => isEnabled ? SystemMouseCursors.click : SystemMouseCursors.basic;
