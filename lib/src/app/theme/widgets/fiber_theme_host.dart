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
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:fiber_app/src/app/platform/fiber_platform_scope.dart';
import 'package:fiber_app/src/app/theme/fiber_app_theme.dart';
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:fiber_app/src/app/theme/theme_change_animation.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart' show Theme, ThemeData;
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// Shows [theme] in the light or the dark mode of the system, and in the
/// language of the app, and builds every widget below it again when either
/// changes.
///
/// The screens read the theme and the strings with no `BuildContext`, such
/// as `AppTheme.colors.text.primary` and `S.common.tasks`, so nothing tells
/// Flutter that they depend on them. Each time the mode, the system or the
/// language changes, this widget writes the new mode where the theme reads
/// it, then marks every widget below it to be built again, as a hot reload
/// does: every widget reads the new values, and keeps its state.
///
/// It follows the mode of the system as soon as the system reports a
/// change, and checks it again when the app comes back to the screen, in
/// case the change was missed while it was hidden. The change plays over a
/// picture of the screen in the old mode: the new mode is built once, below
/// the picture, which then leaves as the `themeChangeAnimation` of the
/// theme says, in its `themeChange`. It switches at once when that takes no
/// time or when the system asks for less motion.
///
/// `FiberApp` puts it below the localizations, where it can read the
/// language and the wish for less motion. It paints the background of the
/// theme behind [child], writes its texts in the body style and the main
/// text color of the theme, and gives the widgets of Material a theme made
/// from its colors.
@internal
final class FiberThemeHost extends StatefulWidget {
  /// The theme shown.
  final FiberAppTheme theme;

  /// The pages of the app.
  final Widget child;

  /// Shows [child] in [theme].
  const FiberThemeHost({super.key, required this.theme, required this.child});

  @override
  State<FiberThemeHost> createState() => _FiberThemeHostState();
}

