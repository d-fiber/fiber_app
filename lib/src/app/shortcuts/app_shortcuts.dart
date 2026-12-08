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

import 'package:fiber_app/src/app/platform/fiber_platform.dart';
import 'package:fiber_app/src/app/shortcuts/intents/exit_app_intent.dart';
import 'package:fiber_app/src/app/shortcuts/intents/navigate_back_intent.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// The keys a Fiber app answers on [platform], outside of the text fields,
/// which keep the editing keys of their system.
///
/// They are the keys Flutter gives each system (Tab moves the focus, Enter
/// and Space press, Escape closes, the arrows and Page Up and Page Down
/// scroll), chosen from [platform] rather than from the device, so that a
/// preview of another system answers its keys. A computer adds the keys of
/// its own apps:
///
/// | System | Back | Close the app |
/// | --- | --- | --- |
/// | macOS | ⌘[ | ⌘W, and ⌘Q through the menu of the Mac |
/// | Windows | Alt+← | Ctrl+W, and Alt+F4 through the system |
/// | Linux | Alt+← | Ctrl+W, Ctrl+Q |
///
/// In a browser ([isWeb]), the keys are those of a web page, whatever the
/// system: the arrows and Space scroll, Enter presses a button only, and the
/// browser keeps its own keys to go back and close the tab.
///
/// ```dart
/// Shortcuts(
///   shortcuts: appShortcutsOf(platform: FiberPlatform.linux, isWeb: false),
///   child: child,
/// );
/// ```
Map<ShortcutActivator, Intent> appShortcutsOf({
  required FiberPlatform platform,
  required bool isWeb,
}) {
  if (isWeb) {
    return _webShortcuts;
  }
  return switch (platform) {
    FiberPlatform.android => _controlShortcuts,
    FiberPlatform.ios => _commandShortcuts,
    FiberPlatform.macos => _macosShortcuts,
    FiberPlatform.windows => _windowsShortcuts,
    FiberPlatform.linux => _linuxShortcuts,
  };
}

/// The keys of the systems that scroll with Ctrl: Android, and the base of
/// Windows and Linux. A gamepad or a remote presses with A or Select.
const Map<ShortcutActivator, Intent> _controlShortcuts =
    <ShortcutActivator, Intent>{
      ..._pressKeys,
      SingleActivator(LogicalKeyboardKey.gameButtonA): ActivateIntent(),
      SingleActivator(LogicalKeyboardKey.select): ActivateIntent(),
      ..._escapeAndTabKeys,
      ..._arrowFocusKeys,
      SingleActivator(LogicalKeyboardKey.arrowUp, control: true): ScrollIntent(
        direction: AxisDirection.up,
      ),
      SingleActivator(LogicalKeyboardKey.arrowDown, control: true):
          ScrollIntent(direction: AxisDirection.down),
      SingleActivator(LogicalKeyboardKey.arrowLeft, control: true):
          ScrollIntent(direction: AxisDirection.left),
      SingleActivator(LogicalKeyboardKey.arrowRight, control: true):
          ScrollIntent(direction: AxisDirection.right),
      ..._pageKeys,
    };

/// The keys of the systems of Apple, which scroll with ⌘: iOS, and the base
/// of macOS.
const Map<ShortcutActivator, Intent> _commandShortcuts =
    <ShortcutActivator, Intent>{
      ..._pressKeys,
      ..._escapeAndTabKeys,
      ..._arrowFocusKeys,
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
      ..._pageKeys,
    };

const Map<ShortcutActivator, Intent> _macosShortcuts =
    <ShortcutActivator, Intent>{
      ..._commandShortcuts,
      SingleActivator(LogicalKeyboardKey.bracketLeft, meta: true):
          NavigateBackIntent(),
      SingleActivator(LogicalKeyboardKey.keyW, meta: true): ExitAppIntent(),
    };

const Map<ShortcutActivator, Intent> _windowsShortcuts =
    <ShortcutActivator, Intent>{
      ..._controlShortcuts,
      SingleActivator(LogicalKeyboardKey.arrowLeft, alt: true):
          NavigateBackIntent(),
      SingleActivator(LogicalKeyboardKey.keyW, control: true): ExitAppIntent(),
    };

const Map<ShortcutActivator, Intent> _linuxShortcuts =
    <ShortcutActivator, Intent>{
      ..._windowsShortcuts,
      SingleActivator(LogicalKeyboardKey.keyQ, control: true): ExitAppIntent(),
    };

/// The keys of a web page: Space presses or scrolls a page, Enter presses a
/// button only, and the arrows scroll rather than move the focus.
const Map<ShortcutActivator, Intent> _webShortcuts =
    <ShortcutActivator, Intent>{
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
      ..._escapeAndTabKeys,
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
      ..._pageKeys,
    };

/// Enter, the Enter of the keypad and Space press what has the focus.
const Map<ShortcutActivator, Intent> _pressKeys = <ShortcutActivator, Intent>{
  SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
  SingleActivator(LogicalKeyboardKey.numpadEnter): ActivateIntent(),
  SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
};

/// Escape closes, Tab and Shift+Tab move the focus, on every system.
const Map<ShortcutActivator, Intent> _escapeAndTabKeys =
    <ShortcutActivator, Intent>{
      SingleActivator(LogicalKeyboardKey.escape): DismissIntent(),
      SingleActivator(LogicalKeyboardKey.tab): NextFocusIntent(),
      SingleActivator(LogicalKeyboardKey.tab, shift: true):
          PreviousFocusIntent(),
    };

/// The arrows move the focus to the next widget in their direction.
const Map<ShortcutActivator, Intent> _arrowFocusKeys =
    <ShortcutActivator, Intent>{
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
    };

/// Page Up and Page Down scroll a page, on every system.
const Map<ShortcutActivator, Intent> _pageKeys = <ShortcutActivator, Intent>{
  SingleActivator(LogicalKeyboardKey.pageUp): ScrollIntent(
    direction: AxisDirection.up,
    type: ScrollIncrementType.page,
  ),
  SingleActivator(LogicalKeyboardKey.pageDown): ScrollIntent(
    direction: AxisDirection.down,
    type: ScrollIncrementType.page,
  ),
};
