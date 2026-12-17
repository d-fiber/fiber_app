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

import 'package:fiber_app/src/widgets/style/interaction/keyboard/fiber_activation_key.dart';
import 'package:fiber_app/src/widgets/style/interaction/keyboard/fiber_traversal_policy.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// How a widget answers the keyboard, on a computer and in a browser: its shortcuts and its focus.
///
/// ```dart
/// FiberKeyboardFacet(shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyS, meta: true)], isDefaultAction: true);
/// ```
final class FiberKeyboardFacet with Parity {
  /// The keys that run the action of the widget from anywhere on the screen.
  final List<ShortcutActivator>? shortcuts;

  /// The place of the widget in the order the keyboard moves the focus in.
  final double? focusOrder;

  /// Whether the widget can take the focus.
  final bool? isFocusable;

  /// Whether the widget takes the focus when the screen opens.
  final bool? isAutofocused;

  /// Whether the Tab key passes over the widget.
  final bool? isSkippedInTraversal;

  /// The keys that run the action of the focused widget.
  final List<FiberActivationKey>? activationKeys;

  /// Whether the Escape key closes the widget, such as a menu.
  final bool? isEscapeDismissing;

  /// Whether the widgets inside this one can take the focus.
  final bool? areDescendantsFocusable;

  /// The order the focus moves in through the widgets inside this one.
  final FiberTraversalPolicy? traversalPolicy;

  /// Whether the arrows move the focus inside the widget, after one Tab into it, as in a toolbar.
  final bool? isDirectionalNavigation;

  /// Whether the arrows wrap from the last widget to the first.
  final bool? isFocusWrapped;

  /// The letter that runs the action of the widget with the Alt key, as in a menu.
  final String? accessKey;

  /// Whether the Enter key runs the action of the widget, as the main button of a dialog.
  final bool? isDefaultAction;

  /// Whether the Escape key runs the action of the widget, as the cancel button of a dialog.
  final bool? isCancelAction;

  /// The space kept around the widget when the screen scrolls to show its focus, so that a sticky header does not hide it.
  final EdgeInsetsGeometry? focusScrollPadding;

  /// Each value left unset unless given.
  const FiberKeyboardFacet({
    this.shortcuts,
    this.focusOrder,
    this.isFocusable,
    this.isAutofocused,
    this.isSkippedInTraversal,
    this.activationKeys,
    this.isEscapeDismissing,
    this.areDescendantsFocusable,
    this.traversalPolicy,
    this.isDirectionalNavigation,
    this.isFocusWrapped,
    this.accessKey,
    this.isDefaultAction,
    this.isCancelAction,
    this.focusScrollPadding,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  FiberKeyboardFacet copyWith({
    List<ShortcutActivator>? Function()? shortcuts,
    double? Function()? focusOrder,
    bool? Function()? isFocusable,
    bool? Function()? isAutofocused,
    bool? Function()? isSkippedInTraversal,
    List<FiberActivationKey>? Function()? activationKeys,
    bool? Function()? isEscapeDismissing,
    bool? Function()? areDescendantsFocusable,
    FiberTraversalPolicy? Function()? traversalPolicy,
    bool? Function()? isDirectionalNavigation,
    bool? Function()? isFocusWrapped,
    String? Function()? accessKey,
    bool? Function()? isDefaultAction,
    bool? Function()? isCancelAction,
    EdgeInsetsGeometry? Function()? focusScrollPadding,
  }) => FiberKeyboardFacet(
    shortcuts: shortcuts == null ? this.shortcuts : shortcuts(),
    focusOrder: focusOrder == null ? this.focusOrder : focusOrder(),
    isFocusable: isFocusable == null ? this.isFocusable : isFocusable(),
    isAutofocused: isAutofocused == null ? this.isAutofocused : isAutofocused(),
    isSkippedInTraversal: isSkippedInTraversal == null ? this.isSkippedInTraversal : isSkippedInTraversal(),
    activationKeys: activationKeys == null ? this.activationKeys : activationKeys(),
    isEscapeDismissing: isEscapeDismissing == null ? this.isEscapeDismissing : isEscapeDismissing(),
    areDescendantsFocusable: areDescendantsFocusable == null ? this.areDescendantsFocusable : areDescendantsFocusable(),
    traversalPolicy: traversalPolicy == null ? this.traversalPolicy : traversalPolicy(),
    isDirectionalNavigation: isDirectionalNavigation == null ? this.isDirectionalNavigation : isDirectionalNavigation(),
    isFocusWrapped: isFocusWrapped == null ? this.isFocusWrapped : isFocusWrapped(),
    accessKey: accessKey == null ? this.accessKey : accessKey(),
    isDefaultAction: isDefaultAction == null ? this.isDefaultAction : isDefaultAction(),
    isCancelAction: isCancelAction == null ? this.isCancelAction : isCancelAction(),
    focusScrollPadding: focusScrollPadding == null ? this.focusScrollPadding : focusScrollPadding(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberKeyboardFacet merge(FiberKeyboardFacet? other) => other == null
      ? this
      : FiberKeyboardFacet(
          shortcuts: other.shortcuts ?? shortcuts,
          focusOrder: other.focusOrder ?? focusOrder,
          isFocusable: other.isFocusable ?? isFocusable,
          isAutofocused: other.isAutofocused ?? isAutofocused,
          isSkippedInTraversal: other.isSkippedInTraversal ?? isSkippedInTraversal,
          activationKeys: other.activationKeys ?? activationKeys,
          isEscapeDismissing: other.isEscapeDismissing ?? isEscapeDismissing,
          areDescendantsFocusable: other.areDescendantsFocusable ?? areDescendantsFocusable,
          traversalPolicy: other.traversalPolicy ?? traversalPolicy,
          isDirectionalNavigation: other.isDirectionalNavigation ?? isDirectionalNavigation,
          isFocusWrapped: other.isFocusWrapped ?? isFocusWrapped,
          accessKey: other.accessKey ?? accessKey,
          isDefaultAction: other.isDefaultAction ?? isDefaultAction,
          isCancelAction: other.isCancelAction ?? isCancelAction,
          focusScrollPadding: other.focusScrollPadding ?? focusScrollPadding,
        );

  @override
  void props(ParityProps props) => props
    ..value('shortcuts', shortcuts)
    ..value('focusOrder', focusOrder)
    ..value('isFocusable', isFocusable)
    ..value('isAutofocused', isAutofocused)
    ..value('isSkippedInTraversal', isSkippedInTraversal)
    ..value('activationKeys', activationKeys)
    ..value('isEscapeDismissing', isEscapeDismissing)
    ..value('areDescendantsFocusable', areDescendantsFocusable)
    ..value('traversalPolicy', traversalPolicy)
    ..value('isDirectionalNavigation', isDirectionalNavigation)
    ..value('isFocusWrapped', isFocusWrapped)
    ..value('accessKey', accessKey)
    ..value('isDefaultAction', isDefaultAction)
    ..value('isCancelAction', isCancelAction)
    ..value('focusScrollPadding', focusScrollPadding);
}
