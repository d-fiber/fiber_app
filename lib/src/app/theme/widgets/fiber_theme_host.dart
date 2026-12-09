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

import 'package:fiber_app/src/app/platform/fiber_platform_scope.dart';
import 'package:fiber_app/src/app/theme/fiber_app_theme.dart';
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Shows [theme] in the light or the dark mode of the system, and moves
/// from one mode to the other with an animation when the system switches.
///
/// The screens read the theme with no `BuildContext`, such as
/// `AppTheme.colors.text.primary`, so nothing tells Flutter that they
/// depend on it. Each time the mode or the system changes, this widget
/// writes the new one where the theme reads it, then marks every widget
/// below it to be built again, as a hot reload does: every widget reads
/// the new values, and keeps its state. While the mode moves, that happens
/// on each frame of the animation.
///
/// `FiberApp` puts it below the localizations, where it can read the mode
/// of the system and its wish for less motion. It paints the background of
/// the theme behind [child] and writes its texts in the body style and the
/// main text color of the theme.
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

final class _FiberThemeHostState extends State<FiberThemeHost> with SingleTickerProviderStateMixin {
  /// How far the colors are from the light mode, 0, to the dark mode, 1.
  late final AnimationController _darkness = AnimationController(vsync: this)..addListener(_showDarkness);
  bool _isShown = false;

  @override
  void initState() {
    super.initState();
    ShownTheme.current.theme = widget.theme;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final platform = FiberPlatformScope.of(context);
    if (platform != ShownTheme.current.adaptedPlatform) {
      ShownTheme.current.adaptedPlatform = platform;
      _rebuildAll();
    }
    _follow();
  }

  @override
  void didUpdateWidget(FiberThemeHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (identical(widget.theme, oldWidget.theme)) return;
    ShownTheme.current.theme = widget.theme;
    _rebuildAll();
  }

  @override
  void dispose() {
    _darkness.dispose();
    if (identical(ShownTheme.current.theme, widget.theme)) ShownTheme.current.reset();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => DefaultTextStyle(
    style: widget.theme.textStyle,
    child: ColoredBox(color: widget.theme.pageColor, child: widget.child),
  );

  /// Moves the colors to the mode of the system, at once on the first
  /// frame or when the system asks for less motion.
  void _follow() {
    final target = MediaQuery.platformBrightnessOf(context) == Brightness.dark ? 1.0 : 0.0;
    final duration = widget.theme.themeChange;
    if (!_isShown || duration == Duration.zero || MediaQuery.disableAnimationsOf(context)) {
      _isShown = true;
      _darkness.value = target;
      return;
    }
    if (_darkness.value == target && !_darkness.isAnimating) return;
    unawaited(_darkness.animateTo(target, duration: duration, curve: Curves.easeInOut));
  }

  /// Writes the darkness of the animation where the theme reads it, and
  /// builds every widget below again.
  void _showDarkness() {
    if (ShownTheme.current.darkness == _darkness.value) return;
    ShownTheme.current.darkness = _darkness.value;
    _rebuildAll();
  }

  /// Marks this widget and every widget below it to be built again on the
  /// next frame, each keeping its state.
  void _rebuildAll() {
    void mark(Element element) {
      element
        ..markNeedsBuild()
        ..visitChildren(mark);
    }

    mark(context as Element);
  }
}
