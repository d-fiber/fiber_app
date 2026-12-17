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

import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:flutter/widgets.dart';

/// Shows its [child] in the light or the dark mode, whatever the mode of the
/// app, such as a dark snackbar in a light app or a light card on a dark
/// photo.
///
/// The colors of the theme are read with no `BuildContext`, such as
/// `Theme.colors.text.primary`: every color read while the scope builds its
/// subtree is the color of [brightness], and so is every color read again
/// when the app builds every widget, such as after a change of mode:
///
/// ```dart
/// FiberBrightnessScope(brightness: Brightness.dark, child: Text.body1(S.tasks.saved));
/// ```
///
/// A widget below the scope that builds again on its own, such as one that
/// calls `setState`, reads the mode of the app unless it asks the scope with
/// [maybeOf] in its `build`, which also builds it again when [brightness]
/// changes.
final class FiberBrightnessScope extends InheritedWidget {
  /// The mode its subtree shows.
  final Brightness brightness;

  /// Shows [child] in [brightness].
  const FiberBrightnessScope({required this.brightness, required super.child, super.key});

  /// The mode of the nearest scope above [context], or null when there is
  /// none and the subtree shows the mode of the app.
  static Brightness? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<FiberBrightnessScope>()?.brightness;

  @override
  bool updateShouldNotify(FiberBrightnessScope oldWidget) => brightness != oldWidget.brightness;

  @override
  InheritedElement createElement() => _FiberBrightnessScopeElement(this);
}

/// Builds the subtree of a [FiberBrightnessScope] in its mode, every
/// element below that waits to be built again included, so that a change of
/// mode of the app, which marks every element, keeps the mode of the scope.
final class _FiberBrightnessScopeElement extends InheritedElement {
  _FiberBrightnessScopeElement(FiberBrightnessScope super.widget);

  @override
  void performRebuild() => ShownTheme.current.runScoped(
    isDark: (widget as FiberBrightnessScope).brightness == Brightness.dark,
    build: () {
      super.performRebuild();
      visitChildren(_rebuildWaiting);
    },
  );

  @override
  void update(FiberBrightnessScope newWidget) {
    if (newWidget.brightness != (widget as FiberBrightnessScope).brightness) {
      visitChildren(_markAll);
    }
    super.update(newWidget);
  }

  static void _rebuildWaiting(Element element) {
    if (element.dirty) {
      element.rebuild();
    }
    element.visitChildren(_rebuildWaiting);
  }

  static void _markAll(Element element) {
    element
      ..markNeedsBuild()
      ..visitChildren(_markAll);
  }
}
