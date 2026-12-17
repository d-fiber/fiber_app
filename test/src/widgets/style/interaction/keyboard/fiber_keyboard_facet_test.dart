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
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberKeyboardFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    const second = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberKeyboardFacet(
        shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyB)],
        focusOrder: 2,
        isFocusable: false,
        isAutofocused: false,
        isSkippedInTraversal: false,
        activationKeys: <FiberActivationKey>[FiberActivationKey.gameButtonA],
        isEscapeDismissing: false,
        areDescendantsFocusable: false,
        traversalPolicy: FiberTraversalPolicy.widgetOrder,
        isDirectionalNavigation: false,
        isFocusWrapped: false,
        accessKey: 'b',
        isDefaultAction: false,
        isCancelAction: false,
        focusScrollPadding: EdgeInsets.all(2),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberKeyboardFacet sets and clears shortcuts alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(
      shortcuts: () => const <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyB)],
    );
    final cleared = first.copyWith(shortcuts: () => null);

    // Assert
    expect(changed.shortcuts, const <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyB)]);
    expect(changed.focusOrder, first.focusOrder);
    expect(changed.isFocusable, first.isFocusable);
    expect(changed.isAutofocused, first.isAutofocused);
    expect(changed.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(changed.activationKeys, first.activationKeys);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(changed.traversalPolicy, first.traversalPolicy);
    expect(changed.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(changed.isFocusWrapped, first.isFocusWrapped);
    expect(changed.accessKey, first.accessKey);
    expect(changed.isDefaultAction, first.isDefaultAction);
    expect(changed.isCancelAction, first.isCancelAction);
    expect(changed.focusScrollPadding, first.focusScrollPadding);
    expect(cleared.shortcuts, isNull);
  });

  test('merge of FiberKeyboardFacet takes shortcuts from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(
      shortcuts: () => const <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyB)],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shortcuts, const <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyB)]);
    expect(merged.focusOrder, first.focusOrder);
    expect(merged.isFocusable, first.isFocusable);
    expect(merged.isAutofocused, first.isAutofocused);
    expect(merged.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(merged.activationKeys, first.activationKeys);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(merged.traversalPolicy, first.traversalPolicy);
    expect(merged.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(merged.isFocusWrapped, first.isFocusWrapped);
    expect(merged.accessKey, first.accessKey);
    expect(merged.isDefaultAction, first.isDefaultAction);
    expect(merged.isCancelAction, first.isCancelAction);
    expect(merged.focusScrollPadding, first.focusScrollPadding);
  });

  test('copyWith of FiberKeyboardFacet sets and clears focusOrder alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(focusOrder: () => 2);
    final cleared = first.copyWith(focusOrder: () => null);

    // Assert
    expect(changed.focusOrder, 2);
    expect(changed.shortcuts, first.shortcuts);
    expect(changed.isFocusable, first.isFocusable);
    expect(changed.isAutofocused, first.isAutofocused);
    expect(changed.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(changed.activationKeys, first.activationKeys);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(changed.traversalPolicy, first.traversalPolicy);
    expect(changed.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(changed.isFocusWrapped, first.isFocusWrapped);
    expect(changed.accessKey, first.accessKey);
    expect(changed.isDefaultAction, first.isDefaultAction);
    expect(changed.isCancelAction, first.isCancelAction);
    expect(changed.focusScrollPadding, first.focusScrollPadding);
    expect(cleared.focusOrder, isNull);
  });

  test('merge of FiberKeyboardFacet takes focusOrder from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(focusOrder: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.focusOrder, 2);
    expect(merged.shortcuts, first.shortcuts);
    expect(merged.isFocusable, first.isFocusable);
    expect(merged.isAutofocused, first.isAutofocused);
    expect(merged.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(merged.activationKeys, first.activationKeys);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(merged.traversalPolicy, first.traversalPolicy);
    expect(merged.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(merged.isFocusWrapped, first.isFocusWrapped);
    expect(merged.accessKey, first.accessKey);
    expect(merged.isDefaultAction, first.isDefaultAction);
    expect(merged.isCancelAction, first.isCancelAction);
    expect(merged.focusScrollPadding, first.focusScrollPadding);
  });

  test('copyWith of FiberKeyboardFacet sets and clears isFocusable alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(isFocusable: () => false);
    final cleared = first.copyWith(isFocusable: () => null);

    // Assert
    expect(changed.isFocusable, false);
    expect(changed.shortcuts, first.shortcuts);
    expect(changed.focusOrder, first.focusOrder);
    expect(changed.isAutofocused, first.isAutofocused);
    expect(changed.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(changed.activationKeys, first.activationKeys);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(changed.traversalPolicy, first.traversalPolicy);
    expect(changed.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(changed.isFocusWrapped, first.isFocusWrapped);
    expect(changed.accessKey, first.accessKey);
    expect(changed.isDefaultAction, first.isDefaultAction);
    expect(changed.isCancelAction, first.isCancelAction);
    expect(changed.focusScrollPadding, first.focusScrollPadding);
    expect(cleared.isFocusable, isNull);
  });

  test('merge of FiberKeyboardFacet takes isFocusable from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(isFocusable: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isFocusable, false);
    expect(merged.shortcuts, first.shortcuts);
    expect(merged.focusOrder, first.focusOrder);
    expect(merged.isAutofocused, first.isAutofocused);
    expect(merged.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(merged.activationKeys, first.activationKeys);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(merged.traversalPolicy, first.traversalPolicy);
    expect(merged.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(merged.isFocusWrapped, first.isFocusWrapped);
    expect(merged.accessKey, first.accessKey);
    expect(merged.isDefaultAction, first.isDefaultAction);
    expect(merged.isCancelAction, first.isCancelAction);
    expect(merged.focusScrollPadding, first.focusScrollPadding);
  });

  test('copyWith of FiberKeyboardFacet sets and clears isAutofocused alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(isAutofocused: () => false);
    final cleared = first.copyWith(isAutofocused: () => null);

    // Assert
    expect(changed.isAutofocused, false);
    expect(changed.shortcuts, first.shortcuts);
    expect(changed.focusOrder, first.focusOrder);
    expect(changed.isFocusable, first.isFocusable);
    expect(changed.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(changed.activationKeys, first.activationKeys);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(changed.traversalPolicy, first.traversalPolicy);
    expect(changed.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(changed.isFocusWrapped, first.isFocusWrapped);
    expect(changed.accessKey, first.accessKey);
    expect(changed.isDefaultAction, first.isDefaultAction);
    expect(changed.isCancelAction, first.isCancelAction);
    expect(changed.focusScrollPadding, first.focusScrollPadding);
    expect(cleared.isAutofocused, isNull);
  });

  test('merge of FiberKeyboardFacet takes isAutofocused from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(isAutofocused: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isAutofocused, false);
    expect(merged.shortcuts, first.shortcuts);
    expect(merged.focusOrder, first.focusOrder);
    expect(merged.isFocusable, first.isFocusable);
    expect(merged.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(merged.activationKeys, first.activationKeys);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(merged.traversalPolicy, first.traversalPolicy);
    expect(merged.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(merged.isFocusWrapped, first.isFocusWrapped);
    expect(merged.accessKey, first.accessKey);
    expect(merged.isDefaultAction, first.isDefaultAction);
    expect(merged.isCancelAction, first.isCancelAction);
    expect(merged.focusScrollPadding, first.focusScrollPadding);
  });

  test('copyWith of FiberKeyboardFacet sets and clears isSkippedInTraversal alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(isSkippedInTraversal: () => false);
    final cleared = first.copyWith(isSkippedInTraversal: () => null);

    // Assert
    expect(changed.isSkippedInTraversal, false);
    expect(changed.shortcuts, first.shortcuts);
    expect(changed.focusOrder, first.focusOrder);
    expect(changed.isFocusable, first.isFocusable);
    expect(changed.isAutofocused, first.isAutofocused);
    expect(changed.activationKeys, first.activationKeys);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(changed.traversalPolicy, first.traversalPolicy);
    expect(changed.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(changed.isFocusWrapped, first.isFocusWrapped);
    expect(changed.accessKey, first.accessKey);
    expect(changed.isDefaultAction, first.isDefaultAction);
    expect(changed.isCancelAction, first.isCancelAction);
    expect(changed.focusScrollPadding, first.focusScrollPadding);
    expect(cleared.isSkippedInTraversal, isNull);
  });

  test('merge of FiberKeyboardFacet takes isSkippedInTraversal from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(isSkippedInTraversal: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isSkippedInTraversal, false);
    expect(merged.shortcuts, first.shortcuts);
    expect(merged.focusOrder, first.focusOrder);
    expect(merged.isFocusable, first.isFocusable);
    expect(merged.isAutofocused, first.isAutofocused);
    expect(merged.activationKeys, first.activationKeys);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(merged.traversalPolicy, first.traversalPolicy);
    expect(merged.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(merged.isFocusWrapped, first.isFocusWrapped);
    expect(merged.accessKey, first.accessKey);
    expect(merged.isDefaultAction, first.isDefaultAction);
    expect(merged.isCancelAction, first.isCancelAction);
    expect(merged.focusScrollPadding, first.focusScrollPadding);
  });

  test('copyWith of FiberKeyboardFacet sets and clears activationKeys alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(activationKeys: () => const <FiberActivationKey>[FiberActivationKey.gameButtonA]);
    final cleared = first.copyWith(activationKeys: () => null);

    // Assert
    expect(changed.activationKeys, const <FiberActivationKey>[FiberActivationKey.gameButtonA]);
    expect(changed.shortcuts, first.shortcuts);
    expect(changed.focusOrder, first.focusOrder);
    expect(changed.isFocusable, first.isFocusable);
    expect(changed.isAutofocused, first.isAutofocused);
    expect(changed.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(changed.traversalPolicy, first.traversalPolicy);
    expect(changed.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(changed.isFocusWrapped, first.isFocusWrapped);
    expect(changed.accessKey, first.accessKey);
    expect(changed.isDefaultAction, first.isDefaultAction);
    expect(changed.isCancelAction, first.isCancelAction);
    expect(changed.focusScrollPadding, first.focusScrollPadding);
    expect(cleared.activationKeys, isNull);
  });

  test('merge of FiberKeyboardFacet takes activationKeys from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(
      activationKeys: () => const <FiberActivationKey>[FiberActivationKey.gameButtonA],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.activationKeys, const <FiberActivationKey>[FiberActivationKey.gameButtonA]);
    expect(merged.shortcuts, first.shortcuts);
    expect(merged.focusOrder, first.focusOrder);
    expect(merged.isFocusable, first.isFocusable);
    expect(merged.isAutofocused, first.isAutofocused);
    expect(merged.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(merged.traversalPolicy, first.traversalPolicy);
    expect(merged.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(merged.isFocusWrapped, first.isFocusWrapped);
    expect(merged.accessKey, first.accessKey);
    expect(merged.isDefaultAction, first.isDefaultAction);
    expect(merged.isCancelAction, first.isCancelAction);
    expect(merged.focusScrollPadding, first.focusScrollPadding);
  });

  test('copyWith of FiberKeyboardFacet sets and clears isEscapeDismissing alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(isEscapeDismissing: () => false);
    final cleared = first.copyWith(isEscapeDismissing: () => null);

    // Assert
    expect(changed.isEscapeDismissing, false);
    expect(changed.shortcuts, first.shortcuts);
    expect(changed.focusOrder, first.focusOrder);
    expect(changed.isFocusable, first.isFocusable);
    expect(changed.isAutofocused, first.isAutofocused);
    expect(changed.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(changed.activationKeys, first.activationKeys);
    expect(changed.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(changed.traversalPolicy, first.traversalPolicy);
    expect(changed.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(changed.isFocusWrapped, first.isFocusWrapped);
    expect(changed.accessKey, first.accessKey);
    expect(changed.isDefaultAction, first.isDefaultAction);
    expect(changed.isCancelAction, first.isCancelAction);
    expect(changed.focusScrollPadding, first.focusScrollPadding);
    expect(cleared.isEscapeDismissing, isNull);
  });

  test('merge of FiberKeyboardFacet takes isEscapeDismissing from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(isEscapeDismissing: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isEscapeDismissing, false);
    expect(merged.shortcuts, first.shortcuts);
    expect(merged.focusOrder, first.focusOrder);
    expect(merged.isFocusable, first.isFocusable);
    expect(merged.isAutofocused, first.isAutofocused);
    expect(merged.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(merged.activationKeys, first.activationKeys);
    expect(merged.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(merged.traversalPolicy, first.traversalPolicy);
    expect(merged.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(merged.isFocusWrapped, first.isFocusWrapped);
    expect(merged.accessKey, first.accessKey);
    expect(merged.isDefaultAction, first.isDefaultAction);
    expect(merged.isCancelAction, first.isCancelAction);
    expect(merged.focusScrollPadding, first.focusScrollPadding);
  });

  test('copyWith of FiberKeyboardFacet sets and clears areDescendantsFocusable alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(areDescendantsFocusable: () => false);
    final cleared = first.copyWith(areDescendantsFocusable: () => null);

    // Assert
    expect(changed.areDescendantsFocusable, false);
    expect(changed.shortcuts, first.shortcuts);
    expect(changed.focusOrder, first.focusOrder);
    expect(changed.isFocusable, first.isFocusable);
    expect(changed.isAutofocused, first.isAutofocused);
    expect(changed.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(changed.activationKeys, first.activationKeys);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.traversalPolicy, first.traversalPolicy);
    expect(changed.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(changed.isFocusWrapped, first.isFocusWrapped);
    expect(changed.accessKey, first.accessKey);
    expect(changed.isDefaultAction, first.isDefaultAction);
    expect(changed.isCancelAction, first.isCancelAction);
    expect(changed.focusScrollPadding, first.focusScrollPadding);
    expect(cleared.areDescendantsFocusable, isNull);
  });

  test('merge of FiberKeyboardFacet takes areDescendantsFocusable from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(areDescendantsFocusable: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.areDescendantsFocusable, false);
    expect(merged.shortcuts, first.shortcuts);
    expect(merged.focusOrder, first.focusOrder);
    expect(merged.isFocusable, first.isFocusable);
    expect(merged.isAutofocused, first.isAutofocused);
    expect(merged.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(merged.activationKeys, first.activationKeys);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.traversalPolicy, first.traversalPolicy);
    expect(merged.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(merged.isFocusWrapped, first.isFocusWrapped);
    expect(merged.accessKey, first.accessKey);
    expect(merged.isDefaultAction, first.isDefaultAction);
    expect(merged.isCancelAction, first.isCancelAction);
    expect(merged.focusScrollPadding, first.focusScrollPadding);
  });

  test('copyWith of FiberKeyboardFacet sets and clears traversalPolicy alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(traversalPolicy: () => FiberTraversalPolicy.widgetOrder);
    final cleared = first.copyWith(traversalPolicy: () => null);

    // Assert
    expect(changed.traversalPolicy, FiberTraversalPolicy.widgetOrder);
    expect(changed.shortcuts, first.shortcuts);
    expect(changed.focusOrder, first.focusOrder);
    expect(changed.isFocusable, first.isFocusable);
    expect(changed.isAutofocused, first.isAutofocused);
    expect(changed.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(changed.activationKeys, first.activationKeys);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(changed.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(changed.isFocusWrapped, first.isFocusWrapped);
    expect(changed.accessKey, first.accessKey);
    expect(changed.isDefaultAction, first.isDefaultAction);
    expect(changed.isCancelAction, first.isCancelAction);
    expect(changed.focusScrollPadding, first.focusScrollPadding);
    expect(cleared.traversalPolicy, isNull);
  });

  test('merge of FiberKeyboardFacet takes traversalPolicy from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(traversalPolicy: () => FiberTraversalPolicy.widgetOrder);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.traversalPolicy, FiberTraversalPolicy.widgetOrder);
    expect(merged.shortcuts, first.shortcuts);
    expect(merged.focusOrder, first.focusOrder);
    expect(merged.isFocusable, first.isFocusable);
    expect(merged.isAutofocused, first.isAutofocused);
    expect(merged.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(merged.activationKeys, first.activationKeys);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(merged.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(merged.isFocusWrapped, first.isFocusWrapped);
    expect(merged.accessKey, first.accessKey);
    expect(merged.isDefaultAction, first.isDefaultAction);
    expect(merged.isCancelAction, first.isCancelAction);
    expect(merged.focusScrollPadding, first.focusScrollPadding);
  });

  test('copyWith of FiberKeyboardFacet sets and clears isDirectionalNavigation alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(isDirectionalNavigation: () => false);
    final cleared = first.copyWith(isDirectionalNavigation: () => null);

    // Assert
    expect(changed.isDirectionalNavigation, false);
    expect(changed.shortcuts, first.shortcuts);
    expect(changed.focusOrder, first.focusOrder);
    expect(changed.isFocusable, first.isFocusable);
    expect(changed.isAutofocused, first.isAutofocused);
    expect(changed.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(changed.activationKeys, first.activationKeys);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(changed.traversalPolicy, first.traversalPolicy);
    expect(changed.isFocusWrapped, first.isFocusWrapped);
    expect(changed.accessKey, first.accessKey);
    expect(changed.isDefaultAction, first.isDefaultAction);
    expect(changed.isCancelAction, first.isCancelAction);
    expect(changed.focusScrollPadding, first.focusScrollPadding);
    expect(cleared.isDirectionalNavigation, isNull);
  });

  test('merge of FiberKeyboardFacet takes isDirectionalNavigation from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(isDirectionalNavigation: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isDirectionalNavigation, false);
    expect(merged.shortcuts, first.shortcuts);
    expect(merged.focusOrder, first.focusOrder);
    expect(merged.isFocusable, first.isFocusable);
    expect(merged.isAutofocused, first.isAutofocused);
    expect(merged.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(merged.activationKeys, first.activationKeys);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(merged.traversalPolicy, first.traversalPolicy);
    expect(merged.isFocusWrapped, first.isFocusWrapped);
    expect(merged.accessKey, first.accessKey);
    expect(merged.isDefaultAction, first.isDefaultAction);
    expect(merged.isCancelAction, first.isCancelAction);
    expect(merged.focusScrollPadding, first.focusScrollPadding);
  });

  test('copyWith of FiberKeyboardFacet sets and clears isFocusWrapped alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(isFocusWrapped: () => false);
    final cleared = first.copyWith(isFocusWrapped: () => null);

    // Assert
    expect(changed.isFocusWrapped, false);
    expect(changed.shortcuts, first.shortcuts);
    expect(changed.focusOrder, first.focusOrder);
    expect(changed.isFocusable, first.isFocusable);
    expect(changed.isAutofocused, first.isAutofocused);
    expect(changed.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(changed.activationKeys, first.activationKeys);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(changed.traversalPolicy, first.traversalPolicy);
    expect(changed.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(changed.accessKey, first.accessKey);
    expect(changed.isDefaultAction, first.isDefaultAction);
    expect(changed.isCancelAction, first.isCancelAction);
    expect(changed.focusScrollPadding, first.focusScrollPadding);
    expect(cleared.isFocusWrapped, isNull);
  });

  test('merge of FiberKeyboardFacet takes isFocusWrapped from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(isFocusWrapped: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isFocusWrapped, false);
    expect(merged.shortcuts, first.shortcuts);
    expect(merged.focusOrder, first.focusOrder);
    expect(merged.isFocusable, first.isFocusable);
    expect(merged.isAutofocused, first.isAutofocused);
    expect(merged.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(merged.activationKeys, first.activationKeys);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(merged.traversalPolicy, first.traversalPolicy);
    expect(merged.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(merged.accessKey, first.accessKey);
    expect(merged.isDefaultAction, first.isDefaultAction);
    expect(merged.isCancelAction, first.isCancelAction);
    expect(merged.focusScrollPadding, first.focusScrollPadding);
  });

  test('copyWith of FiberKeyboardFacet sets and clears accessKey alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(accessKey: () => 'b');
    final cleared = first.copyWith(accessKey: () => null);

    // Assert
    expect(changed.accessKey, 'b');
    expect(changed.shortcuts, first.shortcuts);
    expect(changed.focusOrder, first.focusOrder);
    expect(changed.isFocusable, first.isFocusable);
    expect(changed.isAutofocused, first.isAutofocused);
    expect(changed.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(changed.activationKeys, first.activationKeys);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(changed.traversalPolicy, first.traversalPolicy);
    expect(changed.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(changed.isFocusWrapped, first.isFocusWrapped);
    expect(changed.isDefaultAction, first.isDefaultAction);
    expect(changed.isCancelAction, first.isCancelAction);
    expect(changed.focusScrollPadding, first.focusScrollPadding);
    expect(cleared.accessKey, isNull);
  });

  test('merge of FiberKeyboardFacet takes accessKey from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(accessKey: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.accessKey, 'b');
    expect(merged.shortcuts, first.shortcuts);
    expect(merged.focusOrder, first.focusOrder);
    expect(merged.isFocusable, first.isFocusable);
    expect(merged.isAutofocused, first.isAutofocused);
    expect(merged.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(merged.activationKeys, first.activationKeys);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(merged.traversalPolicy, first.traversalPolicy);
    expect(merged.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(merged.isFocusWrapped, first.isFocusWrapped);
    expect(merged.isDefaultAction, first.isDefaultAction);
    expect(merged.isCancelAction, first.isCancelAction);
    expect(merged.focusScrollPadding, first.focusScrollPadding);
  });

  test('copyWith of FiberKeyboardFacet sets and clears isDefaultAction alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(isDefaultAction: () => false);
    final cleared = first.copyWith(isDefaultAction: () => null);

    // Assert
    expect(changed.isDefaultAction, false);
    expect(changed.shortcuts, first.shortcuts);
    expect(changed.focusOrder, first.focusOrder);
    expect(changed.isFocusable, first.isFocusable);
    expect(changed.isAutofocused, first.isAutofocused);
    expect(changed.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(changed.activationKeys, first.activationKeys);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(changed.traversalPolicy, first.traversalPolicy);
    expect(changed.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(changed.isFocusWrapped, first.isFocusWrapped);
    expect(changed.accessKey, first.accessKey);
    expect(changed.isCancelAction, first.isCancelAction);
    expect(changed.focusScrollPadding, first.focusScrollPadding);
    expect(cleared.isDefaultAction, isNull);
  });

  test('merge of FiberKeyboardFacet takes isDefaultAction from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(isDefaultAction: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isDefaultAction, false);
    expect(merged.shortcuts, first.shortcuts);
    expect(merged.focusOrder, first.focusOrder);
    expect(merged.isFocusable, first.isFocusable);
    expect(merged.isAutofocused, first.isAutofocused);
    expect(merged.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(merged.activationKeys, first.activationKeys);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(merged.traversalPolicy, first.traversalPolicy);
    expect(merged.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(merged.isFocusWrapped, first.isFocusWrapped);
    expect(merged.accessKey, first.accessKey);
    expect(merged.isCancelAction, first.isCancelAction);
    expect(merged.focusScrollPadding, first.focusScrollPadding);
  });

  test('copyWith of FiberKeyboardFacet sets and clears isCancelAction alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(isCancelAction: () => false);
    final cleared = first.copyWith(isCancelAction: () => null);

    // Assert
    expect(changed.isCancelAction, false);
    expect(changed.shortcuts, first.shortcuts);
    expect(changed.focusOrder, first.focusOrder);
    expect(changed.isFocusable, first.isFocusable);
    expect(changed.isAutofocused, first.isAutofocused);
    expect(changed.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(changed.activationKeys, first.activationKeys);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(changed.traversalPolicy, first.traversalPolicy);
    expect(changed.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(changed.isFocusWrapped, first.isFocusWrapped);
    expect(changed.accessKey, first.accessKey);
    expect(changed.isDefaultAction, first.isDefaultAction);
    expect(changed.focusScrollPadding, first.focusScrollPadding);
    expect(cleared.isCancelAction, isNull);
  });

  test('merge of FiberKeyboardFacet takes isCancelAction from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(isCancelAction: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isCancelAction, false);
    expect(merged.shortcuts, first.shortcuts);
    expect(merged.focusOrder, first.focusOrder);
    expect(merged.isFocusable, first.isFocusable);
    expect(merged.isAutofocused, first.isAutofocused);
    expect(merged.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(merged.activationKeys, first.activationKeys);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(merged.traversalPolicy, first.traversalPolicy);
    expect(merged.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(merged.isFocusWrapped, first.isFocusWrapped);
    expect(merged.accessKey, first.accessKey);
    expect(merged.isDefaultAction, first.isDefaultAction);
    expect(merged.focusScrollPadding, first.focusScrollPadding);
  });

  test('copyWith of FiberKeyboardFacet sets and clears focusScrollPadding alone', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final changed = first.copyWith(focusScrollPadding: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(focusScrollPadding: () => null);

    // Assert
    expect(changed.focusScrollPadding, const EdgeInsets.all(2));
    expect(changed.shortcuts, first.shortcuts);
    expect(changed.focusOrder, first.focusOrder);
    expect(changed.isFocusable, first.isFocusable);
    expect(changed.isAutofocused, first.isAutofocused);
    expect(changed.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(changed.activationKeys, first.activationKeys);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(changed.traversalPolicy, first.traversalPolicy);
    expect(changed.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(changed.isFocusWrapped, first.isFocusWrapped);
    expect(changed.accessKey, first.accessKey);
    expect(changed.isDefaultAction, first.isDefaultAction);
    expect(changed.isCancelAction, first.isCancelAction);
    expect(cleared.focusScrollPadding, isNull);
  });

  test('merge of FiberKeyboardFacet takes focusScrollPadding from the other when it sets it', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );
    final other = const FiberKeyboardFacet().copyWith(focusScrollPadding: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.focusScrollPadding, const EdgeInsets.all(2));
    expect(merged.shortcuts, first.shortcuts);
    expect(merged.focusOrder, first.focusOrder);
    expect(merged.isFocusable, first.isFocusable);
    expect(merged.isAutofocused, first.isAutofocused);
    expect(merged.isSkippedInTraversal, first.isSkippedInTraversal);
    expect(merged.activationKeys, first.activationKeys);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.areDescendantsFocusable, first.areDescendantsFocusable);
    expect(merged.traversalPolicy, first.traversalPolicy);
    expect(merged.isDirectionalNavigation, first.isDirectionalNavigation);
    expect(merged.isFocusWrapped, first.isFocusWrapped);
    expect(merged.accessKey, first.accessKey);
    expect(merged.isDefaultAction, first.isDefaultAction);
    expect(merged.isCancelAction, first.isCancelAction);
  });

  test('merge of FiberKeyboardFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberKeyboardFacet(
      shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyA)],
      focusOrder: 1,
      isFocusable: true,
      isAutofocused: true,
      isSkippedInTraversal: true,
      activationKeys: <FiberActivationKey>[FiberActivationKey.enter],
      isEscapeDismissing: true,
      areDescendantsFocusable: true,
      traversalPolicy: FiberTraversalPolicy.ordered,
      isDirectionalNavigation: true,
      isFocusWrapped: true,
      accessKey: 'a',
      isDefaultAction: true,
      isCancelAction: true,
      focusScrollPadding: EdgeInsets.all(1),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
