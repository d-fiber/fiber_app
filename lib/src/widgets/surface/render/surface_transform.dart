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

import 'package:fiber_app/src/widgets/facets/effect/effects/transformation.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Transforms [child] by [transform] and then by [extra], both worked out at the size of [child], so that a
/// translation or an origin given as a fraction follows it.
///
/// ```dart
/// SurfaceTransform(transform: const Transformation(rotationTurns: 0.01), child: card);
/// ```
@internal
final class SurfaceTransform extends SingleChildRenderObjectWidget {
  /// The transform of the style, none when null.
  final Transformation? transform;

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
  Transformation? _transform;
  Matrix4? _extra;
  TextDirection _textDirection;

  _RenderSurfaceTransform({required this._transform, required this._extra, required this._textDirection});

  Transformation? get transform => _transform;

  Matrix4? get extra => _extra;

  TextDirection get textDirection => _textDirection;

  set transform(Transformation? value) {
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
