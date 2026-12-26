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

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:fiber_app/src/values/design/geometry/adaptive_offset.dart';
import 'package:fiber_app/src/values/design/motion/transition_values.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/motion_facet.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/reduced_motion.dart';
import 'package:fiber_app/src/widgets/motion/surface_motion.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart';

/// Animates the coming and the going of [child], as the `appear` and `disappear` fields of [motion] say.
///
/// A widget that is simply added to the screen shows at once, and one taken away is gone at once. Wrapped in a
/// [RawPresence], it comes in from `appearFrom`, such as smaller and see-through, along `appear`, as soon as it is
/// built; and when [isShown] turns false it goes to `disappearTo` along `disappear` before it leaves, then
/// [onHidden] is called:
///
/// ```dart
/// RawPresence(
///   isShown: provider.state.isBannerShown,
///   motion: MotionFacet(
///     appear: const MotionSpec.themed(SpringToken.defaultEffects),
///     appearFrom: const TransitionValues(opacity: 0, scale: 0.95),
///     disappear: const MotionSpec.themed(SpringToken.fastEffects),
///   ),
///   child: const OfflineBanner(),
/// );
/// ```
///
/// A motion left null shows or hides at once. An `appear` with no `appearFrom` fades in, and a `disappear` with no
/// `disappearTo` fades out. With `stagger`, the widget waits [index] times the stagger before it comes in, so that
/// the rows of a list come in one after the other; `RawPresenceList` gives each child its index.
///
/// The widgets of Fiber whose style sets `appear` or `disappear` in its motion, such as a `RawSurface` or a
/// `RawButton`, play it themselves; inside a [RawPresence] with no motion, they play their own going before it lets
/// them leave. When a [RawPresence] around them already moves, they follow it and do not move twice.
///
/// When the system asks for less motion, the widget shows and hides at once, or only fades when `reducedMotion` is
/// `ReducedMotion.fade`, unless the motion `isEssential`.
final class RawPresence extends StatefulWidget {
  /// The widget that comes and goes.
  final Widget child;

  /// How [child] comes and goes; with no `appear` nor `disappear`, it shows and hides at once, and lets the widgets
  /// inside it play their own.
  final MotionFacet? motion;

  /// Whether [child] is on the screen: turning it false plays the going, turning it true again plays the coming.
  final bool isShown;

  /// The place of [child] in a list, which delays its coming by this many times the `stagger` of [motion].
  final int index;

  /// Called once [child] has left, after its going.
  final VoidCallback? onHidden;

  /// [child] coming and going along [motion].
  const RawPresence({required this.child, super.key, this.motion, this.isShown = true, this.index = 0, this.onHidden});

  @override
  State<RawPresence> createState() => _RawPresenceState();
}

/// Whether [motion] says how a widget comes or goes, so that a widget of Fiber wraps itself in a [RawPresence].
@internal
bool hasPresence(MotionFacet? motion) =>
    motion != null &&
    (motion.appear != null || motion.disappear != null || motion.appearFrom != null || motion.disappearTo != null);

