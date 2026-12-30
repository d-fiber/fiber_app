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
import 'dart:ui' show ImageFilter, LocaleStringAttribute, SpellOutStringAttribute, StringAttribute;

import 'package:clock/clock.dart';
import 'package:fiber_app/src/platform/platform_family.dart';
import 'package:fiber_app/src/theme/core/shown_theme.dart';
import 'package:fiber_app/src/values/design/color/fill.dart';
import 'package:fiber_app/src/values/design/geometry/edge.dart';
import 'package:fiber_app/src/widgets/facets/box/background/has_background.dart';
import 'package:fiber_app/src/widgets/facets/box/background/paint_area.dart';
import 'package:fiber_app/src/widgets/facets/box/border/has_border.dart';
import 'package:fiber_app/src/widgets/facets/box/focus_ring/focus_ring_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/focus_ring/focus_ring_trigger.dart';
import 'package:fiber_app/src/widgets/facets/box/focus_ring/has_focus_ring.dart';
import 'package:fiber_app/src/widgets/facets/box/shadow/has_shadow.dart';
import 'package:fiber_app/src/widgets/facets/box/sizing/has_sizing.dart';
import 'package:fiber_app/src/widgets/facets/box/sizing/intrinsic_size.dart';
import 'package:fiber_app/src/widgets/facets/box/sizing/size_mode.dart';
import 'package:fiber_app/src/widgets/facets/box/sizing/sizing_facet.dart';
import 'package:fiber_app/src/widgets/facets/box/spacing/has_spacing.dart';
import 'package:fiber_app/src/widgets/facets/box/spacing/inset_kind.dart';
import 'package:fiber_app/src/widgets/facets/box/spacing/safe_area_mode.dart';
import 'package:fiber_app/src/widgets/facets/box/spacing/spacing_facet.dart';
import 'package:fiber_app/src/widgets/facets/content/foreground/foreground_facet.dart';
import 'package:fiber_app/src/widgets/facets/content/foreground/has_foreground.dart';
import 'package:fiber_app/src/widgets/facets/content/typography/has_typography.dart';
import 'package:fiber_app/src/widgets/facets/content/typography/typography_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/color_adjust.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/effects_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/has_effects.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/mask_mode.dart';
import 'package:fiber_app/src/widgets/facets/effect/feedback/feedback_effect.dart';
import 'package:fiber_app/src/widgets/facets/effect/feedback/has_feedback.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/has_motion.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/motion_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/property_motion.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/reduced_motion.dart';
import 'package:fiber_app/src/widgets/facets/interaction/accessibility/accessibility_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/accessibility/has_accessibility.dart';
import 'package:fiber_app/src/widgets/facets/interaction/activation/activation_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/activation/has_activation.dart';
import 'package:fiber_app/src/widgets/facets/interaction/activation/pointer_pass_through.dart';
import 'package:fiber_app/src/widgets/facets/interaction/activation/trigger_phase.dart';
import 'package:fiber_app/src/widgets/facets/interaction/haptics/haptic_trigger.dart';
import 'package:fiber_app/src/widgets/facets/interaction/haptics/has_haptics.dart';
import 'package:fiber_app/src/widgets/facets/interaction/keyboard/activation_key.dart';
import 'package:fiber_app/src/widgets/facets/interaction/keyboard/has_keyboard.dart';
import 'package:fiber_app/src/widgets/facets/interaction/keyboard/keyboard_facet.dart';
import 'package:fiber_app/src/widgets/facets/interaction/pointer/has_pointer.dart';
import 'package:fiber_app/src/widgets/facets/interaction/pointer/pointer_facet.dart';
import 'package:fiber_app/src/widgets/motion/property_motions.dart';
import 'package:fiber_app/src/widgets/motion/surface_motion.dart';
import 'package:fiber_app/src/widgets/presence/raw_presence.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/pointer_kind.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/resolve_context.dart';
import 'package:fiber_app/src/widgets/style/context/sizing/size_class.dart';
import 'package:fiber_app/src/widgets/style/core/style.dart';
import 'package:fiber_app/src/widgets/style/core/style_scope.dart';
import 'package:fiber_app/src/widgets/style/state/active_states.dart';
import 'package:fiber_app/src/widgets/surface/feedback/surface_feedback.dart';
import 'package:fiber_app/src/widgets/surface/feedback/surface_haptics.dart';
import 'package:fiber_app/src/widgets/surface/look/surface_look.dart';
import 'package:fiber_app/src/widgets/surface/painting/fill_painting.dart';
import 'package:fiber_app/src/widgets/surface/painting/surface_back_painter.dart';
import 'package:fiber_app/src/widgets/surface/painting/surface_front_painter.dart';
import 'package:fiber_app/src/widgets/surface/painting/surface_paint.dart';
import 'package:fiber_app/src/widgets/surface/render/surface_hit_area.dart';
import 'package:fiber_app/src/widgets/surface/render/surface_min_content_width.dart';
import 'package:fiber_app/src/widgets/surface/render/surface_shape_clipper.dart';
import 'package:fiber_app/src/widgets/surface/render/surface_transform.dart';
import 'package:fiber_app/src/widgets/surface/surface_tooltip.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// The one engine that draws a surface from its style: a card, a row of a list, a tile, and later every button of
/// Fiber.
///
/// It reads each facet [style] declares and draws nothing for a facet left null, or keeps what the system does: a
/// [SurfaceStyle](../surface_style.dart) draws its size and its spaces, its shape and its background, its
/// border, its shadows, its focus ring, its effects, its feedback, its motion, its text and icons, its vibrations,
/// its cursor and tooltip, its keys and what a screen reader says of it:
///
/// ```dart
/// RawSurface(
///   style: const Surfaces().card,
///   onTap: provider.open,
///   child: TaskRow(task: task),
/// );
/// ```
///
/// Each state the surface is in, pressed, hovered, focused, disabled, loading, selected, picks the values of the
/// facets through `States`, and the surface moves from one look to the next along the motion of its style: the
/// shape and the transform along `spatial`, every other value along `effects`. When the system asks for less motion,
/// the values change at once, or fade when `reducedMotion` says so, the bounce does not play, a ripple shows as a
/// plain color, and the actions still run.
///
/// When the motion of its style sets `appear` or `disappear`, the surface comes in and goes out as a [RawPresence]
/// around it would, staggered by its place in a `RawPresenceList`; with `sizeChange`, it moves to a new size rather
/// than jump to it.
///
/// It answers each family of devices in its own way. On a phone, the haptics of the style play, and nothing follows a
/// mouse. On a computer and in a browser, the mouse shows the cursor of the style over it, a hand by default while it
/// answers and the arrow once disabled, [tooltip] shows as the mouse rests on it, and the shortcuts and the access
/// key of the style run [onTap]; nothing vibrates. The keyboard reaches it everywhere with Tab and runs [onTap] with
/// Enter or Space, and a screen reader reads it as a button once it has an action.
///
/// The highlight, the ripples and the glow of the feedback are laid over the content, cut to the outline. Facets that
/// only a widget made of several children reads, such as the gaps and the slots of the layout, are read by those
/// widgets, such as the buttons of Fiber.
final class RawSurface extends StatefulWidget {
  /// The content, drawn over the background and under the border, unless the border goes under it.
  final Widget child;

