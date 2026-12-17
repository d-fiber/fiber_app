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

import 'package:fiber_app/src/widgets/style/values/motion/fiber_motion_spec.dart';
import 'package:fiber_app/src/widgets/style/values/presentation/fiber_barrier.dart';
import 'package:fiber_app/src/widgets/style/values/shape/fiber_shape.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How a widget lifts into a preview with its menu, on a long press.
///
/// ```dart
/// FiberPreviewFacet(liftScale: 1.03, background: FiberBarrier(blurSigma: 12), isMenuAttached: true);
/// ```
final class FiberPreviewFacet with Parity {
  /// The size of the widget as it lifts, 1 being its own size.
  final double? liftScale;

  /// The veil and the blur of the page behind.
  final FiberBarrier? background;

  /// The outline of the preview.
  final FiberShape? previewShape;

  /// How the preview comes and goes.
  final FiberMotionSpec? motion;

  /// Whether the menu shows next to the preview.
  final bool? isMenuAttached;

  /// Each value left unset unless given.
  const FiberPreviewFacet({this.liftScale, this.background, this.previewShape, this.motion, this.isMenuAttached});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberPreviewFacet copyWith({
    double? Function()? liftScale,
    FiberBarrier? Function()? background,
    FiberShape? Function()? previewShape,
    FiberMotionSpec? Function()? motion,
    bool? Function()? isMenuAttached,
  }) => FiberPreviewFacet(
    liftScale: liftScale == null ? this.liftScale : liftScale(),
    background: background == null ? this.background : background(),
    previewShape: previewShape == null ? this.previewShape : previewShape(),
    motion: motion == null ? this.motion : motion(),
    isMenuAttached: isMenuAttached == null ? this.isMenuAttached : isMenuAttached(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberPreviewFacet merge(FiberPreviewFacet? other) => other == null
      ? this
      : FiberPreviewFacet(
          liftScale: other.liftScale ?? liftScale,
          background: other.background ?? background,
          previewShape: other.previewShape ?? previewShape,
          motion: other.motion ?? motion,
          isMenuAttached: other.isMenuAttached ?? isMenuAttached,
        );

  @override
  void props(ParityProps props) => props
    ..value('liftScale', liftScale)
    ..value('background', background)
    ..value('previewShape', previewShape)
    ..value('motion', motion)
    ..value('isMenuAttached', isMenuAttached);
}
