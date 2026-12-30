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
import 'package:fiber_app/src/widgets/raw/control/styles/radio_style.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/resolve_context.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/states.dart';
import 'package:fiber_app/src/widgets/style/state/active_states.dart';
import 'package:fiber_app/src/widgets/surface/raw_surface.dart';
import 'package:flutter/widgets.dart';

/// A radio button, one choice among several, drawn from its [style]; the screen that holds the choices knows which
/// one is selected.
///
/// The app builds its `Radio` on it, generated into `lib/gen/widgets/control/radio.g.dart` from the radio buttons of
/// its theme, one constructor per getter, so that a screen writes one per choice:
///
/// ```dart
/// Radio.standard(isSelected: state.sort == Sort.date, onSelected: () => provider.sortBy(Sort.date));
/// ```
///
/// A tap, or the Space and Enter keys, call [onSelected] while the choice is not selected yet. The indicator of the
/// style gives the size of the ring and the kind of mark, a dot unless it says otherwise; the track gives the ring its
/// outline and the mark gives the dot its size, outline and fill. The mark grows in as the spatial motion of the style
/// says. While selected, the radio button and its parts take the `selected` layer of their facets.
final class RawRadioButton extends StatefulWidget {
  /// Whether this choice is the selected one.
  final bool isSelected;

  /// Called when the user picks this choice; the radio button does not answer when null.
  final void Function()? onSelected;

  /// The look and the behavior of the radio button.
  final RadioStyle style;

  /// Whether the radio button answers; a disabled one takes the `disabled` values of its facets.
  final bool isEnabled;

  /// What a screen reader says of the radio button, such as the choice it makes.
  final String? semanticLabel;

  /// The focus of the radio button, one of its own when null.
  final FocusNode? focusNode;

  /// The size of the ring when the style gives none.
  static const Size defaultSize = Size(22, 22);

  /// A radio button that shows [isSelected] in [style].
  const RawRadioButton({
    required this.isSelected,
    required this.onSelected,
    required this.style,
    super.key,
    this.isEnabled = true,
    this.semanticLabel,
    this.focusNode,
  });

  @override
  State<RawRadioButton> createState() => _RawRadioButtonState();
}

final class _RawRadioButtonState extends State<RawRadioButton> with SingleTickerProviderStateMixin {
  late final ControlMotion _scale = ControlMotion(vsync: this, value: widget.isSelected ? 1 : 0);
  final ControlFeedback _feedback = ControlFeedback();

  bool get _isActive => widget.isEnabled && widget.onSelected != null;

  @override
  void didUpdateWidget(RawRadioButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isSelected == widget.isSelected) return;
    _scale.moveTo(
      target: widget.isSelected ? 1 : 0,
      spec: widget.style.motion?.spatial,
      isReduced: MediaQuery.maybeDisableAnimationsOf(context) ?? false,
    );
  }

  @override
  void dispose() {
    _scale.dispose();
    _feedback.dispose();
    super.dispose();
  }

  void _select() {
    if (widget.isSelected) return;
    _feedback.play(style: widget.style, haptic: HapticTrigger.select, sound: SoundTrigger.tap);
    widget.onSelected?.call();
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.style;
    final indicator = style.indicator;
    final trackSizing = style.track?.sizing;
    final size =
        indicator?.trackSize ??
        (trackSizing?.width != null && trackSizing?.height != null
            ? Size(trackSizing!.width!, trackSizing.height!)
            : RawRadioButton.defaultSize);
    final mark = indicator?.mark ?? Mark.dot;
    final Widget markWidget;
    if (mark == Mark.dot && style.mark != null) {
      markWidget = ControlPart(
        style: style.mark,
        size: Size.square(size.shortestSide * 0.45),
        fill: indicator?.markColor == null ? null : _colorFills(indicator!.markColor!),
        motion: style.motion,
        isEnabled: widget.isEnabled,
        isSelected: widget.isSelected,
      );
    } else {
      final resolve = ResolveContext(
        states: ActiveStates(isEnabled: widget.isEnabled, isSelected: widget.isSelected),
      );
      final markFill = style.mark?.background?.fill?.resolve(resolve);
      markWidget = CustomPaint(
        size: size * 0.45,
        painter: MarkPainter(
          mark: mark,
          path: indicator?.markPath,
          color:
              (markFill is ColorFill ? markFill.color : null) ??
              indicator?.markColor?.resolve(resolve) ??
              IconTheme.of(context).color ??
              const Color(0xFF000000),
          strokeWidth: indicator?.markStrokeWidth ?? size.shortestSide / 10,
          progress: 1,
          textDirection: Directionality.maybeOf(context),
        ),
      );
    }
    return RawSurface(
      style: style.copyWith(
        accessibility: () =>
            controlAccessibilityOf(style: style, role: SemanticRole.radio, label: widget.semanticLabel),
      ),
      onTap: _isActive ? _select : null,
      isEnabled: widget.isEnabled,
      isSelected: widget.isSelected,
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
                isSelected: widget.isSelected,
              ),
            ),
            ListenableBuilder(
              listenable: _scale.listenable,
              builder: (_, child) => Transform.scale(scale: _scale.value, child: child),
              child: markWidget,
            ),
          ],
        ),
      ),
    );
  }

  static States<Fill> _colorFills(States<Color> colors) => colors.map(Fill.color);
}
