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

import 'package:fiber_app/src/widgets_app/fiber_platform.dart';
import 'package:fiber_app/src/widgets_app/keys/exit_app_intent.dart';
import 'package:fiber_app/src/widgets_app/keys/navigate_back_intent.dart';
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
    FiberPlatform.android => _shortcuts,
    FiberPlatform.ios => _appleShortcuts,
    FiberPlatform.macos => <ShortcutActivator, Intent>{
      ..._appleShortcuts,
      const SingleActivator(LogicalKeyboardKey.bracketLeft, meta: true):
          const NavigateBackIntent(),
      const SingleActivator(LogicalKeyboardKey.keyW, meta: true):
          const ExitAppIntent(),
    },
    FiberPlatform.windows => <ShortcutActivator, Intent>{
      ..._shortcuts,
      const SingleActivator(LogicalKeyboardKey.arrowLeft, alt: true):
          const NavigateBackIntent(),
      const SingleActivator(LogicalKeyboardKey.keyW, control: true):
          const ExitAppIntent(),
    },
    FiberPlatform.linux => <ShortcutActivator, Intent>{
      ..._shortcuts,
      const SingleActivator(LogicalKeyboardKey.arrowLeft, alt: true):
          const NavigateBackIntent(),
      const SingleActivator(LogicalKeyboardKey.keyW, control: true):
          const ExitAppIntent(),
      const SingleActivator(LogicalKeyboardKey.keyQ, control: true):
          const ExitAppIntent(),
    },
  };
}

const Map<ShortcutActivator, Intent> _shortcuts = <ShortcutActivator, Intent>{
  SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
  SingleActivator(LogicalKeyboardKey.numpadEnter): ActivateIntent(),
  SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
  SingleActivator(LogicalKeyboardKey.gameButtonA): ActivateIntent(),
  SingleActivator(LogicalKeyboardKey.select): ActivateIntent(),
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
  SingleActivator(LogicalKeyboardKey.arrowUp, control: true): ScrollIntent(
    direction: AxisDirection.up,
  ),
  SingleActivator(LogicalKeyboardKey.arrowDown, control: true): ScrollIntent(
    direction: AxisDirection.down,
  ),
  SingleActivator(LogicalKeyboardKey.arrowLeft, control: true): ScrollIntent(
    direction: AxisDirection.left,
  ),
  SingleActivator(LogicalKeyboardKey.arrowRight, control: true): ScrollIntent(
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

const Map<ShortcutActivator, Intent> _appleShortcuts =
    <ShortcutActivator, Intent>{
      SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
      SingleActivator(LogicalKeyboardKey.numpadEnter): ActivateIntent(),
      SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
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
      SingleActivator(LogicalKeyboardKey.escape): DismissIntent(),
      SingleActivator(LogicalKeyboardKey.tab): NextFocusIntent(),
      SingleActivator(LogicalKeyboardKey.tab, shift: true):
          PreviousFocusIntent(),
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
