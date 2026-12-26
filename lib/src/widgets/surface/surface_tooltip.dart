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

import 'package:fiber_app/src/values/design/color/fill.dart';
import 'package:fiber_app/src/values/design/shadow/shadow_layers.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_sides.dart';
import 'package:fiber_app/src/widgets/facets/interaction/pointer/tooltip_style.dart';
import 'package:fiber_app/src/widgets/facets/interaction/pointer/tooltip_trigger.dart';
import 'package:fiber_app/src/widgets/motion/surface_motion.dart';
import 'package:fiber_app/src/widgets/surface/look/surface_look.dart';
import 'package:fiber_app/src/widgets/surface/painting/fill_painting.dart';
import 'package:fiber_app/src/widgets/surface/painting/surface_back_painter.dart';
import 'package:fiber_app/src/widgets/surface/painting/surface_paint.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// [child] with [message] shown next to it while the mouse rests on it, drawn by Fiber in [style].
///
/// Only desktop and the web ask for it; with no overlay above [child], such as outside the root of the app, [child] shows
/// alone.
///
/// ```dart
/// withSurfaceTooltip(context, message: 'Save', style: pointer.tooltip, child: surface);
/// ```
@internal
Widget withSurfaceTooltip(
  BuildContext context, {
  required String message,
  required TooltipStyle? style,
  required Widget child,
}) {
  if (Overlay.maybeOf(context) == null) return child;
  final motion = SurfaceMotion.of(style?.motion);
  final offset = style?.offset ?? 0;
  return RawTooltip(
    semanticsTooltip: null,
    hoverDelay: style?.waitDuration ?? Duration.zero,
    touchDelay: style?.showDuration ?? const Duration(milliseconds: 1500),
    dismissDelay: style?.exitDuration ?? const Duration(milliseconds: 100),
    enableTapToDismiss: style?.isDismissedOnTap ?? true,
    triggerMode: style?.trigger == TooltipTrigger.tap ? TooltipTriggerMode.tap : TooltipTriggerMode.longPress,
    enableFeedback: false,
    animationStyle: AnimationStyle(duration: motion.duration, curve: motion.curve),
    positionDelegate: (position) => positionDependentBox(
      size: position.overlaySize,
      childSize: position.tooltipSize,
      target: position.target,
      verticalOffset: position.targetSize.height / 2 + offset,
      preferBelow: style?.isBelowPreferred ?? true,
    ),
    tooltipBuilder: (context, animation) => FadeTransition(
      opacity: animation,
      child: _TooltipBox(message: message, style: style),
    ),
    child: child,
  );
}

final class _TooltipBox extends StatefulWidget {
  final String message;
  final TooltipStyle? style;

  const _TooltipBox({required this.message, required this.style});

  @override
  State<_TooltipBox> createState() => _TooltipBoxState();
}

final class _TooltipBoxState extends State<_TooltipBox> {
  late final SurfaceImages _images = SurfaceImages(onChanged: () => setState(() {}));

  @override
  void dispose() {
    _images.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.style;
    final border = style?.border;
    final surface = SurfacePaint(
      look: SurfaceLook(
        shape: style?.shape,
        fill: style?.background ?? const Fill.none(),
        sides: border == null ? null : StrokeSides.all(border),
        shadows: style?.shadow ?? const ShadowLayers(),
      ),
      textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
      images: _images,
    );
    return Padding(
      padding: style?.margin ?? EdgeInsets.zero,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: style?.maxWidth ?? double.infinity, minHeight: style?.minHeight ?? 0),
        child: CustomPaint(
          painter: SurfaceBackPainter(surface),
          child: Padding(
            padding: style?.padding ?? EdgeInsets.zero,
            child: Text(
              widget.message,
              style: style?.textStyle,
              textAlign: style?.textAlign,
              maxLines: style?.maxLines,
              overflow: style?.maxLines == null ? null : TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }
}