  /// The look and the behavior of the surface: only the facets it declares are read.
  final Style style;

  /// Called on a tap, and when the keyboard activates the surface.
  final VoidCallback? onTap;

  /// Called on a double tap.
  final VoidCallback? onDoubleTap;

  /// Called on a long press.
  final VoidCallback? onLongPress;

  /// Called when a press that may become a tap starts.
  final VoidCallback? onTapDown;

  /// Called when the pointer that pressed the surface is lifted on it, before [onTap].
  final VoidCallback? onTapUp;

  /// Called when a press ends without a tap: the pointer left, a scroll took over, or the press became a long press.
  final VoidCallback? onTapCancel;

  /// Called when the mouse comes over the surface, with true, and leaves it, with false.
  final ValueChanged<bool>? onHoverChanged;

  /// Called when the surface gains the focus, with true, and loses it, with false.
  final ValueChanged<bool>? onFocusChanged;

  /// Called when a press starts, with true, and ends, with false.
  final ValueChanged<bool>? onPressedChanged;

  /// Whether the surface answers; a disabled surface takes the `disabled` values of its facets.
  final bool isEnabled;

  /// Whether the surface is busy, such as a button waiting for its action: it does not answer and takes the
  /// `loading` values of its facets.
  final bool isLoading;

  /// Whether the surface is selected, which picks the `selected` layer of its facets.
  final bool isSelected;

  /// Whether the surface is checked, such as a switch turned on, which picks the `checked` layer of its facets.
  final bool isChecked;

  /// Whether the surface shows an error, which picks the `error` layer of its facets.
  final bool isError;

  /// Whether the surface is neither on nor off, which picks the `indeterminate` layer of its facets.
  final bool isIndeterminate;

  /// Whether what the surface opens is open, which picks the `open` layer of its facets.
  final bool isOpen;

  /// Whether the surface is being dragged, which picks the `dragged` values of its facets.
  final bool isDragged;

  /// Whether content scrolls under the surface, such as a bar at the top of a list, which picks the `scrolledUnder`
  /// values of its facets.
  final bool isScrolledUnder;

  /// The focus of the surface, one of its own when null.
  final FocusNode? focusNode;

  /// A text shown next to the surface while the mouse rests on it, on a computer and in a browser only, in the
  /// tooltip style of the pointer facet; a screen reader reads it on every device.
  final String? tooltip;

  /// A surface around [child] in [style].
  const RawSurface({
    required this.child,
    required this.style,
    super.key,
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.onTapDown,
    this.onTapUp,
    this.onTapCancel,
    this.onHoverChanged,
    this.onFocusChanged,
    this.onPressedChanged,
    this.isEnabled = true,
    this.isLoading = false,
    this.isSelected = false,
    this.isChecked = false,
    this.isError = false,
    this.isIndeterminate = false,
    this.isOpen = false,
    this.isDragged = false,
    this.isScrolledUnder = false,
    this.focusNode,
    this.tooltip,
  });

  /// Whether an action is given, which turns the surface into a button.
  bool get _isActionable =>
      onTap != null ||
      onDoubleTap != null ||
      onLongPress != null ||
      onTapDown != null ||
      onTapUp != null ||
      onTapCancel != null;

  @override
  State<RawSurface> createState() => _RawSurfaceState();
}

/// The state of a [RawSurface]: whether it is pressed, hovered or focused, the look it shows and moves toward, and
/// its feedback.
final class _RawSurfaceState extends State<RawSurface> with TickerProviderStateMixin {
  bool _isPressed = false;
  bool _isHovered = false;
  bool _isFocused = false;
  bool _isFocusWithin = false;

  /// Whether the keyboard drives the focus, so that a focused surface shows it; a touch hides it again.
  bool _isKeyboardFocus = FocusManager.instance.highlightMode == FocusHighlightMode.traditional;
  late final AnimationController _spatial = AnimationController(vsync: this, value: 1, duration: Duration.zero);
  late final AnimationController _effects = AnimationController(vsync: this, value: 1, duration: Duration.zero);
  AnimationController? _shimmer;
  SurfaceMotion _spatialMotion = SurfaceMotion.instant;
  SurfaceMotion _effectsMotion = SurfaceMotion.instant;
  late final PropertyMotions _properties = PropertyMotions(this);
  ActiveStates _movedStates = ActiveStates.none;
  SurfaceLook? _from;
  SurfaceLook? _to;
  late final SurfaceFeedback _feedback = SurfaceFeedback(this);
  final SurfaceHaptics _haptics = SurfaceHaptics();
  late final SurfaceImages _images = SurfaceImages(_repaint);
  FocusNode? _ownFocusNode;
  Timer? _pressDelay;
  Timer? _repeat;
  Timer? _singleTap;
  DateTime? _lastRun;
  DateTime? _lastTap;
  bool _isRepeated = false;
  bool _isKeyHandlerAdded = false;
  static const double _textScaleProbe = 16;

  Style get _style => widget.style;

  SizingFacet? get _sizing => switch (_style) {
    final HasSizing style => style.sizing,
    _ => null,
  };

  SpacingFacet? get _spacing => switch (_style) {
    final HasSpacing style => style.spacing,
    _ => null,
  };

  FocusRingFacet? get _focusRing => switch (_style) {
    final HasFocusRing style => style.focusRing,
    _ => null,
  };

  EffectsFacet? get _effectsFacet => switch (_style) {
    final HasEffects style => style.effects,
    _ => null,
  };

  ForegroundFacet? get _foreground => switch (_style) {
    final HasForeground style => style.foreground,
    _ => null,
  };

