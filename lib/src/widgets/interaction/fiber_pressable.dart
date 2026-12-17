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

import 'dart:async';

import 'package:fiber_app/src/app/platform/fiber_platform_family.dart';
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:fiber_app/src/widgets/interaction/styled_surface.dart';
import 'package:fiber_app/src/widgets/pointer/click_cursor.dart';
import 'package:fiber_app/src/widgets/style/interaction/haptics/fiber_haptic_trigger.dart';
import 'package:fiber_app/src/widgets/style/state/fiber_active_states.dart';
import 'package:fiber_app/src/widgets/surface/fiber_surface_style.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// A surface that answers a tap, a double tap and a long press, such as a
/// row of a list or a card, with a color laid over it while it is pressed,
/// hovered by the mouse or focused by the keyboard.
///
/// It has no look of its own: the app builds its `Pressable` on it,
/// generated into `lib/gen/widgets/interaction/pressable.g.dart` by
/// `dart run fiber_app:build`, which lays the `pressed`, `hovered` and
/// `focused` colors of the interaction of its theme, fades in its
/// `disabled` opacity and keeps the smallest target of the system, so
/// that a screen writes:
///
/// ```dart
/// Pressable(onTap: () => provider.open(task), radius: Theme.radii.medium, child: TaskRow(task: task));
/// ```
///
/// and reaches `FiberPressable` only for colors the theme has no name for:
///
/// ```dart
/// FiberPressable(onTap: openCart, pressedColor: Theme.colors.action.primary.withValues(alpha: 0.2), child: cart);
/// ```
///
/// It answers each family of devices in its own way. On a phone, a tap
/// makes it vibrate briefly, and nothing follows a mouse. On a computer and
/// in a browser, which have no vibration to give, the mouse shows [cursor]
/// over it, a hand by default, and [disabledCursor], the arrow by default,
/// over a disabled one:
///
/// ```dart
/// FiberPressable(onTap: save, isEnabled: isValid, disabledCursor: SystemMouseCursors.forbidden, child: label);
/// ```
///
/// The keyboard reaches it with Tab and runs [onTap] with Enter or Space,
/// and a screen reader reads it as a button. With [onDoubleTap] set, a tap
/// is only reported once the time for a second tap has passed.
///
/// Without any action, or with [isEnabled] false, it does not react: a
/// disabled surface is drawn at [disabledOpacity] and the keyboard skips
/// it.
///
/// A [style] gives the same values from the theme: the color of its
/// background, the colors of the first overlay of its feedback, its shape,
/// its width and height, the smallest target of the system when its sizing
/// keeps it, its opacity once disabled, its haptics and its cursors each win
/// over the parameter they replace when the style sets them. The generated
/// `Pressable` passes the surfaces of the theme this way:
///
/// ```dart
/// FiberPressable(style: Theme.surfaces.card, onTap: provider.open, child: row);
/// ```
final class FiberPressable extends StatefulWidget {
  /// The content, drawn over [color] and under the color of the state.
  final Widget child;

  /// Called on a tap, and when the keyboard activates the surface.
  final VoidCallback? onTap;

  /// Called on a double tap.
  final VoidCallback? onDoubleTap;

  /// Called on a long press.
  final VoidCallback? onLongPress;

  /// Called when a press that may become a tap starts, before the surface
  /// shows [pressedColor].
  final VoidCallback? onTapDown;

  /// Called when the pointer that pressed the surface is lifted on it,
  /// before [onTap].
  final VoidCallback? onTapUp;

  /// Called when a press ends without a tap: the pointer left the surface,
  /// a scroll took over, or the press became a long press.
  final VoidCallback? onTapCancel;

  /// The color under [child], none when null.
  final Color? color;

  /// The color laid over [child] while the surface is pressed.
  final Color pressedColor;

  /// The color laid over [child] while the mouse is over the surface.
  final Color hoveredColor;

  /// The color laid over [child] while the surface has the focus of the
  /// keyboard.
  final Color focusedColor;

  /// The width of the surface, the width of [child] when null.
  final double? width;

  /// The height of the surface, the height of [child] when null.
  final double? height;

  /// The radius of the corners the surface and its colors are cut to.
  final double radius;

