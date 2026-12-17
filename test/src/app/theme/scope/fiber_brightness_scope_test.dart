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

import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/src/app/theme/host/rebuild_tree.dart';
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:fiber_app/theme/mobile.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const ThemeColor _color = ThemeColor(light: Color(0xFFFFFFFF), dark: Color(0xFF000000));

/// Records the color of the theme each time it builds.
final class _Reader extends StatelessWidget {
  final List<Color> colors;

  const _Reader(this.colors);

  @override
  Widget build(BuildContext context) {
    colors.add(_color.color);
    return const SizedBox();
  }
}

/// Records the mode the nearest scope gives each time it builds.
final class _ScopeReader extends StatelessWidget {
  final List<Brightness?> brightnesses;

  const _ScopeReader(this.brightnesses);

  @override
  Widget build(BuildContext context) {
    brightnesses.add(FiberBrightnessScope.maybeOf(context));
    return const SizedBox();
  }
}

void main() {
  setUp(() => addTearDown(ShownTheme.current.reset));

  testWidgets('the subtree reads the colors of the mode of the scope, the rest those of the app', (tester) async {
    // Arrange
    final inside = <Color>[];
    final outside = <Color>[];

    // Act
    await tester.pumpWidget(
      Column(
        children: <Widget>[
          FiberBrightnessScope(brightness: Brightness.dark, child: _Reader(inside)),
          _Reader(outside),
        ],
      ),
    );

    // Assert
    expect(inside, <Color>[const Color(0xFF000000)]);
    expect(outside, <Color>[const Color(0xFFFFFFFF)]);
    expect(ShownTheme.current.isDark, isFalse);
  });

  testWidgets('a rebuild of every widget, as after a change of mode, keeps the mode of the scope', (tester) async {
    // Arrange
    final inside = <Color>[];
    await tester.pumpWidget(FiberBrightnessScope(brightness: Brightness.dark, child: _Reader(inside)));

    // Act
    ShownTheme.current.isDark = false;
    rebuildTree(tester.binding.rootElement!);
    await tester.pump();

    // Assert
    expect(inside, <Color>[const Color(0xFF000000), const Color(0xFF000000)]);
  });

  testWidgets('a new mode builds the subtree again in it, and maybeOf gives it', (tester) async {
    // Arrange
    final inside = <Color>[];
    final brightnesses = <Brightness?>[];
    Widget scope(Brightness brightness) => FiberBrightnessScope(
      brightness: brightness,
      child: Column(children: <Widget>[_Reader(inside), _ScopeReader(brightnesses)]),
    );
    await tester.pumpWidget(scope(Brightness.dark));

    // Act
    await tester.pumpWidget(scope(Brightness.light));
    await tester.pumpWidget(scope(Brightness.light));

    // Assert
    expect(inside, <Color>[const Color(0xFF000000), const Color(0xFFFFFFFF), const Color(0xFFFFFFFF)]);
    expect(brightnesses, <Brightness?>[Brightness.dark, Brightness.light, Brightness.light]);
  });

  testWidgets('maybeOf gives null outside any scope', (tester) async {
    // Arrange
    final brightnesses = <Brightness?>[];

    // Act
    await tester.pumpWidget(_ScopeReader(brightnesses));

    // Assert
    expect(brightnesses, <Brightness?>[null]);
  });
}
