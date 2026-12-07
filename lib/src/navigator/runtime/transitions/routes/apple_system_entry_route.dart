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

import 'package:fiber_app/src/navigator/runtime/transitions/routes/cupertino_entry_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

/// The system animation of iOS: the Cupertino slide, slower to come back
/// (350 ms in, 500 ms out), the screen below sliding a third to the left,
/// linearly so that it follows the finger during the back swipe.
@internal
final class AppleSystemEntryRoute extends CupertinoEntryRoute {
  static final Animatable<Offset> _middleLeft = Tween<Offset>(
    begin: Offset.zero,
    end: const Offset(-1 / 3, 0),
  );

  /// The route that slides the page in as iOS does.
  AppleSystemEntryRoute(super.page);

  @override
  Duration get transitionDuration => const Duration(milliseconds: 350);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 500);

  @override
  DelegatedTransitionBuilder? get delegatedTransition => _belowTransition;

  static Widget? _belowTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    bool allowSnapshotting,
    Widget? child,
  ) {
    final curved = CurvedAnimation(
      parent: secondaryAnimation,
      curve: Curves.linear,
      reverseCurve: Curves.easeInToLinear,
    );
    final position = curved.drive(_middleLeft);
    curved.dispose();
    return SlideTransition(
      position: position,
      textDirection: Directionality.of(context),
      transformHitTests: false,
      child: child,
    );
  }
}