  TypographyFacet? get _typography => switch (_style) {
    final HasTypography style => style.typography,
    _ => null,
  };

  MotionFacet? get _motion => switch (_style) {
    final HasMotion style => style.motion,
    _ => null,
  };

  PointerFacet? get _pointer => switch (_style) {
    final HasPointer style => style.pointer,
    _ => null,
  };

  KeyboardFacet? get _keyboard => switch (_style) {
    final HasKeyboard style => style.keyboard,
    _ => null,
  };

  ActivationFacet? get _activation => switch (_style) {
    final HasActivation style => style.activation,
    _ => null,
  };

  AccessibilityFacet? get _accessibility => switch (_style) {
    final HasAccessibility style => style.accessibility,
    _ => null,
  };

  List<FeedbackEffect> get _feedbackEffects => switch (_style) {
    final HasFeedback style => style.feedback?.effects ?? const <FeedbackEffect>[],
    _ => const <FeedbackEffect>[],
  };

  PlatformFamily get _family => ShownTheme.current.family;

  bool get _isPointerFamily => _family.isPointerUsed;

  bool get _isActive => widget.isEnabled && !widget.isLoading && widget._isActionable;

  FocusNode get _focusNode => widget.focusNode ?? (_ownFocusNode ??= FocusNode(debugLabel: 'RawSurface'));

  /// The states the surface is in now.
  ActiveStates get _states {
    final isActive = _isActive;
    return ActiveStates(
      isEnabled: widget.isEnabled,
      isLoading: widget.isLoading,
      isPressed: isActive && _isPressed,
      isHovered: isActive && _isHovered,
      isFocused: _isFocused,
      isFocusVisible: _isFocused && _isKeyboardFocus,
      isFocusWithin: _isFocusWithin,
      isSelected: widget.isSelected,
      isChecked: widget.isChecked,
      isError: widget.isError,
      isIndeterminate: widget.isIndeterminate,
      isOpen: widget.isOpen,
      isDragged: widget.isDragged,
      isScrolledUnder: widget.isScrolledUnder,
    );
  }

