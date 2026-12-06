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
import 'package:fiber_app/src/widgets_app/keys/app_shortcuts.dart';
import 'package:fiber_app/src/widgets_app/keys/exit_app_intent.dart';
import 'package:fiber_app/src/widgets_app/keys/navigate_back_intent.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const SingleActivator _scrollDownWithControl = SingleActivator(
  LogicalKeyboardKey.arrowDown,
  control: true,
);
const SingleActivator _scrollDownWithCommand = SingleActivator(
  LogicalKeyboardKey.arrowDown,
  meta: true,
);

List<String> _keysOf({
  required FiberPlatform platform,
  required Type intent,
}) => <String>[
  for (final entry in appShortcutsOf(platform: platform, isWeb: false).entries)
    if (entry.value.runtimeType == intent) _describe(entry.key),
];

String _describe(ShortcutActivator activator) => switch (activator) {
  SingleActivator(:final control, :final meta, :final alt, :final trigger) =>
    '${control ? 'Ctrl+' : ''}${meta ? 'Meta+' : ''}${alt ? 'Alt+' : ''}'
        '${trigger.keyLabel}',
  _ => '$activator',
};

void main() {
  group('appShortcutsOf', () {
    for (final platform in <FiberPlatform>[
      FiberPlatform.android,
      FiberPlatform.windows,
      FiberPlatform.linux,
    ]) {
      test('scrolls with Ctrl on ${platform.name}', () {
        // Arrange
        final target = platform;

        // Act
        final shortcuts = appShortcutsOf(platform: target, isWeb: false);

        // Assert
        expect(shortcuts[_scrollDownWithControl], isA<ScrollIntent>());
        expect(shortcuts.containsKey(_scrollDownWithCommand), isFalse);
      });
    }

    for (final platform in <FiberPlatform>[
      FiberPlatform.ios,
      FiberPlatform.macos,
    ]) {
      test('scrolls with Command on ${platform.name}', () {
        // Arrange
        final target = platform;

        // Act
        final shortcuts = appShortcutsOf(platform: target, isWeb: false);

        // Assert
        expect(shortcuts[_scrollDownWithCommand], isA<ScrollIntent>());
        expect(shortcuts.containsKey(_scrollDownWithControl), isFalse);
      });
    }

    test('goes back with the keys of each computer', () {
      // Arrange
      const desktops = <FiberPlatform>[
        FiberPlatform.macos,
        FiberPlatform.windows,
        FiberPlatform.linux,
      ];

      // Act
      final back = <FiberPlatform, List<String>>{
        for (final platform in desktops)
          platform: _keysOf(platform: platform, intent: NavigateBackIntent),
      };

      // Assert
      expect(back, <FiberPlatform, List<String>>{
        FiberPlatform.macos: <String>['Meta+['],
        FiberPlatform.windows: <String>['Alt+Arrow Left'],
        FiberPlatform.linux: <String>['Alt+Arrow Left'],
      });
    });

    test('closes with the keys of each computer', () {
      // Arrange
      const desktops = <FiberPlatform>[
        FiberPlatform.macos,
        FiberPlatform.windows,
        FiberPlatform.linux,
      ];

      // Act
      final exit = <FiberPlatform, List<String>>{
        for (final platform in desktops)
          platform: _keysOf(platform: platform, intent: ExitAppIntent),
      };

      // Assert
      expect(exit, <FiberPlatform, List<String>>{
        FiberPlatform.macos: <String>['Meta+W'],
        FiberPlatform.windows: <String>['Ctrl+W'],
        FiberPlatform.linux: <String>['Ctrl+W', 'Ctrl+Q'],
      });
    });

    for (final platform in <FiberPlatform>[
      FiberPlatform.android,
      FiberPlatform.ios,
    ]) {
      test('leaves going back and closing to ${platform.name}', () {
        // Arrange
        final target = platform;

        // Act
        final shortcuts = appShortcutsOf(platform: target, isWeb: false);

        // Assert
        expect(shortcuts.values, isNot(contains(isA<NavigateBackIntent>())));
        expect(shortcuts.values, isNot(contains(isA<ExitAppIntent>())));
      });
    }

    for (final platform in FiberPlatform.values) {
      test('answers the keys of a web page in a browser on '
          '${platform.name}', () {
        // Arrange
        final target = platform;

        // Act
        final shortcuts = appShortcutsOf(platform: target, isWeb: true);

        // Assert
        expect(
          shortcuts[const SingleActivator(LogicalKeyboardKey.arrowDown)],
          isA<ScrollIntent>(),
        );
        expect(
          shortcuts[const SingleActivator(LogicalKeyboardKey.enter)],
          isA<ButtonActivateIntent>(),
        );
        expect(shortcuts.values, isNot(contains(isA<NavigateBackIntent>())));
        expect(shortcuts.values, isNot(contains(isA<ExitAppIntent>())));
      });
    }

    for (final platform in FiberPlatform.values) {
      test('moves the focus with Tab and closes with Escape on '
          '${platform.name}', () {
        // Arrange
        final target = platform;

        // Act
        final shortcuts = appShortcutsOf(platform: target, isWeb: false);

        // Assert
        expect(
          shortcuts[const SingleActivator(LogicalKeyboardKey.tab)],
          isA<NextFocusIntent>(),
        );
        expect(
          shortcuts[const SingleActivator(LogicalKeyboardKey.escape)],
          isA<DismissIntent>(),
        );
      });
    }
  });
}
