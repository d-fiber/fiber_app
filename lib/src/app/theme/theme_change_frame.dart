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

import 'package:flutter/widgets.dart';

/// One frame of the change from the light mode to the dark mode, or back,
/// as the builder of a `ThemeChangeAnimation.custom` draws it.
///
/// The builder returns what still shows of [previousScreen] over the new
/// screen at [progress], such as the old screen sliding up and away:
///
/// ```dart
/// static Widget _slide(ThemeChangeFrame frame) {
///   return Transform.translate(offset: Offset(0, -frame.size.height * frame.progress), child: frame.previousScreen);
/// }
/// ```
final class ThemeChangeFrame {
  /// How far the change has gone, from 0, the old screen whole, to 1, the
  /// new screen alone, with the curve of the animation already applied.
  final double progress;

  /// Where the user last touched the screen, or its middle when nobody
  /// has, in the coordinates of the screen: where a circle grows from.
  final Offset origin;

  /// The size of the screen.
  final Size size;

  /// A picture of the screen in the old mode, at [size].
  final Widget previousScreen;

  /// The frame at [progress] of a change from [previousScreen].
  const ThemeChangeFrame({
    required this.progress,
    required this.origin,
    required this.size,
    required this.previousScreen,
  });
}