  /// The smallest side of the surface, in logical pixels, so that a small
  /// [child], such as an icon, is still easy to hit; [child] stays in its
  /// center.
  final double minSize;

  /// Whether the surface answers; a disabled one is drawn at
  /// [disabledOpacity].
  final bool isEnabled;

  /// The opacity of a disabled surface, from 0, invisible, to 1, opaque.
  final double disabledOpacity;

  /// Whether a tap, a double tap or a long press makes a phone vibrate
  /// briefly.
  final bool isHapticFeedbackOn;

  /// The cursor the mouse shows over the surface on a computer and in a
  /// browser; a phone shows none.
  final MouseCursor cursor;

  /// The cursor the mouse shows over a disabled surface on a computer and
  /// in a browser, such as [SystemMouseCursors.forbidden]; a phone shows
  /// none.
  final MouseCursor disabledCursor;

  /// The look of the surface, whose facets win over the parameters above
  /// when they set a value; none when null.
  final FiberSurfaceStyle? style;

  /// A surface around [child] that answers the actions it is given.
  const FiberPressable({
    required this.child,
    super.key,
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.onTapDown,
    this.onTapUp,
    this.onTapCancel,
    this.color,
    this.pressedColor = const Color(0x00000000),
    this.hoveredColor = const Color(0x00000000),
    this.focusedColor = const Color(0x00000000),
    this.width,
    this.height,
    this.radius = 0,
    this.minSize = 0,
    this.isEnabled = true,
    this.disabledOpacity = 0.5,
    this.isHapticFeedbackOn = true,
    this.cursor = SystemMouseCursors.click,
    this.disabledCursor = SystemMouseCursors.basic,
    this.style,
  });

  /// Whether an action is given, which turns the surface into a button.
  bool get _hasAction =>
      onTap != null ||
      onDoubleTap != null ||
      onLongPress != null ||
      onTapDown != null ||
      onTapUp != null ||
      onTapCancel != null;

  @override
  State<FiberPressable> createState() => _FiberPressableState();
}

/// The state of a [FiberPressable]: whether it is pressed, hovered or
/// focused, which picks the color laid over it.
///
/// On a computer and in a browser, it follows the mouse and the keyboard
/// with one detector, which also sets the cursor. A phone has no mouse: the
/// surface only follows the focus of a keyboard there, with no cursor at
/// all.
final class _FiberPressableState extends State<FiberPressable> {
  bool _isPressed = false;
  bool _isHovered = false;
  bool _isFocused = false;

  /// Whether the keyboard drives the focus, so that a focused surface
  /// shows it; a touch hides it again.
  bool _isKeyboardFocus = FocusManager.instance.highlightMode == FocusHighlightMode.traditional;

  bool get _isActive => widget.isEnabled && widget._hasAction;

