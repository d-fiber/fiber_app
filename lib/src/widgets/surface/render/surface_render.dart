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

import 'package:fiber_app/src/values/shape/fiber_shape.dart';
import 'package:fiber_app/src/widgets/effect/effects/fiber_transform.dart';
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
  final FiberShape? shape;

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
  FiberShape? shape;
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

/// Lays [child] out at its smallest width that does not cut its content, such as the longest word of a text.
@internal
final class SurfaceMinContentWidth extends SingleChildRenderObjectWidget {
  /// [child] at its smallest width.
  const SurfaceMinContentWidth({required super.child, super.key});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderMinContentWidth();
}

final class _RenderMinContentWidth extends RenderProxyBox {
  @override
  void performLayout() {
    final child = this.child;
    if (child == null) {
      size = constraints.smallest;
      return;
    }
    final width = constraints.constrainWidth(child.getMinIntrinsicWidth(constraints.maxHeight));
    child.layout(constraints.tighten(width: width), parentUsesSize: true);
    size = child.size;
  }
}

/// Transforms [child] by [transform] and then by [extra], both worked out at the size of [child], so that a
/// translation or an origin given as a fraction follows it.
///
/// ```dart
/// SurfaceTransform(transform: const FiberTransform(rotationTurns: 0.01), child: card);
/// ```
@internal
final class SurfaceTransform extends SingleChildRenderObjectWidget {
  /// The transform of the style, none when null.
  final FiberTransform? transform;

  /// A transform around the center of [child], such as the tilt of a press.
  final Matrix4? extra;

  /// [child] transformed.
  const SurfaceTransform({required super.child, super.key, this.transform, this.extra});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderSurfaceTransform(
    transform: transform,
    extra: extra,
    textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
  );

  @override
  void updateRenderObject(BuildContext context, _RenderSurfaceTransform renderObject) => renderObject
    ..transform = transform
    ..extra = extra
    ..textDirection = Directionality.maybeOf(context) ?? TextDirection.ltr;
}

final class _RenderSurfaceTransform extends RenderProxyBox {
  FiberTransform? _transform;
  Matrix4? _extra;
  TextDirection _textDirection;

  _RenderSurfaceTransform({required this._transform, required this._extra, required this._textDirection});

  FiberTransform? get transform => _transform;

  Matrix4? get extra => _extra;

  TextDirection get textDirection => _textDirection;

  set transform(FiberTransform? value) {
    if (value == _transform) return;
    _transform = value;
    markNeedsPaint();
  }

  set extra(Matrix4? value) {
    if (value == _extra) return;
    _extra = value;
    markNeedsPaint();
  }

  set textDirection(TextDirection value) {
    if (value == _textDirection) return;
    _textDirection = value;
    markNeedsPaint();
  }

  Matrix4? get _matrix {
    final transform = _transform;
    final extra = _extra;
    if (transform == null && extra == null) return null;
    final matrix = transform?.toMatrix(size: size, textDirection: _textDirection) ?? Matrix4.identity();
    if (extra != null) {
      final center = size.center(Offset.zero);
      matrix.multiply(
        Matrix4.translationValues(center.dx, center.dy, 0)
          ..multiply(extra)
          ..multiply(Matrix4.translationValues(-center.dx, -center.dy, 0)),
      );
    }
    return matrix;
  }

  @override
  bool get alwaysNeedsCompositing => child != null && _matrix != null;

  @override
  void paint(PaintingContext context, Offset offset) {
    final matrix = _matrix;
    if (matrix == null) {
      super.paint(context, offset);
      return;
    }
    layer = context.pushTransform(needsCompositing, offset, matrix, super.paint, oldLayer: layer as TransformLayer?);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    final matrix = _matrix;
    if (matrix == null || _transform?.isHitTestTransformed == false) {
      return super.hitTestChildren(result, position: position);
    }
    return result.addWithPaintTransform(
      transform: matrix,
      position: position,
      hitTest: (result, position) => super.hitTestChildren(result, position: position),
    );
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    final matrix = _matrix;
    if (matrix != null) transform.multiply(matrix);
  }
}

/// Cuts [FiberShape] out of the area it clips, a rectangle when null.
@internal
final class SurfaceShapeClipper extends CustomClipper<Path> {
  /// The outline kept.
  final FiberShape? shape;

  /// The direction the outline is laid out in.
  final TextDirection textDirection;

  /// A clipper to [shape].
  const SurfaceShapeClipper({required this.shape, required this.textDirection});

  @override
  Path getClip(Size size) =>
      (shape ?? const FiberRectangleShape()).pathOf(Offset.zero & size, textDirection: textDirection);

  @override
  bool shouldReclip(SurfaceShapeClipper oldClipper) =>
      oldClipper.shape != shape || oldClipper.textDirection != textDirection;
}
