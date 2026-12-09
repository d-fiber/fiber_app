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

import 'package:fiber_app/src/app/platform/fiber_platform.dart';
import 'package:fiber_app/src/app/platform/fiber_platform_scope.dart';
import 'package:fiber_app/src/app/theme/fiber_theme.dart';
import 'package:fiber_app/src/app/theme/widgets/fiber_theme_scope.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Shows [theme] in the light or the dark mode of the system, and moves
/// from one mode to the other with an animation when the system switches.
///
/// `FiberApp` puts it below the localizations, where it can read the mode
/// of the system and its wish for less motion. It paints the background of
/// the theme behind [child] and writes its texts in the body style and the
/// main text color of the theme.
@internal
final class FiberThemeHost extends StatefulWidget {
  /// The theme shown.
  final FiberTheme theme;

  /// The pages of the app.
  final Widget child;

  /// Shows [child] in [theme].
  const FiberThemeHost({super.key, required this.theme, required this.child});

  @override
  State<FiberThemeHost> createState() => _FiberThemeHostState();
}

final class _FiberThemeHostState extends State<FiberThemeHost> with SingleTickerProviderStateMixin {
  /// How far the colors are from the light mode, 0, to the dark mode, 1.
  late final AnimationController _darkness = AnimationController(vsync: this);
  bool _isShown = false;
  FiberTheme? _resolved;
  double? _resolvedDarkness;
  FiberPlatform? _resolvedPlatform;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _follow();
  }

  @override
  void didUpdateWidget(FiberThemeHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(widget.theme, oldWidget.theme)) _resolved = null;
  }

  @override
  void dispose() {
    _darkness.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final platform = FiberPlatformScope.of(context);
    return AnimatedBuilder(
      animation: _darkness,
      child: widget.child,
      builder: (context, child) {
        final theme = _themeAt(darkness: _darkness.value, platform: platform);
        return FiberThemeScope(
          theme: theme,
          child: DefaultTextStyle(
            style: theme.fonts.body1.copyWith(color: theme.colors.text.primary),
            child: ColoredBox(color: theme.colors.background.primary, child: child),
          ),
        );
      },
    );
  }

  /// Moves the colors to the mode of the system, at once on the first
  /// frame or when the system asks for less motion.
  void _follow() {
    final target = MediaQuery.platformBrightnessOf(context) == Brightness.dark ? 1.0 : 0.0;
    final duration = widget.theme.durations.themeChange;
    if (!_isShown || duration == Duration.zero || MediaQuery.disableAnimationsOf(context)) {
      _isShown = true;
      _darkness.value = target;
      return;
    }
    if (_darkness.value == target && !_darkness.isAnimating) return;
    unawaited(_darkness.animateTo(target, duration: duration, curve: Curves.easeInOut));
  }

  /// The theme at [darkness] on [platform], kept while neither changes so
  /// that the widgets that read it are not built again for nothing.
  FiberTheme _themeAt({required double darkness, required FiberPlatform platform}) {
    final resolved = _resolved;
    if (resolved != null && _resolvedDarkness == darkness && _resolvedPlatform == platform) return resolved;
    _resolvedDarkness = darkness;
    _resolvedPlatform = platform;
    return _resolved = widget.theme.resolve(darkness: darkness, platform: platform);
  }
}
