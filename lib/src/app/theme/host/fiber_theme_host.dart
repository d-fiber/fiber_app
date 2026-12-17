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
import 'dart:ui' as ui;

import 'package:fiber_app/src/app/platform/fiber_platform_scope.dart';
import 'package:fiber_app/src/app/platform/follows_system.dart';
import 'package:fiber_app/src/app/theme/change/theme_change_animation.dart';
import 'package:fiber_app/src/app/theme/change/theme_change_overlay.dart';
import 'package:fiber_app/src/app/theme/fiber_app_theme.dart';
import 'package:fiber_app/src/app/theme/host/last_touch.dart';
import 'package:fiber_app/src/app/theme/host/material_theme.dart';
import 'package:fiber_app/src/app/theme/host/rebuild_tree.dart';
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:fiber_app/src/app/theme/variants/fiber_contrast.dart';
import 'package:fiber_app/src/app/widgets_app/fiber_scroll_behavior.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme, ThemeData;

/// Shows [theme] in the light or the dark mode of the system, at the
/// contrast the system asks for, and in the language of the app, and builds
/// every widget below it again when one of them changes.
///
/// The screens read the theme and the strings with no `BuildContext`, such
/// as `Theme.colors.text.primary` and `S.common.tasks`, so nothing tells
/// Flutter that they depend on them. Each time the mode, the system or the
/// language changes, this widget writes the new mode where the theme reads
/// it, then marks every widget below it to be built again, as a hot reload
/// does: every widget reads the new values, and keeps its state.
///
/// It follows the mode of the system as soon as the system reports a
/// change, and checks it again when the app comes back to the screen, in
/// case the change was missed while it was hidden. The change plays over a
/// picture of the screen in the old mode: the new mode is built once, below
/// the picture, which then leaves as the `themeChange` of the transitions
/// of the theme says, in its duration. It switches at once when that takes
/// no time or when the system asks for less motion.
///
/// `FiberApp` puts it below the localizations, where it can read the
/// language and the wish for less motion. It paints the background of the
/// theme behind [child], writes its texts in the body style and the main
/// text color of the theme, draws the scroll bars of a computer at the
/// thickness of its interaction, and gives the widgets of Material a theme
/// made from its colors and its interaction.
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
    with SingleTickerProviderStateMixin, WidgetsBindingObserver, FollowsSystem<FiberThemeHost> {
  final GlobalKey _screenKey = GlobalKey();
  final LastTouch _lastTouch = LastTouch();

  /// How far the picture of the old mode has left the screen, from 0 to 1.
  late final AnimationController _leaving = AnimationController(vsync: this)..addStatusListener(_onLeavingStatus);

  /// The screen in the old mode, over the new one while the change plays.
  ui.Image? _picture;

  /// How [_picture] leaves, set with it.
  ThemeChangeAnimation? _animation;

  /// Where the change grows from, in the coordinates of the screen.
  Offset _origin = Offset.zero;

  /// The mode waiting for the picture of the old one, null when none is.
  bool? _isDarkPending;
  Locale? _locale;
  ThemeData? _material;

  @override
  void initState() {
    super.initState();
    ShownTheme.current
      ..theme = widget.theme
      ..isDark = _isSystemDark();
    _lastTouch.start();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final platform = FiberPlatformScope.of(context);
    final locale = Localizations.maybeLocaleOf(context);
    final contrast = (MediaQuery.maybeHighContrastOf(context) ?? false) ? FiberContrast.high : FiberContrast.standard;
    final isChanged =
        platform != ShownTheme.current.adaptedPlatform ||
        contrast != ShownTheme.current.contrast ||
        (_locale != null && locale != _locale);
    ShownTheme.current
      ..adaptedPlatform = platform
      ..contrast = contrast;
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
  void didChangePlatformBrightness() => followSystem();

  @override
  void dispose() {
    _lastTouch.stop();
    _leaving.dispose();
    _picture?.dispose();
    if (identical(ShownTheme.current.theme, widget.theme)) ShownTheme.current.reset();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme;
    final picture = _picture;
    final animation = _animation;
    return Theme(
      data: _material ??= materialThemeOf(theme, isDark: ShownTheme.current.isDark),
      child: Stack(
        fit: StackFit.passthrough,
        children: <Widget>[
          RepaintBoundary(key: _screenKey, child: _page(theme)),
          if (picture != null && animation != null)
            Positioned.fill(
              child: ThemeChangeOverlay(picture: picture, animation: animation, leaving: _leaving, origin: _origin),
            ),
        ],
      ),
    );
  }

  /// The pages on the background of [theme], in its body text, with the
  /// scroll bars of its interaction.
  Widget _page(FiberAppTheme theme) => ScrollConfiguration(
    behavior: FiberScrollBehavior(FiberPlatformScope.of(context), scrollbarThickness: theme.scrollbarThickness),
    child: DefaultTextStyle(
      style: theme.textStyle,
      child: ColoredBox(color: theme.pageColor, child: widget.child),
    ),
  );

  bool _isSystemDark() => WidgetsBinding.instance.platformDispatcher.platformBrightness == Brightness.dark;

  /// Moves to the mode of the system, with an animation unless the change
  /// takes no time or the system asks for less motion.
  @override
  void followSystem() {
    if (!mounted) return;
    final isDark = _isSystemDark();
    if (isDark == (_isDarkPending ?? ShownTheme.current.isDark)) return;
    if (widget.theme.themeChangeAnimation.duration == Duration.zero || MediaQuery.disableAnimationsOf(context)) {
      _isDarkPending = null;
      _show(isDark: isDark);
      return;
    }
    if (_isDarkPending == null) {
      SchedulerBinding.instance
        ..addPostFrameCallback((_) => _playChange())
        ..ensureVisualUpdate();
    }
    _isDarkPending = isDark;
  }

  /// Takes the picture of the screen in the old mode, then shows the new
  /// mode beneath it and lets the picture leave.
  void _playChange() {
    final isDark = _isDarkPending;
    _isDarkPending = null;
    if (!mounted || isDark == null || isDark == ShownTheme.current.isDark) return;
    final screen = _screenKey.currentContext?.findRenderObject();
    if (screen is! RenderRepaintBoundary || !screen.hasSize) return _show(isDark: isDark);
    _picture?.dispose();
    _picture = screen.toImageSync(pixelRatio: View.of(context).devicePixelRatio);
    final animation = widget.theme.themeChangeAnimation;
    _animation = animation;
    _origin = screen.globalToLocal(_lastTouch.position ?? screen.localToGlobal(screen.size.center(Offset.zero)));
    _show(isDark: isDark);
    _leaving.duration = animation.duration;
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

  /// Builds the theme of Material again, then every widget below, each
  /// keeping its state.
  void _rebuildAll() {
    _material = null;
    rebuildTree(context as Element);
  }
}
