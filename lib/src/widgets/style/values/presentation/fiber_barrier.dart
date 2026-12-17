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

import 'package:fiber_app/src/widgets/style/values/color/fiber_fill.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The veil laid over the page behind an overlay.
///
/// ```dart
/// FiberBarrier(fill: FiberFill.color(Theme.colors.overlay.scrim), isDismissible: true);
/// ```
final class FiberBarrier with Parity {
  /// What the veil is painted with, such as a gradient darker at the bottom.
  final FiberFill? fill;

  /// How much the page behind blurs.
  final double? blurSigma;

  /// Whether a tap on the veil closes the overlay.
  final bool? isDismissible;

  /// Each value left unset unless given.
  const FiberBarrier({this.fill, this.blurSigma, this.isDismissible});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberBarrier copyWith({
    FiberFill? Function()? fill,
    double? Function()? blurSigma,
    bool? Function()? isDismissible,
  }) => FiberBarrier(
    fill: fill == null ? this.fill : fill(),
    blurSigma: blurSigma == null ? this.blurSigma : blurSigma(),
    isDismissible: isDismissible == null ? this.isDismissible : isDismissible(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberBarrier merge(FiberBarrier? other) => other == null
      ? this
      : FiberBarrier(
          fill: other.fill ?? fill,
          blurSigma: other.blurSigma ?? blurSigma,
          isDismissible: other.isDismissible ?? isDismissible,
        );

  @override
  void props(ParityProps props) => props
    ..value('fill', fill)
    ..value('blurSigma', blurSigma)
    ..value('isDismissible', isDismissible);
}