final class _FiberThemeHostState extends State<FiberThemeHost>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  final GlobalKey _screenKey = GlobalKey();

  /// How far the picture of the old mode has left the screen, from 0 to 1.
  late final AnimationController _leaving = AnimationController(vsync: this)..addStatusListener(_onLeavingStatus);
  late final Animation<double> _progress = CurvedAnimation(parent: _leaving, curve: Curves.easeInOut);

  /// The screen in the old mode, over the new one while the change plays.
  ui.Image? _picture;
  ThemeChangeAnimation _animation = ThemeChangeAnimation.circle;

  /// Where the circle grows from, in the coordinates of the screen.
  Offset _origin = Offset.zero;

  /// Where the user last touched the screen, in global coordinates.
  Offset? _lastTouch;

  /// The mode waiting for the picture of the old one, null when none is.
  bool? _pendingDark;
  Locale? _locale;
  ThemeData? _material;

  @override
  void initState() {
    super.initState();
    ShownTheme.current
      ..theme = widget.theme
      ..isDark = _isSystemDark();
    WidgetsBinding.instance.addObserver(this);
    GestureBinding.instance.pointerRouter.addGlobalRoute(_onPointer);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final platform = FiberPlatformScope.of(context);
    final locale = Localizations.maybeLocaleOf(context);
    final isChanged = platform != ShownTheme.current.adaptedPlatform || (_locale != null && locale != _locale);
    ShownTheme.current.adaptedPlatform = platform;
    _locale = locale;
    if (isChanged) _rebuildAll();
  }

  @override
  void didUpdateWidget(FiberThemeHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (identical(widget.theme, oldWidget.theme)) return;
    ShownTheme.current.theme = widget.theme;
    _rebuildAll();
  }

  @override
  void didChangePlatformBrightness() => _followSystem();

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _followSystem();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    GestureBinding.instance.pointerRouter.removeGlobalRoute(_onPointer);
    _leaving.dispose();
    _picture?.dispose();
    if (identical(ShownTheme.current.theme, widget.theme)) ShownTheme.current.reset();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final picture = _picture;
    return Theme(
      data: _material ??= ThemeData(
        colorSchemeSeed: widget.theme.brand,
        brightness: ShownTheme.current.isDark ? Brightness.dark : Brightness.light,
        scaffoldBackgroundColor: widget.theme.pageColor,
      ),
      child: Stack(
        fit: StackFit.passthrough,
        children: <Widget>[
          RepaintBoundary(
            key: _screenKey,
            child: DefaultTextStyle(
              style: widget.theme.textStyle,
              child: ColoredBox(color: widget.theme.pageColor, child: widget.child),
            ),
          ),
          if (picture != null)
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _OldModePainter(
                    picture: picture,
                    animation: _animation,
                    origin: _origin,
                    progress: _progress,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  bool _isSystemDark() => WidgetsBinding.instance.platformDispatcher.platformBrightness == Brightness.dark;

  void _onPointer(PointerEvent event) {
    if (event is PointerDownEvent) _lastTouch = event.position;
  }

  /// Moves to the mode of the system, with an animation unless the change
  /// takes no time or the system asks for less motion.
  void _followSystem() {
    if (!mounted) return;
    final isDark = _isSystemDark();
    if (isDark == (_pendingDark ?? ShownTheme.current.isDark)) return;
    if (widget.theme.themeChange == Duration.zero || MediaQuery.disableAnimationsOf(context)) {
      _pendingDark = null;
      _show(isDark: isDark);
      return;
    }
    if (_pendingDark == null) {
      SchedulerBinding.instance
        ..addPostFrameCallback((_) => _playChange())
        ..ensureVisualUpdate();
    }
    _pendingDark = isDark;
  }

  /// Takes the picture of the screen in the old mode, then shows the new
  /// mode beneath it and lets the picture leave.
  void _playChange() {
    final isDark = _pendingDark;
    _pendingDark = null;
    if (!mounted || isDark == null || isDark == ShownTheme.current.isDark) return;
    final screen = _screenKey.currentContext?.findRenderObject();
    if (screen is! RenderRepaintBoundary || !screen.hasSize) return _show(isDark: isDark);
    final picture = screen.toImageSync(pixelRatio: View.of(context).devicePixelRatio);
    _picture?.dispose();
    _picture = picture;
    _animation = widget.theme.themeChangeAnimation;
    _origin = screen.globalToLocal(_lastTouch ?? screen.localToGlobal(screen.size.center(Offset.zero)));
    _show(isDark: isDark);
    _leaving.duration = widget.theme.themeChange;
    unawaited(_leaving.forward(from: 0));
  }

  void _onLeavingStatus(AnimationStatus status) {
    if (!status.isCompleted) return;
    _picture?.dispose();
    setState(() => _picture = null);
  }

  /// Writes [isDark] where the theme reads it, and builds every widget
  /// below again.
  void _show({required bool isDark}) {
    ShownTheme.current.isDark = isDark;
    _rebuildAll();
  }

  /// Marks this widget and every widget below it to be built again on the
  /// next frame, each keeping its state.
  void _rebuildAll() {
    _material = null;
    void mark(Element element) {
      element
        ..markNeedsBuild()
        ..visitChildren(mark);
    }

    mark(context as Element);
  }
}

/// Paints [picture], the screen in the old mode, as it leaves while
/// [progress] goes from 0 to 1: outside a circle around [origin] that grows
/// to the farthest corner, or fading out.
final class _OldModePainter extends CustomPainter {
  final ui.Image picture;
  final ThemeChangeAnimation animation;
  final Offset origin;
  final Animation<double> progress;

  _OldModePainter({required this.picture, required this.animation, required this.origin, required this.progress})
    : super(repaint: progress);

  @override
  void paint(Canvas canvas, Size size) {
    final screen = Offset.zero & size;
    final source = Offset.zero & Size(picture.width.toDouble(), picture.height.toDouble());
    final paint = Paint()..filterQuality = FilterQuality.medium;
    switch (animation) {
      case ThemeChangeAnimation.circle:
        final radius = _farthestCornerOf(size) * progress.value;
        canvas
          ..save()
          ..clipPath(
            Path()
              ..fillType = PathFillType.evenOdd
              ..addRect(screen)
              ..addOval(Rect.fromCircle(center: origin, radius: radius)),
          )
          ..drawImageRect(picture, source, screen, paint)
          ..restore();
      case ThemeChangeAnimation.fade:
        paint.color = Color.fromRGBO(0, 0, 0, 1 - progress.value);
        canvas.drawImageRect(picture, source, screen, paint);
    }
  }

  /// The distance from [origin] to the corner of the screen farthest from
  /// it, the radius at which the circle covers the whole screen.
  double _farthestCornerOf(Size size) => <Offset>[
    Offset.zero,
    Offset(size.width, 0),
    Offset(0, size.height),
    Offset(size.width, size.height),
  ].map((corner) => (corner - origin).distance).reduce(math.max);

  @override
  bool shouldRepaint(_OldModePainter oldDelegate) =>
      oldDelegate.picture != picture || oldDelegate.animation != animation || oldDelegate.origin != origin;
}