final class _RawPresenceState extends State<RawPresence> with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  SurfaceMotion _pace = SurfaceMotion.instant;
  _Pose _from = _Pose.shown;
  _Pose _to = _Pose.shown;
  bool _isStarted = false;
  bool _isLeaving = false;
  bool _isGone = false;
  bool _isMotionReduced = false;
  _RawPresenceState? _parent;
  final List<_RawPresenceState> _children = <_RawPresenceState>[];
  bool _isParentShown = true;
  bool _isParentDriven = false;
  int _parentIndex = 0;
  Duration? _parentStagger;

  static const TransitionValues _fadeOut = TransitionValues(opacity: 0);

  /// Whether this presence moves its child itself.
  bool get _isDriving => hasPresence(widget.motion) && !_isParentDriven;

  /// Whether this presence, or one around it, moves its child, so that the presences inside follow it.
  bool get _isDriven => _isDriving || _isParentDriven;

  bool get _isShown => widget.isShown && _isParentShown;

  int get _index => widget.index + _parentIndex;

  Duration? get _stagger => widget.motion?.stagger ?? _parentStagger;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _isMotionReduced = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final scope = context.dependOnInheritedWidgetOfExactType<_PresenceScope>();
    final parent = scope?.node;
    if (!identical(parent, _parent)) {
      _parent?._detach(this);
      _parent = parent;
      parent?._children.add(this);
    }
    _isParentShown = scope?.isShown ?? true;
    _isParentDriven = scope?.isDriven ?? false;
    _parentIndex = scope?.index ?? 0;
    _parentStagger = scope?.stagger;
    _sync();
  }

  @override
  void didUpdateWidget(RawPresence oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isShown != widget.isShown) _sync();
  }

  @override
  void dispose() {
    _parent?._detach(this);
    _controller?.dispose();
    super.dispose();
  }

  void _detach(_RawPresenceState child) {
    _children.remove(child);
    _childChanged();
  }

  /// Starts the coming or the going when whether the child is shown changed.
  void _sync() {
    final isShown = _isShown;
    if (!_isStarted) {
      _isStarted = true;
      if (isShown) {
        _appear(true);
      } else {
        _isGone = true;
      }
      return;
    }
    if (isShown && (_isLeaving || _isGone)) {
      _appear(_isGone);
    } else if (!isShown && !_isLeaving && !_isGone) {
      _leave();
    }
  }

  /// [pace] once the system asks for less motion: none at all, or a plain fade when [isFaded].
  SurfaceMotion _paceOf({required SurfaceMotion pace, required bool isFaded}) =>
      _isReduced ? pace.reduced(isFaded) : pace;

  bool get _isReduced => _isMotionReduced && !(widget.motion?.isEssential ?? false);

  bool get _isFadedOnly => _isReduced && widget.motion?.reducedMotion == ReducedMotion.fade;

  void _appear(bool isInserted) {
    _isLeaving = false;
    _isGone = false;
    final motion = widget.motion;
    if (!_isDriving || motion == null) {
      _from = _Pose.shown;
      _to = _Pose.shown;
      _pace = SurfaceMotion.instant;
      return;
    }
    final from = _Pose.of(values: motion.appearFrom ?? _fadeOut, isFadedOnly: _isFadedOnly);
    _from = isInserted ? from : _current;
    _to = _Pose.shown;
    final pace = _paceOf(pace: SurfaceMotion.of(motion.appear), isFaded: _isFadedOnly);
    final stagger = _stagger;
    _pace = isInserted && stagger != null && !_isReduced ? pace.delayed(stagger * _index) : pace;
    _run();
  }

  void _leave() {
    final motion = widget.motion;
    if (!_isDriven) {
      _isLeaving = true;
      _childChanged();
      return;
    }
    if (!_isDriving || motion == null) {
      _setGone();
      return;
    }
    _isLeaving = true;
    _from = _current;
    _to = _Pose.of(values: motion.disappearTo ?? _fadeOut, isFadedOnly: _isFadedOnly);
    _pace = _paceOf(pace: SurfaceMotion.of(motion.disappear), isFaded: _isFadedOnly);
    _run();
  }

  void _run() {
    final controller = _controller ??= AnimationController(vsync: this, value: 1, duration: Duration.zero)
      ..addListener(_onTick);
    _pace.run(controller);
    _onTick();
  }

  void _onTick() {
    final controller = _controller;
    if (!_isLeaving || controller == null || controller.isAnimating || controller.value < 1) return;
    _setGone();
  }

  /// Called when a presence inside has left or is gone, so that a presence with no motion of its own leaves once
  /// every one inside it has played its going.
  void _childChanged() {
    if (_isLeaving && !_isDriven && _children.every((child) => child._isGone)) _setGone();
  }

  void _setGone() {
    _isLeaving = false;
    _isGone = true;
    _later(() {
      if (!mounted || !_isGone) return;
      setState(() {});
      _parent?._childChanged();
      widget.onHidden?.call();
    });
  }

  /// Runs [action] now, or after the frame when the widgets are being built.
  static void _later(VoidCallback action) {
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback((_) => action());
    } else {
      action();
    }
  }

  _Pose get _current {
    final controller = _controller;
    if (controller == null) return _to;
    return _Pose.lerp(a: _from, b: _to, t: _pace.progressOf(controller));
  }

  @override
  Widget build(BuildContext context) => _PresenceScope(
    node: this,
    isShown: _isDriven || _isShown,
    isDriven: _isDriven,
    index: _index,
    stagger: _stagger,
    child: _isGone ? const SizedBox.shrink() : _shown(widget.child),
  );

  Widget _shown(Widget child) {
    final controller = _controller;
    if (!_isDriving || controller == null) return child;
    final direction = Directionality.maybeOf(context) ?? TextDirection.ltr;
    return ListenableBuilder(
      listenable: controller,
      builder: (_, child) => _current.apply(child: child!, isLeaving: _isLeaving, direction: direction),
      child: child,
    );
  }
}

