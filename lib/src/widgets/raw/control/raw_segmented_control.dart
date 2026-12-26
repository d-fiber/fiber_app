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

import 'package:fiber_app/src/widgets/facets/content/separator/separator_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/accessibility/accessibility_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/accessibility/semantic_role.dart';
import 'package:fiber_app/src/widgets/facets/interaction/haptics/haptic_trigger.dart';
import 'package:fiber_app/src/widgets/facets/interaction/sound/sound_trigger.dart';
import 'package:fiber_app/src/widgets/raw/control/parts/control_feedback.dart';
import 'package:fiber_app/src/widgets/raw/control/parts/control_motion.dart';
import 'package:fiber_app/src/widgets/raw/control/parts/control_part.dart';
import 'package:fiber_app/src/widgets/raw/control/segment.dart';
import 'package:fiber_app/src/widgets/raw/control/styles/segmented_control_style.dart';
import 'package:fiber_app/src/widgets/surface/raw_surface.dart';
import 'package:fiber_app/src/widgets/surface/surface_style.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// A row of segments, one of them selected, drawn from its [style], whose thumb slides to the segment picked.
///
/// The app builds its `SegmentedControl` on it, generated into `lib/gen/widgets/control/segmented_control.g.dart`
/// from the segmented controls of its theme, one constructor per getter, so that a screen writes:
///
/// ```dart
/// SegmentedControl.standard(
///   segments: <Segment>[Segment(label: S.tasks.all), Segment(label: S.tasks.done)],
///   selectedIndex: state.filter.index,
///   onSelected: provider.filterAt,
/// );
/// ```
///
/// Every segment is as wide as the widest one. A tap on a segment, the Space and Enter keys on a focused one, or the
/// arrow keys call [onSelected] with its index; the control shows [selectedIndex] until the screen gives it the new
/// one. The frame takes the sizing, the spacing, the outline and the fill of the style; the segments their part, in
/// the `selected` layer for the selected one; the thumb glides under the selected segment as the spatial motion of
/// the style says; the dividers draw the lines between the segments.
///
/// With no [selectedIndex], no segment is selected and no thumb shows: the control is a row of actions, each tap
/// calling [onSelected], such as a row of quick replies.
final class RawSegmentedControl extends StatefulWidget {
  /// The segments, in their order.
  final List<Segment> segments;

  /// The index of the selected segment in [segments], or null when none is selected.
  final int? selectedIndex;

  /// Called with the index of the segment the user picks; the control does not answer when null.
  final void Function(int index)? onSelected;

  /// The look and the behavior of the control.
  final SegmentedControlStyle style;

  /// Whether the control answers; a disabled one takes the `disabled` values of its facets.
  final bool isEnabled;

  /// What a screen reader says of the whole control, such as what it filters.
  final String? semanticLabel;

  /// The focus around the segments, which the arrow keys move within; one of its own when null.
  final FocusNode? focusNode;

  /// A segmented control that shows [segments] in [style], the one at [selectedIndex] selected.
  const RawSegmentedControl({
    required this.segments,
    required this.selectedIndex,
    required this.onSelected,
    required this.style,
    super.key,
    this.isEnabled = true,
    this.semanticLabel,
    this.focusNode,
  });

  @override
  State<RawSegmentedControl> createState() => _RawSegmentedControlState();
}

final class _RawSegmentedControlState extends State<RawSegmentedControl> with SingleTickerProviderStateMixin {
  late final ControlMotion _position = ControlMotion(vsync: this, value: (widget.selectedIndex ?? 0).toDouble());
  final ControlFeedback _feedback = ControlFeedback();
  final List<FocusNode> _nodes = <FocusNode>[];

  bool get _isActive => widget.isEnabled && widget.onSelected != null;

  @override
  void didUpdateWidget(RawSegmentedControl oldWidget) {
    super.didUpdateWidget(oldWidget);
    final selected = widget.selectedIndex;
    if (oldWidget.selectedIndex == selected || selected == null) return;
    if (oldWidget.selectedIndex == null) return _position.jumpTo(selected.toDouble());
    _position.moveTo(
      target: selected.toDouble(),
      spec: widget.style.motion?.spatial,
      isReduced: MediaQuery.maybeDisableAnimationsOf(context) ?? false,
    );
  }

  @override
  void dispose() {
    _position.dispose();
    _feedback.dispose();
    for (final node in _nodes) {
      node.dispose();
    }
    super.dispose();
  }

  FocusNode _nodeAt(int index) {
    while (_nodes.length <= index) {
      _nodes.add(FocusNode(debugLabel: 'Segment ${_nodes.length}'));
    }
    return _nodes[index];
  }