  /// Whether the focus ring shows: the focus of the surface, or of a widget inside it when its trigger says so, given
  /// by the keyboard unless the ring shows for a tap too.
  bool get _isFocusRingShown {
    final ring = _focusRing;
    if (ring == null) return false;
    final isRingFocused = ring.trigger == FocusRingTrigger.within ? _isFocusWithin || _isFocused : _isFocused;
    return isRingFocused && (_isKeyboardFocus || (ring.isShownForPointerFocus ?? false));
  }

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addHighlightModeListener(_followHighlightMode);
    _syncKeyHandler();
  }

  @override
  void didUpdateWidget(RawSurface oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isActive) {
      _isPressed = false;
      _isHovered = false;
      _cancelRepeat();
    }
    _syncKeyHandler();
  }

  @override
  void dispose() {
    FocusManager.instance.removeHighlightModeListener(_followHighlightMode);
    if (_isKeyHandlerAdded) HardwareKeyboard.instance.removeHandler(_onKey);
    _pressDelay?.cancel();
    _repeat?.cancel();
    _singleTap?.cancel();
    _haptics.dispose();
    _images.dispose();
    _feedback.dispose();
    _shimmer?.dispose();
    _spatial.dispose();
    _effects.dispose();
    _properties.dispose();
    _ownFocusNode?.dispose();
    super.dispose();
  }

  void _repaint() {
    if (mounted) setState(() {});
  }

  void _show(VoidCallback change) {
    if (mounted) setState(change);
  }

  void _followHighlightMode(FocusHighlightMode mode) =>
      _show(() => _isKeyboardFocus = mode == FocusHighlightMode.traditional);

  /// Listens to the keys of the whole app while the style gives shortcuts or an access key, on a computer and in a
  /// browser.
  void _syncKeyHandler() {
    final keyboard = _keyboard;
    final isWanted =
        _isPointerFamily && ((keyboard?.shortcuts?.isNotEmpty ?? false) || (keyboard?.accessKey?.isNotEmpty ?? false));
    if (isWanted && !_isKeyHandlerAdded) {
      HardwareKeyboard.instance.addHandler(_onKey);
      _isKeyHandlerAdded = true;
    } else if (!isWanted && _isKeyHandlerAdded) {
      HardwareKeyboard.instance.removeHandler(_onKey);
      _isKeyHandlerAdded = false;
    }
  }

  bool _onKey(KeyEvent event) {
    if (!_isActive || !mounted || !(ModalRoute.of(context)?.isCurrent ?? true)) return false;
    final keyboard = _keyboard;
    final accessKey = keyboard?.accessKey;
    final activators = <ShortcutActivator>[
      ...?keyboard?.shortcuts,
      if (accessKey != null && accessKey.isNotEmpty) CharacterActivator(accessKey, alt: true),
    ];
    for (final activator in activators) {
      if (activator.accepts(event, HardwareKeyboard.instance)) {
        _activate();
        return true;
      }
    }
    return false;
  }

  void _setPressed(bool isPressed) {
    if (_isPressed == isPressed) return;
    setState(() => _isPressed = isPressed);
    widget.onPressedChanged?.call(isPressed);
  }

  void _vibrate(HapticTrigger trigger) {
    if (_family != PlatformFamily.mobile) return;
    _haptics.play(
      trigger: trigger,
      facet: switch (_style) {
        final HasHaptics style => style.haptics,
        _ => null,
      },
    );
  }

  Size get _size => context.size ?? Size.zero;

  /// Runs `onTap` unless the last run is closer than the least time between two runs.
  void _runTap() {
    final now = clock.now();
    final interval = _activation?.minTapInterval;
    final last = _lastRun;
    if (interval != null && last != null && now.difference(last) < interval) return;
    _lastRun = now;
    widget.onTap?.call();
  }

  void _onTapDown(TapDownDetails details) {
    widget.onTapDown?.call();
    _vibrate(HapticTrigger.pressDown);
    final delay = _activation?.pressDelay;
    if (delay == null || delay == Duration.zero) {
      _setPressed(true);
    } else {
      _pressDelay = Timer(delay, () {
        if (mounted) _setPressed(true);
      });
    }
    _feedback.pressDown(position: details.localPosition, size: _size);
    if (_activation?.triggerPhase == TriggerPhase.down && widget.onTap != null) {
      _vibrate(HapticTrigger.tap);
      _runTap();
    }
    _startRepeat();
  }

  void _onTapUp(TapUpDetails _) {
    widget.onTapUp?.call();
    _vibrate(HapticTrigger.release);
    _endPress();
  }

  void _onTapCancel() {
    widget.onTapCancel?.call();
    _endPress();
  }

  void _endPress() {
    _pressDelay?.cancel();
    _setPressed(false);
    _feedback.release();
    _cancelRepeat();
  }

  void _onTap() {
    final isRepeated = _isRepeated;
    _isRepeated = false;
    _feedback.bounce();
    if (_activation?.triggerPhase == TriggerPhase.down || isRepeated) return;
    if (_isDoubleTapOwned) {
      _tapForDouble();
      return;
    }
    _vibrate(HapticTrigger.tap);
    _runTap();
  }

  /// Whether the surface tells a double tap from a tap itself, as its activation asks for its own timeout or no
  /// wait.
  bool get _isDoubleTapOwned =>
      widget.onDoubleTap != null && (_activation?.doubleTapTimeout != null || _activation?.isDoubleTapWaited == false);

  void _tapForDouble() {
    final now = clock.now();
    final timeout = _activation?.doubleTapTimeout ?? kDoubleTapTimeout;
    final last = _lastTap;
    if (last != null && now.difference(last) <= timeout) {
      _lastTap = null;
      _singleTap?.cancel();
      _onDoubleTap();
      return;
    }
    _lastTap = now;
    if (_activation?.isDoubleTapWaited == false) {
      _vibrate(HapticTrigger.tap);
      _runTap();
      return;
    }
    _singleTap?.cancel();
    _singleTap = Timer(timeout, () {
      _lastTap = null;
      if (!mounted) return;
      _vibrate(HapticTrigger.tap);
      _runTap();
    });
  }

  void _onDoubleTap() {
    _vibrate(HapticTrigger.doubleTap);
    widget.onDoubleTap?.call();
  }

  void _onLongPress() {
    _cancelRepeat();
    _vibrate(HapticTrigger.longPress);
    widget.onLongPress?.call();
    _feedback.bounce();
  }

  void _startRepeat() {
    final repeat = _activation?.repeatWhileHeld;
    if (repeat == null || widget.onTap == null) return;
    _repeat?.cancel();
    _repeat = Timer(repeat.delay ?? kLongPressTimeout, () {
      if (!mounted) return;
      void run() {
        _isRepeated = true;
        _vibrate(HapticTrigger.tap);
        widget.onTap?.call();
      }

      run();
      _repeat = Timer.periodic(repeat.interval ?? const Duration(milliseconds: 100), (_) {
        if (mounted && _isActive) run();
      });
    });
  }

  void _cancelRepeat() {
    _repeat?.cancel();
    _repeat = null;
  }

  void _activate() {
    if (!_isActive || widget.onTap == null) return;
    _feedback.bounce();
    _vibrate(HapticTrigger.tap);
    _runTap();
  }

  void _onFocusChange(bool isFocused) {
    _show(() => _isFocused = isFocused);
    widget.onFocusChanged?.call(isFocused);
    final padding = _keyboard?.focusScrollPadding;
    if (isFocused && padding != null) {
      final box = context.findRenderObject();
      if (box is RenderBox && box.hasSize) {
        box.showOnScreen(
          rect: padding
              .resolve(Directionality.maybeOf(context) ?? TextDirection.ltr)
              .inflateRect(Offset.zero & box.size),
        );
      }
    }
  }

  void _onHover(bool isHovered) {
    if (_isHovered == isHovered) return;
    _show(() => _isHovered = isHovered);
    widget.onHoverChanged?.call(isHovered);
    if (!isHovered) _feedback.hover(null);
  }

  /// Moves toward [target], along the motion of the style, or at once when the system asks for less motion.
  void _moveTo({required SurfaceLook target, required bool isMotionReduced}) {
    final previous = _to;
    final states = _states;
    final movedStates = _movedStates;
    _movedStates = states;
    if (previous == null) {
      _from = target;
      _to = target;
      return;
    }
    if (previous == target) return;
    _from = _current;
    _to = target;
    final motion = _motion;
    final isFaded = motion?.reducedMotion == ReducedMotion.fade;
    final spatial = SurfaceMotion.of(motion?.spatial);
    final effects = SurfaceMotion.of(motion?.effects);
    _spatialMotion = isMotionReduced ? spatial.reduced(false) : spatial;
    _effectsMotion = isMotionReduced ? effects.reduced(isFaded) : effects;
    _spatialMotion.run(_spatial);
    _effectsMotion.run(_effects);
    _properties.move(
      motions: motion?.properties ?? const <PropertyMotion>[],
      from: movedStates,
      to: states,
      isMotionReduced: isMotionReduced,
      isFaded: isFaded,
    );
  }

  SurfaceLook get _current {
    final from = _from;
    final to = _to;
    if (from == null || to == null) return to ?? const SurfaceLook();
    return SurfaceLook.lerp(
      a: from,
      b: to,
      spatial: _spatialMotion.progressOf(_spatial),
      effects: _effectsMotion.progressOf(_effects),
      properties: _properties.progress,
    );
  }

  /// The context the facets are resolved in: the states, the size of the window, the size of the text and the
  /// scope of styles around the surface.
  ResolveContext _resolveContext(MediaQueryData? media) => ResolveContext(
    states: _states,
    windowClass: media == null ? null : SizeClass.ofWidth(media.size.width),
    orientation: media?.orientation,
    isAccessibilityTextSize: (media?.textScaler.scale(_textScaleProbe) ?? _textScaleProbe) / _textScaleProbe >= 1.35,
    pointerKind: _isPointerFamily ? PointerKind.mouse : PointerKind.touch,
    isMouseConnected: _isPointerFamily,
    isKeyboardConnected: _isPointerFamily,
    controlSize: StyleScope.controlSizeOf(context),
    density: StyleScope.densityOf(context),
  );

  void _syncShimmer(bool isMotionReduced) {
    final shimmer = _effectsFacet?.shimmer;
    if (shimmer == null || isMotionReduced) {
      _shimmer?.dispose();
      _shimmer = null;
      return;
    }
    final period = shimmer.period ?? const Duration(milliseconds: 1500);
    final controller = _shimmer ??= AnimationController(vsync: this, duration: period);
    if (controller.duration != period) controller.duration = period;
    if (!controller.isAnimating) controller.repeat();
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.maybeOf(context);
    final isMotionReduced = media?.disableAnimations ?? false;
    final direction = Directionality.maybeOf(context) ?? TextDirection.ltr;
    _moveTo(
      target: SurfaceLook.of(style: _style, context: _resolveContext(media), isFocusRingShown: _isFocusRingShown),
      isMotionReduced: isMotionReduced,
    );
    _feedback.update(effects: _feedbackEffects, isMotionReduced: isMotionReduced);
    _syncShimmer(isMotionReduced);
    final shimmer = _shimmer;
    final visual = ListenableBuilder(
      listenable: Listenable.merge(<Listenable>[_spatial, _effects, ..._properties.listenables, _feedback, ?shimmer]),
      builder: (_, content) => _visual(content: content!, direction: direction),
      child: widget.child,
    );
    final boxed = _boxed(visual: visual, media: media, direction: direction);
    return _present(
      _resized(
        surface: _interactive(boxed: boxed, media: media, direction: direction),
        isMotionReduced: isMotionReduced,
      ),
    );
  }

  /// [surface] moving to its new size along `sizeChange`, at once when the system asks for less motion.
  Widget _resized({required Widget surface, required bool isMotionReduced}) {
    final sizeChange = _motion?.sizeChange;
    if (sizeChange == null) return surface;
    final pace = SurfaceMotion.of(sizeChange);
    if (isMotionReduced || pace.duration == Duration.zero) return surface;
    return AnimatedSize(
      duration: pace.duration,
      curve: pace.asCurve,
      alignment: AlignmentDirectional.topStart,
      clipBehavior: Clip.none,
      child: surface,
    );
  }

  /// [surface] coming in and going out along `appear` and `disappear`, when the motion of the style sets them.
  Widget _present(Widget surface) {
    final motion = _motion;
    if (!hasPresence(motion)) return surface;
    return RawPresence(motion: motion, child: surface);
  }

  /// The look of the surface around [content]: transform, opacity, shadows and focus ring, backdrop, background and
  /// border, feedback, and the style of the text and the icons.
  Widget _visual({required Widget content, required TextDirection direction}) {
    final look = _current;
    final effects = _effectsFacet;
    final background = switch (_style) {
      final HasBackground style => style.background,
      _ => null,
    };
    final border = switch (_style) {
      final HasBorder style => style.border,
      _ => null,
    };
    final shadow = switch (_style) {
      final HasShadow style => style.shadow,
      _ => null,
    };
    final padding = _paddingOf(media: MediaQuery.maybeOf(context), direction: direction);
    final inset = switch (background?.area) {
      PaintArea.paddingBox => insetOfSides(look: look, textDirection: direction),
      PaintArea.contentBox => insetOfSides(look: look, textDirection: direction) + padding,
      _ => EdgeInsets.zero,
    };
    final surface = SurfacePaint(
      look: look,
      textDirection: direction,
      images: _images,
      focusRing: _focusRing,
      backgroundBlendMode: background?.blendMode,
      isBackgroundIsolated: background?.isIsolated ?? false,
      backgroundInset: inset,
      isBorderOverContent: border?.isPaintedOverContent ?? false,
      borderOffset: border?.offset ?? 0,
      rings: border?.rings ?? const [],
      isShadowKnockedOut: shadow?.isKnockedOut ?? false,
      shimmer: effects?.shimmer,
      shimmerProgress: _shimmer?.value ?? 0,
      spots: _feedback.spots,
      highlight: _feedback.highlight,
    );
    var inner = _content(content: content, look: look, padding: padding);
    final clip = effects?.clip ?? (look.shape == null ? Clip.none : Clip.antiAlias);
    if (clip != Clip.none) {
      inner = ClipPath(
        clipper: SurfaceShapeClipper(shape: look.shape, textDirection: direction),
        clipBehavior: clip,
        child: inner,
      );
    }
    final backdrop = look.backdrop;
    final isBackdropShown = backdrop != null && (backdrop.isEnabled ?? true) && (backdrop.blurSigma ?? 0) > 0;
    Widget painted;
    if (isBackdropShown) {
      painted = CustomPaint(
        painter: SurfaceBackPainter(surface: surface, isBackgroundPainted: false),
        foregroundPainter: SurfaceFrontPainter(surface: surface),
        child: ClipPath(
          clipper: SurfaceShapeClipper(shape: look.shape, textDirection: direction),
          child: BackdropFilter(
            filter: _backdropFilter(
              sigma: backdrop.blurSigma ?? 0,
              saturation: backdrop.saturation,
              brightness: backdrop.brightness,
            ),
            blendMode: backdrop.blendMode ?? BlendMode.srcOver,
            child: CustomPaint(
              painter: SurfaceBackPainter(
                surface: SurfacePaint(
                  look: SurfaceLook(
                    shape: look.shape,
                    fill: _withTint(fill: look.fill, tint: backdrop.tint),
                    shadows: look.shadows,
                  ),
                  textDirection: direction,
                  images: _images,
                  backgroundInset: inset,
                  shimmer: effects?.shimmer,
                  shimmerProgress: _shimmer?.value ?? 0,
                ),
                isOutsidePainted: false,
              ),
              child: inner,
            ),
          ),
        ),
      );
    } else {
      painted = CustomPaint(
        painter: SurfaceBackPainter(surface: surface),
        foregroundPainter: SurfaceFrontPainter(surface: surface),
        child: inner,
      );
    }
    final opacity = (look.opacity * _feedback.opacity).clamp(0.0, 1.0);
    return SurfaceTransform(
      transform: look.transform,
      extra: _feedback.transform,
      child: ScaleTransition(
        scale: _feedback.scale,
        child: Opacity(opacity: opacity, child: painted),
      ),
    );
  }

  /// [content] with the padding of the surface, the style of its text and icons, and the filters of its effects.
  Widget _content({required Widget content, required SurfaceLook look, required EdgeInsets padding}) {
    final spacing = _spacing;
    final typography = _typography;
    final foreground = _foreground;
    var child = content;
    final mask = look.mask;
    if (mask != null) {
      final direction = Directionality.maybeOf(context) ?? TextDirection.ltr;
      child = ShaderMask(
        shaderCallback: (rect) {
          final paint = paintOf(fill: mask.fill, rect: rect, textDirection: direction);
          return paint.shader ?? LinearGradient(colors: <Color>[paint.color, paint.color]).createShader(rect);
        },
        blendMode: mask.mode == MaskMode.luminance ? BlendMode.modulate : BlendMode.dstIn,
        child: child,
      );
    }
    final filter = look.imageFilter;
    if (filter != null) child = ImageFiltered(imageFilter: filter.toImageFilter(), child: child);
    final adjust = look.colorAdjust;
    if (adjust != null && !adjust.isIdentity) child = ColorFiltered(colorFilter: adjust.toColorFilter(), child: child);
    if (look.contentOpacity < 1) child = Opacity(opacity: look.contentOpacity.clamp(0.0, 1.0), child: child);
    final minScale = typography?.minTextScale;
    final maxScale = typography?.maxTextScale;
    if (minScale != null || maxScale != null) {
      child = MediaQuery.withClampedTextScaling(
        minScaleFactor: minScale ?? 0,
        maxScaleFactor: maxScale ?? double.infinity,
        child: child,
      );
    }
    final iconColor = look.iconColor ?? look.foregroundColor;
    if (iconColor != null ||
        look.iconSize != null ||
        look.iconFill != null ||
        look.iconWeight != null ||
        look.iconGrade != null ||
        look.iconOpticalSize != null ||
        foreground?.iconShadows != null ||
        foreground?.isIconTextScaled != null) {
      child = IconTheme.merge(
        data: IconThemeData(
          color: iconColor,
          size: look.iconSize,
          fill: look.iconFill,
          weight: look.iconWeight,
          grade: look.iconGrade,
          opticalSize: look.iconOpticalSize,
          shadows: foreground?.iconShadows,
          applyTextScaling: foreground?.isIconTextScaled,
        ),
        child: child,
      );
    }
    final textStyle = look.textStyle;
    final color = look.foregroundColor;
    if (textStyle != null || color != null || typography != null) {
      child = DefaultTextStyle.merge(
        style: (textStyle ?? const TextStyle()).copyWith(color: color),
        textAlign: typography?.textAlign,
        softWrap: typography?.isSoftWrapped,
        overflow: typography?.overflow,
        maxLines: typography?.maxLines,
        textWidthBasis: typography?.textWidthBasis,
        textHeightBehavior: typography?.textHeightBehavior,
        child: child,
      );
    }
    final alignment = spacing?.alignment;
    if (alignment != null) child = Align(alignment: alignment, widthFactor: 1, heightFactor: 1, child: child);
    if (padding != EdgeInsets.zero) child = Padding(padding: padding, child: child);
    return child;
  }

  /// The padding of the surface, the safe area of the system added when its spacing keeps it as a padding.
  EdgeInsets _paddingOf({required MediaQueryData? media, required TextDirection direction}) {
    final spacing = _spacing;
    final scale = _textScaleOf(media: media, isScaled: spacing?.isScaledWithText);
    final padding = (spacing?.padding?.resolve(direction) ?? EdgeInsets.zero) * scale;
    final safe = _safeAreaOf(media: media, direction: direction);
    return switch (spacing?.safeAreaMode) {
      SafeAreaMode.margin || SafeAreaMode.ignore => padding,
      _ => _atLeast(a: padding, b: safe),
    };
  }

  EdgeInsets _marginOf({required MediaQueryData? media, required TextDirection direction}) {
    final spacing = _spacing;
    final scale = _textScaleOf(media: media, isScaled: spacing?.isScaledWithText);
    final margin = (spacing?.margin?.resolve(direction) ?? EdgeInsets.zero) * scale;
    return spacing?.safeAreaMode == SafeAreaMode.margin
        ? _atLeast(
            a: margin,
            b: _safeAreaOf(media: media, direction: direction),
          )
        : margin;
  }

  /// The insets of the system the spacing keeps clear, on the edges it names; none when it names none.
  EdgeInsets _safeAreaOf({required MediaQueryData? media, required TextDirection direction}) {
    final spacing = _spacing;
    final edges = spacing?.safeAreaEdges;
    final kinds = spacing?.insetKinds;
    if (media == null || ((edges == null || edges.isEmpty) && (kinds == null || kinds.isEmpty))) return EdgeInsets.zero;
    final padding = (spacing?.isBottomPaddingKept ?? false) ? media.viewPadding : media.padding;
    var insets = EdgeInsets.zero;
    for (final kind in kinds ?? const <InsetKind>[InsetKind.systemBars, InsetKind.displayCutout]) {
      insets = _atLeast(
        a: insets,
        b: switch (kind) {
          InsetKind.systemBars => padding,
          InsetKind.statusBar => EdgeInsets.only(top: padding.top),
          InsetKind.navigationBar => EdgeInsets.only(bottom: padding.bottom),
          InsetKind.displayCutout => EdgeInsets.only(left: padding.left, right: padding.right),
          InsetKind.keyboard => EdgeInsets.only(bottom: media.viewInsets.bottom),
          InsetKind.systemGestures => media.systemGestureInsets,
        },
      );
    }
    if (edges != null && edges.isNotEmpty) {
      final isLtr = direction == TextDirection.ltr;
      insets = EdgeInsets.fromLTRB(
        edges.contains(isLtr ? Edge.start : Edge.end) ? insets.left : 0,
        edges.contains(Edge.top) ? insets.top : 0,
        edges.contains(isLtr ? Edge.end : Edge.start) ? insets.right : 0,
        edges.contains(Edge.bottom) ? insets.bottom : 0,
      );
    }
    final minimum = spacing?.safeAreaMinimum?.resolve(direction);
    return minimum == null ? insets : _atLeast(a: insets, b: minimum);
  }

  static EdgeInsets _atLeast({required EdgeInsets a, required EdgeInsets b}) => EdgeInsets.fromLTRB(
    a.left > b.left ? a.left : b.left,
    a.top > b.top ? a.top : b.top,
    a.right > b.right ? a.right : b.right,
    a.bottom > b.bottom ? a.bottom : b.bottom,
  );

  double _textScaleOf({required MediaQueryData? media, required bool? isScaled}) =>
      (isScaled ?? false) ? (media?.textScaler.scale(_textScaleProbe) ?? _textScaleProbe) / _textScaleProbe : 1;

  /// [visual] at the size of the style, within its margin.
  Widget _boxed({required Widget visual, required MediaQueryData? media, required TextDirection direction}) {
    final sizing = _sizing;
    final scale = _textScaleOf(media: media, isScaled: sizing?.isScaledWithText);
    double? scaled(double? value) => value == null ? null : value * scale;
    final minTarget = (sizing?.isMinTargetKept ?? false)
        ? ShownTheme.current.family.minTargetOn(ShownTheme.current.platform)
        : 0.0;
    final isWidthFilled = (sizing?.isExpanded ?? false) || sizing?.widthMode == SizeMode.fill;
    final width = isWidthFilled
        ? double.infinity
        : sizing?.widthMode == SizeMode.hug
        ? null
        : scaled(sizing?.width);
    final height = sizing?.heightMode == SizeMode.fill
        ? double.infinity
        : sizing?.heightMode == SizeMode.hug
        ? null
        : scaled(sizing?.height);
    var child = visual;
    final aspectRatio = sizing?.aspectRatio;
    if (aspectRatio != null && aspectRatio > 0) child = AspectRatio(aspectRatio: aspectRatio, child: child);
    if (width != null || height != null) child = SizedBox(width: width, height: height, child: child);
    final minWidth = _max(a: scaled(sizing?.minWidth) ?? 0, b: minTarget);
    final minHeight = _max(a: scaled(sizing?.minHeight) ?? 0, b: minTarget);
    if (minWidth > 0 || minHeight > 0) child = Center(widthFactor: 1, heightFactor: 1, child: child);
    final maxWidth = scaled(sizing?.maxWidth);
    final maxHeight = scaled(sizing?.maxHeight);
    if (minWidth > 0 || minHeight > 0 || maxWidth != null || maxHeight != null) {
      child = ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: minWidth,
          minHeight: minHeight,
          maxWidth: maxWidth ?? double.infinity,
          maxHeight: maxHeight ?? double.infinity,
        ),
        child: child,
      );
    }
    child = switch (sizing?.intrinsicWidth) {
      IntrinsicSize.minContent => SurfaceMinContentWidth(child: child),
      IntrinsicSize.maxContent || IntrinsicSize.fitContent => IntrinsicWidth(child: child),
      null => child,
    };
    if (sizing?.widthFactor != null || sizing?.heightFactor != null) {
      child = FractionallySizedBox(widthFactor: sizing?.widthFactor, heightFactor: sizing?.heightFactor, child: child);
    }
    if (sizing?.isShrinkWrapped ?? false) child = Align(widthFactor: 1, heightFactor: 1, child: child);
    final baseline = sizing?.baseline;
    if (baseline != null) child = Baseline(baseline: baseline, baselineType: TextBaseline.alphabetic, child: child);
    return child;
  }

  static double _max({required double a, required double b}) => a > b ? a : b;

  static ImageFilter _backdropFilter({
    required double sigma,
    required double? saturation,
    required double? brightness,
  }) {
    final blur = ImageFilter.blur(sigmaX: sigma, sigmaY: sigma);
    if (saturation == null && brightness == null) return blur;
    final adjust = ColorAdjust(saturation: saturation, brightness: brightness);
    return ImageFilter.compose(outer: adjust.toColorFilter(), inner: blur);
  }

  static Fill? _withTint({required Fill? fill, required Fill? tint}) {
    if (tint == null) return fill;
    if (fill == null) return tint;
    return Fill.layers(<Fill>[tint, fill]);
  }

  /// [boxed] with what makes it answer: the gestures and their activation, the mouse, the tooltip, the focus and the
  /// keys, what a screen reader says, and the margin around it all.
  Widget _interactive({required Widget boxed, required MediaQueryData? media, required TextDirection direction}) {
    final isActive = _isActive;
    final activation = _activation;
    final keyboard = _keyboard;
    final pointer = _pointer;
    final isPointer = _isPointerFamily;
    final isLongPressTimed = activation?.longPressDuration != null;
    final supported = activation?.allowedPointerKinds;
    Widget child = GestureDetector(
      behavior: activation?.hitTestBehavior ?? HitTestBehavior.opaque,
      excludeFromSemantics: activation?.isExcludedFromSemantics ?? false,
      supportedDevices: supported == null
          ? null
          : <PointerDeviceKind>{for (final kind in supported) ..._devicesOf(kind)},
      onTapDown: isActive ? _onTapDown : null,
      onTapUp: isActive ? _onTapUp : null,
      onTapCancel: isActive ? _onTapCancel : null,
      onTap: isActive && (widget.onTap != null || _isDoubleTapOwned) ? _onTap : null,
      onDoubleTap: isActive && widget.onDoubleTap != null && !_isDoubleTapOwned ? _onDoubleTap : null,
      onLongPress: isActive && widget.onLongPress != null && !isLongPressTimed ? _onLongPress : null,
      child: boxed,
    );
    if (isActive && widget.onLongPress != null && isLongPressTimed) {
      child = RawGestureDetector(
        gestures: <Type, GestureRecognizerFactory>{
          LongPressGestureRecognizer: GestureRecognizerFactoryWithHandlers<LongPressGestureRecognizer>(
            () => LongPressGestureRecognizer(duration: activation?.longPressDuration),
            (recognizer) => recognizer.onLongPress = _onLongPress,
          ),
        },
        child: child,
      );
    }
    final touchSlop = activation?.touchSlop;
    if (touchSlop != null && media != null) {
      child = MediaQuery(
        data: media.copyWith(gestureSettings: DeviceGestureSettings(touchSlop: touchSlop)),
        child: child,
      );
    }
    child = switch (activation?.pointerPassThrough) {
      PointerPassThrough.ignore => IgnorePointer(child: child),
      PointerPassThrough.absorb => AbsorbPointer(child: child),
      PointerPassThrough.none || null => child,
    };
    if (isPointer) {
      final isGlowing = _feedbackEffects.any((effect) => effect is PointerGlowFeedback);
      child = MouseRegion(
        cursor: _cursor,
        opaque: pointer?.isOpaque ?? true,
        onEnter: (_) => _onHover(_isActive),
        onExit: (_) => _onHover(false),
        onHover: isGlowing && isActive ? (event) => _feedback.hover(event.localPosition) : null,
        child: child,
      );
      final message = widget.tooltip;
      if (message != null && message.isNotEmpty) {
        child = withSurfaceTooltip(context: context, message: message, style: pointer?.tooltip, child: child);
      }
    }
    final actions = <Type, Action<Intent>>{
      ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (_) => _activate()),
      ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(onInvoke: (_) => _activate()),
    };
    child = Actions(
      actions: actions,
      child: Focus(
        focusNode: _focusNode,
        canRequestFocus: isActive && (keyboard?.isFocusable ?? true),
        skipTraversal: !isActive || (keyboard?.isSkippedInTraversal ?? false),
        autofocus: keyboard?.isAutofocused ?? false,
        descendantsAreFocusable: keyboard?.isDescendantFocusable ?? true,
        onFocusChange: _onFocusChange,
        child: child,
      ),
    );
    final keys = keyboard?.activationKeys;
    if (keys != null) {
      child = Shortcuts(
        shortcuts: <ShortcutActivator, Intent>{
          for (final key in ActivationKey.values)
            key.activator: keys.contains(key) ? const ActivateIntent() : const DoNothingAndStopPropagationIntent(),
        },
        child: child,
      );
    }
    final order = keyboard?.focusOrder;
    if (isPointer && order != null) child = FocusTraversalOrder(order: NumericFocusOrder(order), child: child);
    if (_focusRing?.trigger == FocusRingTrigger.within) {
      child = Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onFocusChange: (hasFocus) => _show(() => _isFocusWithin = hasFocus),
        child: child,
      );
    }
    child = _semantics(child);
    final sizing = _sizing;
    final hitInsets = sizing?.hitInsets;
    final hitShape = sizing?.hitShape;
    if (hitInsets != null || hitShape != null) {
      child = SurfaceHitArea(insets: hitInsets ?? EdgeInsets.zero, shape: hitShape, child: child);
    }
    final margin = _marginOf(media: media, direction: direction);
    if (margin != EdgeInsets.zero) child = Padding(padding: margin, child: child);
    final flex = sizing?.flex;
    if (flex != null) child = Flexible(flex: flex, fit: sizing?.flexFit ?? FlexFit.loose, child: child);
    return child;
  }

  static List<PointerDeviceKind> _devicesOf(PointerKind kind) => switch (kind) {
    PointerKind.touch => const <PointerDeviceKind>[PointerDeviceKind.touch, PointerDeviceKind.unknown],
    PointerKind.mouse => const <PointerDeviceKind>[PointerDeviceKind.mouse],
    PointerKind.stylus => const <PointerDeviceKind>[PointerDeviceKind.stylus, PointerDeviceKind.invertedStylus],
    PointerKind.trackpad => const <PointerDeviceKind>[PointerDeviceKind.trackpad],
  };

  /// The cursor over the surface: the one of the style for its state, else a hand while it answers, the arrow while
  /// it is disabled, the wait cursor while it loads, and the one of the widgets under it when it has no action.
  MouseCursor get _cursor {
    final cursor = _pointer?.cursor?.resolve(ResolveContext(states: _states));
    if (cursor != null && widget._isActionable) return cursor;
    if (!widget._isActionable) return MouseCursor.defer;
    if (widget.isLoading) return SystemMouseCursors.wait;
    return _isActive ? SystemMouseCursors.click : SystemMouseCursors.basic;
  }

  /// [child] with what a screen reader says of the surface: its role, its labels and the states worked out from
  /// those of the surface.
  Widget _semantics(Widget child) {
    final accessibility = _accessibility;
    final role = accessibility?.role;
    final isActionable = widget._isActionable;
    final isButton = role?.isButton ?? (role == null && isActionable);
    final label = accessibility?.label;
    final attributes = <StringAttribute>[
      if (label != null && (accessibility?.isSpelledOut ?? false))
        SpellOutStringAttribute(range: TextRange(start: 0, end: label.length)),
      if (label != null && accessibility?.labelLocale != null)
        LocaleStringAttribute(
          range: TextRange(start: 0, end: label.length),
          locale: accessibility!.labelLocale!,
        ),
    ];
    var inner = child;
    if (accessibility?.isExcludingChildren ?? false) inner = ExcludeSemantics(child: inner);
    Widget semantics = Semantics(
      container: accessibility?.isContainer ?? false,
      label: attributes.isEmpty ? label : null,
      attributedLabel: attributes.isEmpty || label == null ? null : AttributedString(label, attributes: attributes),
      hint: accessibility?.hint,
      value: accessibility?.value,
      tooltip: accessibility?.tooltip ?? widget.tooltip,
      button: isButton ? true : null,
      link: (role?.isLink ?? false) ? true : null,
      header: (role?.isHeader ?? false) ? true : null,
      image: (role?.isImage ?? false) ? true : null,
      textField: (role?.isTextField ?? false) ? true : null,
      slider: (role?.isSlider ?? false) ? true : null,
      keyboardKey: (role?.isKeyboardKey ?? false) ? true : null,
      inMutuallyExclusiveGroup: (role?.isInMutuallyExclusiveGroup ?? false) ? true : null,
      checked: (role?.isCheckable ?? false) ? !widget.isIndeterminate && (widget.isChecked || widget.isSelected) : null,
      mixed: (role?.isCheckable ?? false) && widget.isIndeterminate ? true : null,
      toggled: (role?.isToggle ?? false) ? widget.isChecked || widget.isSelected : null,
      role: role?.semanticsRole,
      headingLevel: accessibility?.headingLevel,
      liveRegion: accessibility?.isLiveRegion,
      sortKey: switch (accessibility?.sortKey) {
        final key? => OrdinalSortKey(key),
        null => null,
      },
      identifier: accessibility?.identifier,
      traversalParentIdentifier: accessibility?.traversalParent,
      traversalChildIdentifier: accessibility?.traversalChild,
      controlsNodes: switch (accessibility?.controls) {
        final controls? => controls.toSet(),
        null => null,
      },
      accessibilityFocusBlockType: (accessibility?.isAccessibilityFocusBlocked ?? false)
          ? AccessibilityFocusBlockType.blockNode
          : null,
      localeForSubtree: accessibility?.labelLocale,
      enabled: isActionable ? widget.isEnabled : null,
      selected: widget.isSelected && !(role?.isCheckable ?? false) && !(role?.isToggle ?? false) ? true : null,
      onTapHint: accessibility?.tapHint,
      onLongPressHint: accessibility?.longPressHint,
      onTap: accessibility?.tapHint != null && _isActive && widget.onTap != null ? _activate : null,
      onLongPress: accessibility?.longPressHint != null && _isActive && widget.onLongPress != null
          ? _onLongPress
          : null,
      child: inner,
    );
    if (accessibility?.isMergingChildren ?? false) semantics = MergeSemantics(child: semantics);
    if (accessibility?.isHidden ?? false) semantics = ExcludeSemantics(child: semantics);
    return semantics;
  }
}
