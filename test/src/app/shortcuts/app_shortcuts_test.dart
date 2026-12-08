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
import 'package:fiber_app/src/app/shortcuts/app_shortcuts.dart';
import 'package:fiber_app/src/app/shortcuts/intents/exit_app_intent.dart';
import 'package:fiber_app/src/app/shortcuts/intents/navigate_back_intent.dart';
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

/// A system and the keys it answered before the keys were grouped, copied
/// from the maps of that time, so that a change to any key shows here.
final class _Pinned {
  final String name;
  final FiberPlatform platform;
  final bool isWeb;
  final Map<ShortcutActivator, Intent> shortcuts;

  const _Pinned({
    required this.name,
    required this.platform,
    required this.isWeb,
    required this.shortcuts,
  });
}

const Map<ShortcutActivator, Intent> _pinnedAndroid =
    <ShortcutActivator, Intent>{
      SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
      SingleActivator(LogicalKeyboardKey.numpadEnter): ActivateIntent(),
      SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
      SingleActivator(LogicalKeyboardKey.gameButtonA): ActivateIntent(),
      SingleActivator(LogicalKeyboardKey.select): ActivateIntent(),
      SingleActivator(LogicalKeyboardKey.escape): DismissIntent(),
      SingleActivator(LogicalKeyboardKey.tab): NextFocusIntent(),
      SingleActivator(LogicalKeyboardKey.tab, shift: true):
          PreviousFocusIntent(),
      SingleActivator(LogicalKeyboardKey.arrowLeft): DirectionalFocusIntent(
        TraversalDirection.left,
      ),
      SingleActivator(LogicalKeyboardKey.arrowRight): DirectionalFocusIntent(
        TraversalDirection.right,
      ),
      SingleActivator(LogicalKeyboardKey.arrowDown): DirectionalFocusIntent(
        TraversalDirection.down,
      ),
      SingleActivator(LogicalKeyboardKey.arrowUp): DirectionalFocusIntent(
        TraversalDirection.up,
      ),
      SingleActivator(LogicalKeyboardKey.arrowUp, control: true): ScrollIntent(
        direction: AxisDirection.up,
      ),
      SingleActivator(LogicalKeyboardKey.arrowDown, control: true):
          ScrollIntent(direction: AxisDirection.down),
      SingleActivator(LogicalKeyboardKey.arrowLeft, control: true):
          ScrollIntent(direction: AxisDirection.left),
      SingleActivator(LogicalKeyboardKey.arrowRight, control: true):
          ScrollIntent(direction: AxisDirection.right),
      SingleActivator(LogicalKeyboardKey.pageUp): ScrollIntent(
        direction: AxisDirection.up,
        type: ScrollIncrementType.page,
      ),
      SingleActivator(LogicalKeyboardKey.pageDown): ScrollIntent(
        direction: AxisDirection.down,
        type: ScrollIncrementType.page,
      ),
    };

const Map<ShortcutActivator, Intent> _pinnedIos = <ShortcutActivator, Intent>{
  SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
  SingleActivator(LogicalKeyboardKey.numpadEnter): ActivateIntent(),
  SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
  SingleActivator(LogicalKeyboardKey.escape): DismissIntent(),
  SingleActivator(LogicalKeyboardKey.tab): NextFocusIntent(),
  SingleActivator(LogicalKeyboardKey.tab, shift: true): PreviousFocusIntent(),
  SingleActivator(LogicalKeyboardKey.arrowLeft): DirectionalFocusIntent(
    TraversalDirection.left,
  ),
  SingleActivator(LogicalKeyboardKey.arrowRight): DirectionalFocusIntent(
    TraversalDirection.right,
  ),
  SingleActivator(LogicalKeyboardKey.arrowDown): DirectionalFocusIntent(
    TraversalDirection.down,
  ),
  SingleActivator(LogicalKeyboardKey.arrowUp): DirectionalFocusIntent(
    TraversalDirection.up,
  ),
  SingleActivator(LogicalKeyboardKey.arrowUp, meta: true): ScrollIntent(
    direction: AxisDirection.up,
  ),
  SingleActivator(LogicalKeyboardKey.arrowDown, meta: true): ScrollIntent(
    direction: AxisDirection.down,
  ),
  SingleActivator(LogicalKeyboardKey.arrowLeft, meta: true): ScrollIntent(
    direction: AxisDirection.left,
  ),
  SingleActivator(LogicalKeyboardKey.arrowRight, meta: true): ScrollIntent(
    direction: AxisDirection.right,
  ),
  SingleActivator(LogicalKeyboardKey.pageUp): ScrollIntent(
    direction: AxisDirection.up,
    type: ScrollIncrementType.page,
  ),
  SingleActivator(LogicalKeyboardKey.pageDown): ScrollIntent(
    direction: AxisDirection.down,
    type: ScrollIncrementType.page,
  ),
};

