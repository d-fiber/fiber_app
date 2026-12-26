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

import 'package:fiber_app/src/widgets/raw/button/button_surface.dart';
import 'package:fiber_app/src/widgets/raw/button/button_swap.dart';
import 'package:fiber_app/src/widgets/raw/button/icon_button_style.dart';
import 'package:flutter/widgets.dart';

/// A button that shows an icon alone, drawn from every facet of its [style], that runs its action and shows a
/// loader in place of its icon while the action runs.
///
/// The app builds its `IconButton` on it, generated into `lib/gen/widgets/button/icon_button.g.dart` from the icon
/// buttons of its theme, one constructor per getter, such as `plain`, so that a screen writes:
///
/// ```dart
/// IconButton.plain(icon: Icon.checkmark(), tooltip: S.task.done, onTap: provider.complete);
/// ```
///
/// Since nothing else says what it does, [tooltip] is what a screen reader reads on every device, and it shows next
/// to the button while the mouse rests on it, on a computer and in a browser. An action that returns a future blocks
/// the next taps and shows the [loader], as `RawButton` does, and the button keeps its size.
final class RawIconButton extends StatelessWidget {
  /// The icon of the button.
  final Widget icon;

  /// The look and the behavior of the button.
  final IconButtonStyle style;

  /// Called on a tap, and when the keyboard activates the button; a future shows the loader until it ends.
  final FutureOr<void> Function()? onTap;

  /// Called on a long press; a future shows the loader until it ends.
  final FutureOr<void> Function()? onLongPress;

  /// The widget shown in place of the icon while the action runs: a `RawSpinner` drawn from the indicator facet
  /// of the style when null.
  final Widget? loader;

  /// Whether the button answers; a disabled one is drawn as its style says once disabled.
  final bool isEnabled;

  /// Whether the button shows its loader, whatever its actions do.
  final bool isLoading;

  /// Whether the button is selected, such as a favorite already added.
  final bool isSelected;

  /// What the button does, read by a screen reader on every device and shown while the mouse rests on it on a
  /// computer and in a browser.
  final String? tooltip;

  /// The focus of the button, one of its own when null.
  final FocusNode? focusNode;

  /// A button that shows [icon] in [style].
  const RawIconButton({
    required this.icon,
    required this.style,
    super.key,
    this.onTap,
    this.onLongPress,
    this.loader,
    this.isEnabled = true,
    this.isLoading = false,
    this.isSelected = false,
    this.tooltip,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) => ButtonSurface(
    style: style,
    onTap: onTap,
    onLongPress: onLongPress,
    isEnabled: isEnabled,
    isLoading: isLoading,
    isSelected: isSelected,
    tooltip: tooltip,
    focusNode: focusNode,
    builder: (_, status) => ButtonSwap(
      isSecondShown: status.isLoaderShown,
      first: icon,
      second: loader ?? buttonSpinnerOf(style: style, context: status.context),
      motion: style.motion,
      isFirstSizeKept: true,
    ),
  );
}
