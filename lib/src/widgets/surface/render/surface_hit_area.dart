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

import 'package:fiber_app/src/values/design/shape/shape.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Answers touches over a larger area than [child], or only inside [shape].
///
/// A touch outside [child] but within [insets] reaches [child] at its nearest point, so that a small control is easy
/// to hit; a touch outside [shape], laid over that larger area, reaches nothing.
///
/// ```dart
/// SurfaceHitArea(insets: const EdgeInsets.all(8), child: detector);
/// ```
@internal
final class SurfaceHitArea extends SingleChildRenderObjectWidget {
  /// How far around [child] a touch still reaches it.
  final EdgeInsetsGeometry insets;

  /// The outline a touch must fall in, any point of the area when null.
  final Shape? shape;

  /// An area around [child].
  const SurfaceHitArea({required this.insets, required super.child, super.key, this.shape});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderSurfaceHitArea(
    insets: insets.resolve(Directionality.maybeOf(context) ?? TextDirection.ltr),
    shape: shape,
    textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
  );

  @override
  void updateRenderObject(BuildContext context, _RenderSurfaceHitArea renderObject) => renderObject
    ..insets = insets.resolve(Directionality.maybeOf(context) ?? TextDirection.ltr)
    ..shape = shape
    ..textDirection = Directionality.maybeOf(context) ?? TextDirection.ltr;
}

final class _RenderSurfaceHitArea extends RenderProxyBox {
  EdgeInsets insets;
  Shape? shape;
  TextDirection textDirection;

  _RenderSurfaceHitArea({required this.insets, required this.shape, required this.textDirection});

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    final area = insets.inflateRect(Offset.zero & size);
    if (!area.contains(position)) return false;
    final shape = this.shape;
    if (shape != null && !shape.pathOf(area, textDirection: textDirection).contains(position)) {
      return false;
    }
    final inside = Offset(
      position.dx.clamp(0, size.width > 0 ? size.width - 0.001 : 0),
      position.dy.clamp(0, size.height > 0 ? size.height - 0.001 : 0),
    );
    final isHit = hitTestChildren(result, position: inside);
    if (isHit) result.add(BoxHitTestEntry(this, position));
    return isHit;
  }
}