  void _select(int index) {
    if (!_isActive || index < 0 || index >= widget.segments.length || index == widget.selectedIndex) return;
    _feedback.play(style: widget.style, haptic: HapticTrigger.select, sound: SoundTrigger.tap);
    widget.onSelected?.call(index);
  }

  void _step(int delta) {
    final isRtl = Directionality.maybeOf(context) == TextDirection.rtl;
    final step = isRtl ? -delta : delta;
    final selected = widget.selectedIndex;
    final index = selected == null ? (step > 0 ? 0 : widget.segments.length - 1) : selected + step;
    if (index < 0 || index >= widget.segments.length) return;
    _select(index);
    _nodeAt(index).requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.style;
    final segments = widget.segments;
    final count = segments.length;
    final row = Row(
      children: <Widget>[
        for (var index = 0; index < count; index++)
          Expanded(
            child: _segment(index: index, segment: segments[index]),
          ),
      ],
    );
    final content = IntrinsicWidth(
      child: Stack(
        children: <Widget>[
          if (count > 0 && widget.selectedIndex != null)
            Positioned.fill(
              child: ListenableBuilder(
                listenable: _position.listenable,
                builder: (_, child) => Align(
                  alignment: AlignmentDirectional(count == 1 ? 0 : -1 + 2 * _position.value / (count - 1), 0),
                  child: child,
                ),
                child: FractionallySizedBox(
                  widthFactor: 1 / count,
                  heightFactor: 1,
                  child: ControlPart(
                    style: style.thumb,
                    motion: style.motion,
                    isEnabled: widget.isEnabled,
                    isSelected: true,
                  ),
                ),
              ),
            ),
          Positioned.fill(child: _dividers(count)),
          row,
        ],
      ),
    );
    return RawSurface(
      style: SurfaceStyle(
        sizing: style.sizing,
        spacing: style.spacing,
        shape: style.shape,
        background: style.background,
        border: style.border,
        effects: style.effects,
        motion: style.motion,
        accessibility: controlAccessibilityOf(
          style: style,
          role: SemanticRole.radioGroup,
          label: widget.semanticLabel,
        ).merge(const AccessibilityFacet(isContainer: true)),
      ),
      isEnabled: widget.isEnabled,
      child: CallbackShortcuts(
        bindings: <ShortcutActivator, VoidCallback>{
          const SingleActivator(LogicalKeyboardKey.arrowRight): () => _step(1),
          const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _step(-1),
        },
        child: Focus(
          focusNode: widget.focusNode,
          skipTraversal: true,
          child: DefaultTextStyle.merge(textAlign: TextAlign.center, child: content),
        ),
      ),
    );
  }

  Widget _segment({required int index, required Segment segment}) {
    final style = widget.style;
    final part = style.segment;
    final isSelected = index == widget.selectedIndex;
    final icon = segment.icon;
    final gap = part?.spacing?.gap ?? 0;
    return RawSurface(
      style: SurfaceStyle(
        spacing: part?.spacing,
        typography: part?.typography,
        foreground: part?.foreground,
        feedback: part?.feedback,
        focusRing: style.focusRing,
        motion: style.motion,
        pointer: style.pointer,
        keyboard: style.keyboard,
        accessibility: AccessibilityFacet(role: SemanticRole.radio, label: segment.label),
      ),
      onTap: _isActive ? () => _select(index) : null,
      isEnabled: widget.isEnabled,
      isSelected: isSelected,
      focusNode: _nodeAt(index),
      tooltip: segment.tooltip,
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (icon != null) ...<Widget>[icon, SizedBox(width: gap)],
            Flexible(child: Text(segment.label)),
          ],
        ),
      ),
    );
  }

  Widget _dividers(int count) {
    final separator = widget.style.divider?.separator;
    if (separator == null || count < 2) return const SizedBox.shrink();
    return Row(
      children: <Widget>[
        for (var index = 0; index < count; index++)
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: index == count - 1
                  ? null
                  : _divider(
                      separator: separator,
                      isHidden: _isHiddenAfter(index: index, separator: separator),
                    ),
            ),
          ),
      ],
    );
  }

  bool _isHiddenAfter({required int index, required SeparatorFacet separator}) =>
      (separator.isHiddenNextToActive ?? false) && (index == widget.selectedIndex || index + 1 == widget.selectedIndex);

  Widget _divider({required SeparatorFacet separator, required bool isHidden}) => Padding(
    padding: EdgeInsets.only(top: separator.indent ?? 0, bottom: separator.endIndent ?? 0),
    child: Opacity(
      opacity: isHidden ? 0 : 1,
      child: SizedBox(
        width: separator.thickness ?? 1,
        height: double.infinity,
        child: ColoredBox(color: separator.color ?? const Color(0x00000000)),
      ),
    ),
  );
}