  StyledSurface? get _styled => switch (widget.style) {
    final style? => StyledSurface(style),
    null => null,
  };

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addHighlightModeListener(_followHighlightMode);
  }

  @override
  void dispose() {
    FocusManager.instance.removeHighlightModeListener(_followHighlightMode);
    super.dispose();
  }

  void _followHighlightMode(FocusHighlightMode mode) =>
      _show(() => _isKeyboardFocus = mode == FocusHighlightMode.traditional);

  @override
  void didUpdateWidget(FiberPressable oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isActive) {
      _isPressed = false;
      _isHovered = false;
    }
  }

  /// The color laid over the child: pressed first, then focused, then
  /// hovered, from the overlay of the style when it has one.
  Color get _overlay {
    if (!_isActive) return const Color(0x00000000);
    final isFocused = _isFocused && _isKeyboardFocus;
    if (_styled?.overlay != null) {
      final states = FiberActiveStates(isPressed: _isPressed, isFocusVisible: isFocused, isHovered: _isHovered);
      return _styled?.overlayIn(states) ?? const Color(0x00000000);
    }
    if (_isPressed) return widget.pressedColor;
    if (isFocused) return widget.focusedColor;
    if (_isHovered) return widget.hoveredColor;
    return const Color(0x00000000);
  }

  void _setPressed(bool isPressed) {
    if (_isPressed != isPressed) setState(() => _isPressed = isPressed);
  }

  /// Applies [change] to the hover or the focus, which the surface reports
  /// as it gains or loses them.
  void _show(VoidCallback change) {
    if (mounted) setState(change);
  }

  /// Makes a phone vibrate for [trigger], as the haptics of the style say,
  /// or briefly when the surface asks for it.
  void _vibrate(FiberHapticTrigger trigger) {
    if (ShownTheme.current.family != FiberPlatformFamily.mobile) return;
    final styled = _styled;
    if (styled != null && styled.hasHaptics) {
      unawaited(styled.hapticFor(trigger)?.play());
      return;
    }
    if (widget.isHapticFeedbackOn) HapticFeedback.mediumImpact();
  }

  void _onTapDown(TapDownDetails _) {
    widget.onTapDown?.call();
    _setPressed(true);
  }

  void _onTapUp(TapUpDetails _) {
    widget.onTapUp?.call();
    _setPressed(false);
  }

  void _onTapCancel() {
    widget.onTapCancel?.call();
    _setPressed(false);
  }

  void _onTap() {
    _vibrate(FiberHapticTrigger.tap);
    widget.onTap?.call();
  }

  void _onDoubleTap() {
    _vibrate(FiberHapticTrigger.doubleTap);
    widget.onDoubleTap?.call();
  }

  void _onLongPress() {
    _vibrate(FiberHapticTrigger.longPress);
    widget.onLongPress?.call();
  }

  /// The cursor over the surface: [FiberPressable.cursor] while it
  /// answers, [FiberPressable.disabledCursor] while it is disabled, and the
  /// one of the widgets under it when it has no action.
  MouseCursor get _cursor {
    if (_isActive) return _styled?.cursor(isDisabled: false) ?? widget.cursor;
    return widget._hasAction ? _styled?.cursor(isDisabled: true) ?? widget.disabledCursor : MouseCursor.defer;
  }

  void _activate() {
    if (widget.onTap != null) _onTap();
  }

  @override
  Widget build(BuildContext context) {
    final isActive = _isActive;
    final styled = _styled;
    final minSize = styled?.minSize ?? widget.minSize;
    final content = DecoratedBox(
      decoration: BoxDecoration(color: styled?.color ?? widget.color),
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(color: _overlay),
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: minSize, minHeight: minSize),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: SizedBox(
              width: styled?.width ?? widget.width,
              height: styled?.height ?? widget.height,
              child: widget.child,
            ),
          ),
        ),
      ),
    );
    final surface = switch (styled?.shape) {
      final shape? => ClipPath(
        clipper: ShapeBorderClipper(shape: shape.toBorder(), textDirection: Directionality.maybeOf(context)),
        child: content,
      ),
      null => ClipRRect(borderRadius: BorderRadius.circular(widget.radius), child: content),
    };
    final gestures = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: isActive ? _onTapDown : null,
      onTapUp: isActive ? _onTapUp : null,
      onTapCancel: isActive ? _onTapCancel : null,
      onTap: isActive && widget.onTap != null ? _onTap : null,
      onDoubleTap: isActive && widget.onDoubleTap != null ? _onDoubleTap : null,
      onLongPress: isActive && widget.onLongPress != null ? _onLongPress : null,
      child: Opacity(opacity: widget.isEnabled ? 1 : styled?.disabledOpacity ?? widget.disabledOpacity, child: surface),
    );
    final actions = <Type, Action<Intent>>{
      ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (_) => _activate()),
      ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(onInvoke: (_) => _activate()),
    };
    return Semantics(
      button: widget._hasAction,
      enabled: widget._hasAction ? widget.isEnabled : null,
      child: switch (isClickCursorShown) {
        false => Actions(
          actions: actions,
          child: Focus(
            canRequestFocus: isActive,
            skipTraversal: !isActive,
            onFocusChange: (isFocused) => _show(() => _isFocused = isFocused),
            child: gestures,
          ),
        ),
        true => FocusableActionDetector(
          enabled: isActive,
          mouseCursor: _cursor,
          actions: actions,
          onShowHoverHighlight: (isHovered) => _show(() => _isHovered = isHovered),
          onShowFocusHighlight: (isFocused) => _show(() => _isFocused = isFocused),
          child: gestures,
        ),
      },
    );
  }
}
