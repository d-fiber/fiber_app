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

import 'package:fiber_app/src/widgets/facets/interaction/accessibility/semantic_role.dart';
import 'package:fiber_app/src/widgets/facets/interaction/haptics/haptic_trigger.dart';
import 'package:fiber_app/src/widgets/facets/interaction/sound/sound_trigger.dart';
import 'package:fiber_app/src/widgets/raw/control/parts/control_feedback.dart';
import 'package:fiber_app/src/widgets/raw/control/parts/control_motion.dart';
import 'package:fiber_app/src/widgets/raw/control/parts/control_part.dart';
import 'package:fiber_app/src/widgets/raw/control/styles/switch_style.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/resolve_context.dart';
import 'package:fiber_app/src/widgets/style/state/active_states.dart';
import 'package:fiber_app/src/widgets/surface/raw_surface.dart';
import 'package:flutter/widgets.dart';

/// A switch that turns a setting on or off, drawn from its [style], that slides its thumb, vibrates and answers the
/// keyboard.
///
/// The app builds its `Switch` on it, generated into `lib/gen/widgets/control/switch.g.dart` from the switches of
/// its theme, one constructor per getter, so that a screen writes:
///
/// ```dart
/// Switch.standard(isOn: state.isDone, onChanged: provider.setDone, semanticLabel: S.task.done);
/// ```
///
/// A tap, a drag of the thumb past the middle, or the Space and Enter keys call [onChanged] with the new value; the
/// switch shows [isOn] until the screen gives it the new one. The indicator of the style gives the sizes, the size of
/// the switch of iOS when it gives none, and the parts give the fills, the outlines and the shadows. While on, the
/// switch and its parts take the `checked` layer of their facets.
final class RawSwitch extends StatefulWidget {
  /// Whether the switch is on.
  final bool isOn;

  /// Called with the new value; the switch does not answer when null.
  final void Function(bool isOn)? onChanged;

  /// The look and the behavior of the switch.
  final SwitchStyle style;

  /// Whether the switch answers; a disabled one takes the `disabled` values of its facets.
  final bool isEnabled;

  /// What a screen reader says of the switch, such as the setting it changes.
  final String? semanticLabel;

  /// The focus of the switch, one of its own when null.
  final FocusNode? focusNode;

  /// The size of the track when the style gives none: the one of the switch of iOS.
  static const Size defaultTrackSize = Size(51, 31);

  /// A switch that shows [isOn] in [style].
  const RawSwitch({
    required this.isOn,
    required this.onChanged,
    required this.style,
    super.key,
    this.isEnabled = true,
    this.semanticLabel,
    this.focusNode,
  });

  @override
  State<RawSwitch> createState() => _RawSwitchState();
}

final class _RawSwitchState extends State<RawSwitch> with SingleTickerProviderStateMixin {
  late final ControlMotion _position = ControlMotion(vsync: this, value: widget.isOn ? 1 : 0);
  final ControlFeedback _feedback = ControlFeedback();
  bool _isDragging = false;

  bool get _isActive => widget.isEnabled && widget.onChanged != null;

  @override
  void didUpdateWidget(RawSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isOn != widget.isOn && !_isDragging) _settle();
  }

  @override
  void dispose() {
    _position.dispose();
    _feedback.dispose();
    super.dispose();
  }

  void _settle() => _position.moveTo(
    target: widget.isOn ? 1 : 0,
    spec: widget.style.motion?.spatial,
    isReduced: MediaQuery.maybeDisableAnimationsOf(context) ?? false,
  );

  void _change(bool isOn) {
    _feedback.play(
      style: widget.style,
      haptic: isOn ? HapticTrigger.toggleOn : HapticTrigger.toggleOff,
      sound: isOn ? SoundTrigger.toggleOn : SoundTrigger.toggleOff,
    );
    widget.onChanged?.call(isOn);
  }

  void _dragStart(DragStartDetails details) => _isDragging = true;

  void _dragUpdate({required DragUpdateDetails details, required double travel}) {
    if (travel <= 0) return;
    final isRtl = Directionality.maybeOf(context) == TextDirection.rtl;
    final delta = (details.primaryDelta ?? 0) / travel;
    _position.jumpTo((_position.value + (isRtl ? -delta : delta)).clamp(0, 1));
  }

  void _dragEnd(DragEndDetails details) {
    _isDragging = false;
    final isOn = _position.value >= 0.5;
    if (isOn != widget.isOn) {
      _change(isOn);
    }
    if (mounted) _settle();
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.style;
    final indicator = style.indicator;
    final states = ActiveStates(isEnabled: widget.isEnabled, isChecked: widget.isOn);
    final resolve = ResolveContext(states: states);
    final trackSize =
        indicator?.trackSize ?? _sizeOf(width: style.track?.sizing?.width, height: style.track?.sizing?.height);
    final track = trackSize ?? RawSwitch.defaultTrackSize;
    final inset = indicator?.thumbInset ?? 2;
    final thumbSide = track.height - inset * 2;
    final thumb =
        indicator?.thumbSize?.resolve(resolve) ??
        _sizeOf(width: style.thumb?.sizing?.width, height: style.thumb?.sizing?.height) ??
        Size(thumbSide, thumbSide);
    final travel = track.width - inset * 2 - thumb.width;
    final motion = style.motion;
    final body = SizedBox(
      width: track.width,
      height: track.height,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Positioned.fill(
            child: ControlPart(
              style: style.track,
              size: track,
              fill: indicator?.trackFill,
              motion: motion,
              isEnabled: widget.isEnabled,
              isChecked: widget.isOn,
            ),
          ),
          if ((indicator?.isOnOffLabelsShown ?? false) && style.mark != null)
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: inset + thumb.width / 2),
              child: Align(
                alignment: widget.isOn ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd,
                child: ControlPart(
                  style: style.mark,
                  motion: motion,
                  isEnabled: widget.isEnabled,
                  isChecked: widget.isOn,
                ),
              ),
            ),
          ListenableBuilder(
            listenable: _position.listenable,
            builder: (_, child) => Align(
              alignment: AlignmentDirectional.lerp(
                AlignmentDirectional.centerStart,
                AlignmentDirectional.centerEnd,
                _position.value,
              )!,
              child: child,
            ),
            child: Padding(
              padding: EdgeInsets.all(inset),
              child: ControlPart(
                style: style.thumb,
                size: thumb,
                fill: indicator?.thumbFill,
                motion: motion,
                isEnabled: widget.isEnabled,
                isChecked: widget.isOn,
              ),
            ),
          ),
        ],
      ),
    );
    return RawSurface(
      style: style.copyWith(
        accessibility: () =>
            controlAccessibilityOf(style: style, role: SemanticRole.toggle, label: widget.semanticLabel),
      ),
      onTap: _isActive ? () => _change(!widget.isOn) : null,
      isEnabled: widget.isEnabled,
      isChecked: widget.isOn,
      focusNode: widget.focusNode,
      child: GestureDetector(
        onHorizontalDragStart: _isActive ? _dragStart : null,
        onHorizontalDragUpdate: _isActive ? (details) => _dragUpdate(details: details, travel: travel) : null,
        onHorizontalDragEnd: _isActive ? _dragEnd : null,
        child: body,
      ),
    );
  }

  static Size? _sizeOf({required double? width, required double? height}) =>
      width == null || height == null ? null : Size(width, height);
}
