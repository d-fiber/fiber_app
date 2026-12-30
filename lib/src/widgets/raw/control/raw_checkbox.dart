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
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/mark.dart';
import 'package:fiber_app/src/widgets/facets/interaction/accessibility/semantic_role.dart';
import 'package:fiber_app/src/widgets/facets/interaction/haptics/haptic_trigger.dart';
import 'package:fiber_app/src/widgets/facets/interaction/sound/sound_trigger.dart';
import 'package:fiber_app/src/widgets/raw/control/parts/control_feedback.dart';
import 'package:fiber_app/src/widgets/raw/control/parts/control_motion.dart';
import 'package:fiber_app/src/widgets/raw/control/parts/control_part.dart';
import 'package:fiber_app/src/widgets/raw/control/parts/mark_painter.dart';
import 'package:fiber_app/src/widgets/raw/control/styles/checkbox_style.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/resolve_context.dart';
import 'package:fiber_app/src/widgets/style/state/active_states.dart';
import 'package:fiber_app/src/widgets/surface/raw_surface.dart';
import 'package:flutter/widgets.dart';

/// A checkbox that checks or unchecks an item, drawn from its [style], with the dash of a mixed value.
///
/// The app builds its `Checkbox` on it, generated into `lib/gen/widgets/control/checkbox.g.dart` from the checkboxes
/// of its theme, one constructor per getter, so that a screen writes:
///
/// ```dart
/// Checkbox.standard(isChecked: task.isDone, onChanged: (isDone) => provider.setDone(task, isDone));
/// ```
///
/// A tap, or the Space and Enter keys, call [onChanged] with the new value; a mixed checkbox is checked by a tap. The
/// indicator of the style gives the size of the box, the kind of mark and the width of its line; the track gives the
/// box its outline and its fill, and the fill of the mark is the color of its line. The mark draws itself as the path
/// motion of the style says. While checked or mixed, the checkbox and its parts take the `checked` or the
/// `indeterminate` layer of their facets.
final class RawCheckbox extends StatefulWidget {
  /// Whether the checkbox is checked.
  final bool isChecked;

  /// Called with the new value; the checkbox does not answer when null.
  final void Function(bool isChecked)? onChanged;

  /// The look and the behavior of the checkbox.
  final CheckboxStyle style;

  /// Whether the checkbox shows a mixed value, such as a group where some items are checked.
  final bool isIndeterminate;

  /// Whether the checkbox answers; a disabled one takes the `disabled` values of its facets.
  final bool isEnabled;

  /// What a screen reader says of the checkbox, such as the item it checks.
  final String? semanticLabel;

  /// The focus of the checkbox, one of its own when null.
  final FocusNode? focusNode;

  /// The size of the box when the style gives none.
  static const Size defaultSize = Size(22, 22);

  /// A checkbox that shows [isChecked] in [style].
  const RawCheckbox({
    required this.isChecked,
    required this.onChanged,
    required this.style,
    super.key,
    this.isIndeterminate = false,
    this.isEnabled = true,
    this.semanticLabel,
    this.focusNode,
  });

  @override
  State<RawCheckbox> createState() => _RawCheckboxState();
}

final class _RawCheckboxState extends State<RawCheckbox> with SingleTickerProviderStateMixin {
  late final ControlMotion _progress = ControlMotion(vsync: this, value: _isMarked ? 1 : 0);
  final ControlFeedback _feedback = ControlFeedback();

  bool get _isMarked => widget.isChecked || widget.isIndeterminate;

  bool get _isActive => widget.isEnabled && widget.onChanged != null;

  @override
  void didUpdateWidget(RawCheckbox oldWidget) {
    super.didUpdateWidget(oldWidget);
    final isOldMarked = oldWidget.isChecked || oldWidget.isIndeterminate;
    if (isOldMarked == _isMarked) return;
    _progress.moveTo(
      target: _isMarked ? 1 : 0,
      spec: _isMarked ? widget.style.motion?.pathMotion ?? widget.style.motion?.effects : widget.style.motion?.effects,
      isReduced: MediaQuery.maybeDisableAnimationsOf(context) ?? false,
    );
  }

  @override
  void dispose() {
    _progress.dispose();
    _feedback.dispose();
    super.dispose();
  }

  void _toggle() {
    final isChecked = widget.isIndeterminate || !widget.isChecked;
    _feedback.play(
      style: widget.style,
      haptic: isChecked ? HapticTrigger.toggleOn : HapticTrigger.toggleOff,
      sound: isChecked ? SoundTrigger.toggleOn : SoundTrigger.toggleOff,
    );
    widget.onChanged?.call(isChecked);
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.style;
    final indicator = style.indicator;
    final resolve = ResolveContext(
      states: ActiveStates(
        isEnabled: widget.isEnabled,
        isChecked: widget.isChecked,
        isIndeterminate: widget.isIndeterminate,
      ),
    );
    final trackSizing = style.track?.sizing;
    final size =
        indicator?.trackSize ??
        (trackSizing?.width != null && trackSizing?.height != null
            ? Size(trackSizing!.width!, trackSizing.height!)
            : RawCheckbox.defaultSize);
    final markFill = style.mark?.background?.fill?.resolve(resolve);
    final color =
        (markFill is ColorFill ? markFill.color : null) ??
        indicator?.markColor?.resolve(resolve) ??
        IconTheme.of(context).color ??
        const Color(0xFFFFFFFF);
    final markSizing = style.mark?.sizing;
    final markSize = markSizing?.width != null && markSizing?.height != null
        ? Size(markSizing!.width!, markSizing.height!)
        : size;
    final mark = widget.isIndeterminate ? Mark.dash : indicator?.mark ?? Mark.check;
    return RawSurface(
      style: style.copyWith(
        accessibility: () =>
            controlAccessibilityOf(style: style, role: SemanticRole.checkbox, label: widget.semanticLabel),
      ),
      onTap: _isActive ? _toggle : null,
      isEnabled: widget.isEnabled,
      isChecked: widget.isChecked,
      isIndeterminate: widget.isIndeterminate,
      focusNode: widget.focusNode,
      child: SizedBox(
        width: size.width,
        height: size.height,
        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            Positioned.fill(
              child: ControlPart(
                style: style.track,
                size: size,
                fill: indicator?.trackFill,
                motion: style.motion,
                isEnabled: widget.isEnabled,
                isChecked: widget.isChecked,
                isIndeterminate: widget.isIndeterminate,
              ),
            ),
            ListenableBuilder(
              listenable: _progress.listenable,
              builder: (context, _) => CustomPaint(
                size: markSize,
                painter: MarkPainter(
                  mark: mark,
                  path: indicator?.markPath,
                  color: color,
                  strokeWidth: indicator?.markStrokeWidth ?? size.shortestSide / 10,
                  progress: _progress.value,
                  textDirection: Directionality.maybeOf(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