/// What a [RawPresence] tells the presences inside it.
final class _PresenceScope extends InheritedWidget {
  final _RawPresenceState node;
  final bool isShown;
  final bool isDriven;
  final int index;
  final Duration? stagger;

  const _PresenceScope({
    required this.node,
    required this.isShown,
    required this.isDriven,
    required this.index,
    required this.stagger,
    required super.child,
  });

  @override
  bool updateShouldNotify(_PresenceScope oldWidget) =>
      !identical(node, oldWidget.node) ||
      isShown != oldWidget.isShown ||
      isDriven != oldWidget.isDriven ||
      index != oldWidget.index ||
      stagger != oldWidget.stagger;
}

/// How a child looks at one point of its coming or going.
final class _Pose {
  final double opacity;
  final double scale;
  final AdaptiveOffset offset;
  final double blur;
  final double turns;

  static const _Pose shown = _Pose(opacity: 1, scale: 1, offset: AdaptiveOffset.zero, blur: 0, turns: 0);

  const _Pose({
    required this.opacity,
    required this.scale,
    required this.offset,
    required this.blur,
    required this.turns,
  });

  factory _Pose.of({required TransitionValues values, required bool isFadedOnly}) => _Pose(
    opacity: values.opacity ?? 1,
    scale: isFadedOnly ? 1 : values.scale ?? 1,
    offset: isFadedOnly ? AdaptiveOffset.zero : values.offset ?? AdaptiveOffset.zero,
    blur: isFadedOnly ? 0 : values.blur ?? 0,
    turns: isFadedOnly ? 0 : values.rotationTurns ?? 0,
  );

  factory _Pose.lerp({required _Pose a, required _Pose b, required double t}) => _Pose(
    opacity: a.opacity + (b.opacity - a.opacity) * t,
    scale: a.scale + (b.scale - a.scale) * t,
    offset: _lerpOffset(a: a.offset, b: b.offset, t: t),
    blur: a.blur + (b.blur - a.blur) * t,
    turns: a.turns + (b.turns - a.turns) * t,
  );

  /// The move between [a] and [b], keeping the kind of the one that is not zero, so that a share of the size does
  /// not turn into pixels halfway.
  static AdaptiveOffset _lerpOffset({required AdaptiveOffset a, required AdaptiveOffset b, required double t}) {
    final isAZero = a.dx == 0 && a.dy == 0;
    final isBZero = b.dx == 0 && b.dy == 0;
    final kind = isAZero && !isBZero ? b : a;
    return AdaptiveOffset(
      dx: a.dx + (b.dx - a.dx) * t,
      dy: a.dy + (b.dy - a.dy) * t,
      isFractional: kind.isFractional,
      isDirectional: kind.isDirectional,
    );
  }

  Widget apply({required Widget child, required bool isLeaving, required TextDirection direction}) {
    final sigma = blur < 0 ? 0.0 : blur;
    final isFractional = offset.isFractional ?? false;
    final move = offset.resolve(size: const Size(1, 1), textDirection: direction);
    final matrix = Matrix4.identity()
      ..translateByDouble(isFractional ? 0 : move.dx, isFractional ? 0 : move.dy, 0, 1)
      ..rotateZ(turns * 2 * math.pi)
      ..scaleByDouble(scale, scale, 1, 1);
    return IgnorePointer(
      ignoring: isLeaving,
      child: FractionalTranslation(
        translation: isFractional ? move : Offset.zero,
        child: Transform(
          alignment: Alignment.center,
          transform: matrix,
          child: ImageFiltered(
            enabled: sigma > 0,
            imageFilter: ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
            child: Opacity(opacity: opacity.clamp(0.0, 1.0), child: child),
          ),
        ),
      ),
    );
  }
}
