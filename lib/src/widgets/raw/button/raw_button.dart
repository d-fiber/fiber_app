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

import 'package:fiber_app/src/widgets/raw/button/button_layout.dart';
import 'package:fiber_app/src/widgets/raw/button/button_style.dart';
import 'package:fiber_app/src/widgets/raw/button/button_surface.dart';
import 'package:flutter/widgets.dart';

/// A button with a label, drawn from every facet of its [style], that runs its action and shows a loader while the
/// action runs.
///
/// The app builds its `Button` on it, generated into `lib/gen/widgets/button/button.g.dart` from the buttons of its
/// theme, one constructor per getter, so that a screen writes:
///
/// ```dart
/// Button.primary(S.task.save, onTap: provider.save, leading: Icon.checkmark());
/// ```
///
/// and reaches `RawButton` only for a style the theme has no name for:
///
/// ```dart
/// RawButton(label: S.task.save, style: const Buttons().primary.merge(myStyle), onTap: provider.save);
/// ```
///
/// When [onTap] returns a future, the button ignores the next taps and shows its [loader] until the future ends, as
/// the activation of the style says: after `loadingDelay`, for at least `minLoadingDuration`, or never with the
/// policy `dropUntilDone`. An error of the action is not caught. The loader takes the place of the content by
/// default, and the button keeps its width; the layout of the style moves it to a slot or over the content.
///
/// The label sits between [leading] and [trailing], with the gaps, sizes and alignment of the layout of the style,
/// and drops when the layout hides it, while a screen reader still reads it. With no action, or with [isEnabled]
/// false, the button is drawn as its style says once disabled and does not answer.
///
/// It answers each family of devices in its own way, as a `RawSurface` does: haptics on a phone, the cursor and
/// [tooltip] of the style with a mouse, Enter and Space everywhere, and a screen reader reads a button.
final class RawButton extends StatelessWidget {
  /// The text of the button.
  final String label;

  /// The look and the behavior of the button.
  final ButtonStyle style;

  /// Called on a tap, and when the keyboard activates the button; a future shows the loader until it ends.
  final FutureOr<void> Function()? onTap;

  /// Called on a long press; a future shows the loader until it ends.
  final FutureOr<void> Function()? onLongPress;

  /// The widget before the label, such as an icon.
  final Widget? leading;

  /// The widget after the label, such as a chevron.
  final Widget? trailing;

  /// The widget shown while the action runs: a `RawSpinner` drawn from the indicator facet of the style, in the
  /// color of the loader of its foreground, else of its label, when null.
  final Widget? loader;

  /// Whether the button answers; a disabled one is drawn as its style says once disabled.
  final bool isEnabled;

  /// Whether the button shows its loader, whatever its actions do, such as while a form sends.
  final bool isLoading;

  /// Whether the button is selected, which picks the `selected` layer of its facets.
  final bool isSelected;

  /// A text shown next to the button while the mouse rests on it, on a computer and in a browser.
  final String? tooltip;

  /// The focus of the button, one of its own when null.
  final FocusNode? focusNode;

  /// A button that shows [label] in [style].
  const RawButton({
    required this.label,
    required this.style,
    super.key,
    this.onTap,
    this.onLongPress,
    this.leading,
    this.trailing,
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
    builder: (_, status) => ButtonLayout(
      label: label,
      leading: leading,
      trailing: trailing,
      loader: loader ?? buttonSpinnerOf(style: style, context: status.context),
      status: status,
      layout: style.layout,
      spacing: style.spacing,
      sizing: style.sizing,
      typography: style.typography,
      motion: style.motion,
    ),
  );
}
