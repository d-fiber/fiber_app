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

import 'package:fiber_app/src/values/design/motion/motion_spec.dart';
import 'package:fiber_app/src/values/design/presentation/barrier.dart';
import 'package:fiber_app/src/values/design/shape/shape.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How a widget lifts into a preview with its menu, on a long press.
///
/// ```dart
/// PreviewFacet(liftScale: 1.03, background: Barrier(blurSigma: 12), isMenuAttached: true);
/// ```
final class PreviewFacet with Parity {
  /// The size of the widget as it lifts, 1 being its own size.
  final double? liftScale;

  /// The veil and the blur of the page behind.
  final Barrier? background;

  /// The outline of the preview.
  final Shape? previewShape;

  /// How the preview comes and goes.
  final MotionSpec? motion;

  /// Whether the menu shows next to the preview.
  final bool? isMenuAttached;

  /// Each value left unset unless given.
  const PreviewFacet({this.liftScale, this.background, this.previewShape, this.motion, this.isMenuAttached});

  /// These values with those given changed; a function given sets its value, to null too.
  PreviewFacet copyWith({
    double? Function()? liftScale,
    Barrier? Function()? background,
    Shape? Function()? previewShape,
    MotionSpec? Function()? motion,
    bool? Function()? isMenuAttached,
  }) => PreviewFacet(
    liftScale: liftScale == null ? this.liftScale : liftScale(),
    background: background == null ? this.background : background(),
    previewShape: previewShape == null ? this.previewShape : previewShape(),
    motion: motion == null ? this.motion : motion(),
    isMenuAttached: isMenuAttached == null ? this.isMenuAttached : isMenuAttached(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  PreviewFacet merge(PreviewFacet? other) => other == null
      ? this
      : PreviewFacet(
          liftScale: other.liftScale ?? liftScale,
          background: other.background ?? background,
          previewShape: other.previewShape ?? previewShape,
          motion: other.motion ?? motion,
          isMenuAttached: other.isMenuAttached ?? isMenuAttached,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'liftScale', value: liftScale)
    ..value(name: 'background', value: background)
    ..value(name: 'previewShape', value: previewShape)
    ..value(name: 'motion', value: motion)
    ..value(name: 'isMenuAttached', value: isMenuAttached);
}
