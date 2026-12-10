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

import 'dart:ui' as ui;

import 'package:fiber_app/src/app/theme/change/theme_change_animation.dart';
import 'package:fiber_app/src/app/theme/change/theme_change_frame.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The picture of the screen in the old mode, laid over the new one while
/// it leaves as [animation] draws it.
///
/// It fills the screen and lets every touch through to the new mode.
@internal
final class ThemeChangeOverlay extends StatelessWidget {
  /// The screen in the old mode.
  final ui.Image picture;

  /// How the picture leaves.
  final ThemeChangeAnimation animation;

  /// How far the picture has left, from 0 to 1, before the curve of
  /// [animation].
  final Animation<double> leaving;

  /// Where the change starts from, in the coordinates of the screen.
  final Offset origin;

  /// The picture of the old screen, leaving as [animation] says.
  const ThemeChangeOverlay({
    super.key,
    required this.picture,
    required this.animation,
    required this.leaving,
    required this.origin,
  });

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        final previousScreen = RawImage(image: picture, width: size.width, height: size.height, fit: BoxFit.fill);
        return AnimatedBuilder(
          animation: leaving,
          builder: (context, _) => animation.builder(
            ThemeChangeFrame(
              progress: animation.curve.transform(leaving.value),
              origin: origin,
              size: size,
              previousScreen: previousScreen,
            ),
          ),
        );
      },
    ),
  );
}