const Map<ShortcutActivator, Intent> _pinnedMacos = <ShortcutActivator, Intent>{
  ..._pinnedIos,
  SingleActivator(LogicalKeyboardKey.bracketLeft, meta: true):
      NavigateBackIntent(),
  SingleActivator(LogicalKeyboardKey.keyW, meta: true): ExitAppIntent(),
};

const Map<ShortcutActivator, Intent> _pinnedWindows =
    <ShortcutActivator, Intent>{
      ..._pinnedAndroid,
      SingleActivator(LogicalKeyboardKey.arrowLeft, alt: true):
          NavigateBackIntent(),
      SingleActivator(LogicalKeyboardKey.keyW, control: true): ExitAppIntent(),
    };

const Map<ShortcutActivator, Intent> _pinnedLinux = <ShortcutActivator, Intent>{
  ..._pinnedWindows,
  SingleActivator(LogicalKeyboardKey.keyQ, control: true): ExitAppIntent(),
};

const Map<ShortcutActivator, Intent> _pinnedWeb = <ShortcutActivator, Intent>{
  SingleActivator(LogicalKeyboardKey.space): PrioritizedIntents(
    orderedIntents: <Intent>[
      ActivateIntent(),
      ScrollIntent(
        direction: AxisDirection.down,
        type: ScrollIncrementType.page,
      ),
    ],
  ),
  SingleActivator(LogicalKeyboardKey.enter): ButtonActivateIntent(),
  SingleActivator(LogicalKeyboardKey.numpadEnter): ButtonActivateIntent(),
  SingleActivator(LogicalKeyboardKey.escape): DismissIntent(),
  SingleActivator(LogicalKeyboardKey.tab): NextFocusIntent(),
  SingleActivator(LogicalKeyboardKey.tab, shift: true): PreviousFocusIntent(),
  SingleActivator(LogicalKeyboardKey.arrowUp): ScrollIntent(
    direction: AxisDirection.up,
  ),
  SingleActivator(LogicalKeyboardKey.arrowDown): ScrollIntent(
    direction: AxisDirection.down,
  ),
  SingleActivator(LogicalKeyboardKey.arrowLeft): ScrollIntent(
    direction: AxisDirection.left,
  ),
  SingleActivator(LogicalKeyboardKey.arrowRight): ScrollIntent(
    direction: AxisDirection.right,
  ),
  SingleActivator(LogicalKeyboardKey.pageUp): ScrollIntent(
    direction: AxisDirection.up,
    type: ScrollIncrementType.page,
  ),
  SingleActivator(LogicalKeyboardKey.pageDown): ScrollIntent(
    direction: AxisDirection.down,
    type: ScrollIncrementType.page,
  ),
};

const List<_Pinned> _pinned = <_Pinned>[
  _Pinned(
    name: 'Android',
    platform: FiberPlatform.android,
    isWeb: false,
    shortcuts: _pinnedAndroid,
  ),
  _Pinned(
    name: 'iOS',
    platform: FiberPlatform.ios,
    isWeb: false,
    shortcuts: _pinnedIos,
  ),
  _Pinned(
    name: 'macOS',
    platform: FiberPlatform.macos,
    isWeb: false,
    shortcuts: _pinnedMacos,
  ),
  _Pinned(
    name: 'Windows',
    platform: FiberPlatform.windows,
    isWeb: false,
    shortcuts: _pinnedWindows,
  ),
  _Pinned(
    name: 'Linux',
    platform: FiberPlatform.linux,
    isWeb: false,
    shortcuts: _pinnedLinux,
  ),
  _Pinned(
    name: 'a browser on Android',
    platform: FiberPlatform.android,
    isWeb: true,
    shortcuts: _pinnedWeb,
  ),
  _Pinned(
    name: 'a browser on iOS',
    platform: FiberPlatform.ios,
    isWeb: true,
    shortcuts: _pinnedWeb,
  ),
  _Pinned(
    name: 'a browser on macOS',
    platform: FiberPlatform.macos,
    isWeb: true,
    shortcuts: _pinnedWeb,
  ),
  _Pinned(
    name: 'a browser on Windows',
    platform: FiberPlatform.windows,
    isWeb: true,
    shortcuts: _pinnedWeb,
  ),
  _Pinned(
    name: 'a browser on Linux',
    platform: FiberPlatform.linux,
    isWeb: true,
    shortcuts: _pinnedWeb,
  ),
];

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

  group('appShortcutsOf keeps every key of', () {
    for (final pinned in _pinned) {
      test(pinned.name, () {
        // Arrange
        final expected = pinned.shortcuts;

        // Act
        final shortcuts = appShortcutsOf(
          platform: pinned.platform,
          isWeb: pinned.isWeb,
        );

        // Assert
        expect(
          shortcuts.keys,
          pairwiseCompare(expected.keys, identical, 'the same key as'),
        );
        expect(
          shortcuts.values,
          pairwiseCompare(expected.values, identical, 'the same intent as'),
        );
      });
    }
  });
}
