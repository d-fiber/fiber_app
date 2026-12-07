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

import 'package:fiber_app/src/provider/debug/overlay/debug_overlay_target.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// The root of the render tree of [node].
@internal
RenderObject overlayRenderRoot(RenderObject node) {
  var root = node;
  for (var parent = node.parent; parent != null; parent = parent.parent) {
    root = parent;
  }
  return root;
}

/// Where [target] is painted, in the logical coordinates of its view (the
/// child of the root `RenderView`), or `null` if it is not painted.
///
/// With a [root], only if [target] is in that render tree.
@internal
Rect? overlayGlobalRect({
  required DebugOverlayTarget target,
  required RenderObject? root,
}) {
  final state = target.state;
  if (state == null || !state.mounted) return null;
  try {
    final context = state.context;
    // Under an opaque route, an inactive IndexedStack child,
    // Visibility(maintainState: true)...
    if (!TickerMode.getValuesNotifier(context).value.enabled) return null;
    final renderObject = context.findRenderObject();
    return renderObject == null
        ? null
        : _paintedRect(target: renderObject, root: root);
  } on Object {
    // Best effort, for example in the middle of a GlobalKey move.
    return null;
  }
}

/// The inverse of the paint transform from the child of the root down to
/// [box], which maps global rectangles to the local coordinates of [box].
@internal
Matrix4? overlayInverseRootTransform(RenderObject box) {
  final chain = _ancestorChain(box);
  final transform = Matrix4.identity();
  for (var i = chain.length - 2; i > 0; i--) {
    chain[i].applyPaintTransform(chain[i - 1], transform);
  }
  return Matrix4.tryInvert(transform);
}

/// [node] and its ancestors, up to the root.
List<RenderObject> _ancestorChain(RenderObject node) => [
  node,
  for (var parent = node.parent; parent != null; parent = parent.parent) parent,
];

Rect? _paintedRect({
  required RenderObject target,
  required RenderObject? root,
}) {
  if (!target.attached ||
      (target is RenderBox && !target.hasSize) ||
      (target is RenderSliver && target.geometry == null)) {
    return null;
  }
  final chain = _ancestorChain(target);
  for (var i = 1; i < chain.length; i++) {
    // Offstage, Opacity 0, kept alive out of a list...
    if (!chain[i].paintsChild(chain[i - 1])) return null;
  }
  if (root != null && !identical(chain.last, root)) {
    // Another view.
    return null;
  }
  // From the child of the root, in logical coordinates, down to the target.
  final transform = Matrix4.identity();
  Rect? clip;
  for (var i = chain.length - 2; i > 0; i--) {
    final parent = chain[i];
    final child = chain[i - 1];
    if (parent.describeApproximatePaintClip(child) case final parentClip?) {
      final global = MatrixUtils.transformRect(transform, parentClip);
      clip = clip == null ? global : clip.intersect(global);
    }
    parent.applyPaintTransform(child, transform);
  }
  var rect = MatrixUtils.transformRect(transform, target.paintBounds);
  if (clip != null) {
    rect = rect.intersect(clip);
  }
  if (!(rect.width > 0 && rect.height > 0)) {
    // Clipped out: scrolled away.
    return null;
  }
  return rect;
}
