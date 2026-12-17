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
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberAccessibilityFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    const second = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberAccessibilityFacet(
        label: 'b',
        hint: 'b',
        value: 'b',
        tooltip: 'b',
        role: FiberSemanticRole.presentation,
        headingLevel: 2,
        isLiveRegion: false,
        sortKey: 2,
        isContainer: false,
        isExcludingChildren: false,
        isMergingChildren: false,
        isHidden: false,
        identifier: 'b',
        tapHint: 'b',
        longPressHint: 'b',
        liveRegionPoliteness: FiberLiveRegionPoliteness.assertive,
        labelLocale: Locale('fr'),
        isSpelledOut: false,
        traversalParent: 'b',
        traversalChild: 'b',
        isAccessibilityFocusBlocked: false,
        controls: <String>['b'],
        isLargeContentViewerShown: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberAccessibilityFacet sets and clears label alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(label: () => 'b');
    final cleared = first.copyWith(label: () => null);

    // Assert
    expect(changed.label, 'b');
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.label, isNull);
  });

  test('merge of FiberAccessibilityFacet takes label from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(label: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.label, 'b');
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears hint alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(hint: () => 'b');
    final cleared = first.copyWith(hint: () => null);

    // Assert
    expect(changed.hint, 'b');
    expect(changed.label, first.label);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.hint, isNull);
  });

  test('merge of FiberAccessibilityFacet takes hint from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(hint: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.hint, 'b');
    expect(merged.label, first.label);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears value alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(value: () => 'b');
    final cleared = first.copyWith(value: () => null);

    // Assert
    expect(changed.value, 'b');
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.value, isNull);
  });

  test('merge of FiberAccessibilityFacet takes value from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(value: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.value, 'b');
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears tooltip alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(tooltip: () => 'b');
    final cleared = first.copyWith(tooltip: () => null);

    // Assert
    expect(changed.tooltip, 'b');
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.tooltip, isNull);
  });

  test('merge of FiberAccessibilityFacet takes tooltip from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(tooltip: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.tooltip, 'b');
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears role alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(role: () => FiberSemanticRole.presentation);
    final cleared = first.copyWith(role: () => null);

    // Assert
    expect(changed.role, FiberSemanticRole.presentation);
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.role, isNull);
  });

  test('merge of FiberAccessibilityFacet takes role from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(role: () => FiberSemanticRole.presentation);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.role, FiberSemanticRole.presentation);
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears headingLevel alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(headingLevel: () => 2);
    final cleared = first.copyWith(headingLevel: () => null);

    // Assert
    expect(changed.headingLevel, 2);
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.headingLevel, isNull);
  });

  test('merge of FiberAccessibilityFacet takes headingLevel from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(headingLevel: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.headingLevel, 2);
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears isLiveRegion alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(isLiveRegion: () => false);
    final cleared = first.copyWith(isLiveRegion: () => null);

    // Assert
    expect(changed.isLiveRegion, false);
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.isLiveRegion, isNull);
  });

  test('merge of FiberAccessibilityFacet takes isLiveRegion from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(isLiveRegion: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isLiveRegion, false);
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears sortKey alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(sortKey: () => 2);
    final cleared = first.copyWith(sortKey: () => null);

    // Assert
    expect(changed.sortKey, 2);
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.sortKey, isNull);
  });

  test('merge of FiberAccessibilityFacet takes sortKey from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(sortKey: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.sortKey, 2);
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears isContainer alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(isContainer: () => false);
    final cleared = first.copyWith(isContainer: () => null);

    // Assert
    expect(changed.isContainer, false);
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.isContainer, isNull);
  });

  test('merge of FiberAccessibilityFacet takes isContainer from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(isContainer: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isContainer, false);
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears isExcludingChildren alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(isExcludingChildren: () => false);
    final cleared = first.copyWith(isExcludingChildren: () => null);

    // Assert
    expect(changed.isExcludingChildren, false);
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.isExcludingChildren, isNull);
  });

  test('merge of FiberAccessibilityFacet takes isExcludingChildren from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(isExcludingChildren: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isExcludingChildren, false);
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears isMergingChildren alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(isMergingChildren: () => false);
    final cleared = first.copyWith(isMergingChildren: () => null);

    // Assert
    expect(changed.isMergingChildren, false);
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.isMergingChildren, isNull);
  });

  test('merge of FiberAccessibilityFacet takes isMergingChildren from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(isMergingChildren: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isMergingChildren, false);
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears isHidden alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(isHidden: () => false);
    final cleared = first.copyWith(isHidden: () => null);

    // Assert
    expect(changed.isHidden, false);
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.isHidden, isNull);
  });

  test('merge of FiberAccessibilityFacet takes isHidden from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(isHidden: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isHidden, false);
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears identifier alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(identifier: () => 'b');
    final cleared = first.copyWith(identifier: () => null);

    // Assert
    expect(changed.identifier, 'b');
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.identifier, isNull);
  });

  test('merge of FiberAccessibilityFacet takes identifier from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(identifier: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.identifier, 'b');
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears tapHint alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(tapHint: () => 'b');
    final cleared = first.copyWith(tapHint: () => null);

    // Assert
    expect(changed.tapHint, 'b');
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.tapHint, isNull);
  });

  test('merge of FiberAccessibilityFacet takes tapHint from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(tapHint: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.tapHint, 'b');
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears longPressHint alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(longPressHint: () => 'b');
    final cleared = first.copyWith(longPressHint: () => null);

    // Assert
    expect(changed.longPressHint, 'b');
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.longPressHint, isNull);
  });

  test('merge of FiberAccessibilityFacet takes longPressHint from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(longPressHint: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.longPressHint, 'b');
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears liveRegionPoliteness alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(liveRegionPoliteness: () => FiberLiveRegionPoliteness.assertive);
    final cleared = first.copyWith(liveRegionPoliteness: () => null);

    // Assert
    expect(changed.liveRegionPoliteness, FiberLiveRegionPoliteness.assertive);
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.liveRegionPoliteness, isNull);
  });

  test('merge of FiberAccessibilityFacet takes liveRegionPoliteness from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(
      liveRegionPoliteness: () => FiberLiveRegionPoliteness.assertive,
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.liveRegionPoliteness, FiberLiveRegionPoliteness.assertive);
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears labelLocale alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(labelLocale: () => const Locale('fr'));
    final cleared = first.copyWith(labelLocale: () => null);

    // Assert
    expect(changed.labelLocale, const Locale('fr'));
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.labelLocale, isNull);
  });

  test('merge of FiberAccessibilityFacet takes labelLocale from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(labelLocale: () => const Locale('fr'));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.labelLocale, const Locale('fr'));
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears isSpelledOut alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(isSpelledOut: () => false);
    final cleared = first.copyWith(isSpelledOut: () => null);

    // Assert
    expect(changed.isSpelledOut, false);
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.isSpelledOut, isNull);
  });

  test('merge of FiberAccessibilityFacet takes isSpelledOut from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(isSpelledOut: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isSpelledOut, false);
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears traversalParent alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(traversalParent: () => 'b');
    final cleared = first.copyWith(traversalParent: () => null);

    // Assert
    expect(changed.traversalParent, 'b');
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.traversalParent, isNull);
  });

  test('merge of FiberAccessibilityFacet takes traversalParent from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(traversalParent: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.traversalParent, 'b');
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears traversalChild alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(traversalChild: () => 'b');
    final cleared = first.copyWith(traversalChild: () => null);

    // Assert
    expect(changed.traversalChild, 'b');
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.traversalChild, isNull);
  });

  test('merge of FiberAccessibilityFacet takes traversalChild from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(traversalChild: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.traversalChild, 'b');
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears isAccessibilityFocusBlocked alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(isAccessibilityFocusBlocked: () => false);
    final cleared = first.copyWith(isAccessibilityFocusBlocked: () => null);

    // Assert
    expect(changed.isAccessibilityFocusBlocked, false);
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.controls, first.controls);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.isAccessibilityFocusBlocked, isNull);
  });

  test('merge of FiberAccessibilityFacet takes isAccessibilityFocusBlocked from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(isAccessibilityFocusBlocked: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isAccessibilityFocusBlocked, false);
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.controls, first.controls);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears controls alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(controls: () => const <String>['b']);
    final cleared = first.copyWith(controls: () => null);

    // Assert
    expect(changed.controls, const <String>['b']);
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.isLargeContentViewerShown, first.isLargeContentViewerShown);
    expect(cleared.controls, isNull);
  });

  test('merge of FiberAccessibilityFacet takes controls from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(controls: () => const <String>['b']);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.controls, const <String>['b']);
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.isLargeContentViewerShown, first.isLargeContentViewerShown);
  });

  test('copyWith of FiberAccessibilityFacet sets and clears isLargeContentViewerShown alone', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final changed = first.copyWith(isLargeContentViewerShown: () => false);
    final cleared = first.copyWith(isLargeContentViewerShown: () => null);

    // Assert
    expect(changed.isLargeContentViewerShown, false);
    expect(changed.label, first.label);
    expect(changed.hint, first.hint);
    expect(changed.value, first.value);
    expect(changed.tooltip, first.tooltip);
    expect(changed.role, first.role);
    expect(changed.headingLevel, first.headingLevel);
    expect(changed.isLiveRegion, first.isLiveRegion);
    expect(changed.sortKey, first.sortKey);
    expect(changed.isContainer, first.isContainer);
    expect(changed.isExcludingChildren, first.isExcludingChildren);
    expect(changed.isMergingChildren, first.isMergingChildren);
    expect(changed.isHidden, first.isHidden);
    expect(changed.identifier, first.identifier);
    expect(changed.tapHint, first.tapHint);
    expect(changed.longPressHint, first.longPressHint);
    expect(changed.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(changed.labelLocale, first.labelLocale);
    expect(changed.isSpelledOut, first.isSpelledOut);
    expect(changed.traversalParent, first.traversalParent);
    expect(changed.traversalChild, first.traversalChild);
    expect(changed.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(changed.controls, first.controls);
    expect(cleared.isLargeContentViewerShown, isNull);
  });

  test('merge of FiberAccessibilityFacet takes isLargeContentViewerShown from the other when it sets it', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );
    final other = const FiberAccessibilityFacet().copyWith(isLargeContentViewerShown: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isLargeContentViewerShown, false);
    expect(merged.label, first.label);
    expect(merged.hint, first.hint);
    expect(merged.value, first.value);
    expect(merged.tooltip, first.tooltip);
    expect(merged.role, first.role);
    expect(merged.headingLevel, first.headingLevel);
    expect(merged.isLiveRegion, first.isLiveRegion);
    expect(merged.sortKey, first.sortKey);
    expect(merged.isContainer, first.isContainer);
    expect(merged.isExcludingChildren, first.isExcludingChildren);
    expect(merged.isMergingChildren, first.isMergingChildren);
    expect(merged.isHidden, first.isHidden);
    expect(merged.identifier, first.identifier);
    expect(merged.tapHint, first.tapHint);
    expect(merged.longPressHint, first.longPressHint);
    expect(merged.liveRegionPoliteness, first.liveRegionPoliteness);
    expect(merged.labelLocale, first.labelLocale);
    expect(merged.isSpelledOut, first.isSpelledOut);
    expect(merged.traversalParent, first.traversalParent);
    expect(merged.traversalChild, first.traversalChild);
    expect(merged.isAccessibilityFocusBlocked, first.isAccessibilityFocusBlocked);
    expect(merged.controls, first.controls);
  });

  test('merge of FiberAccessibilityFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberAccessibilityFacet(
      label: 'a',
      hint: 'a',
      value: 'a',
      tooltip: 'a',
      role: FiberSemanticRole.none,
      headingLevel: 1,
      isLiveRegion: true,
      sortKey: 1,
      isContainer: true,
      isExcludingChildren: true,
      isMergingChildren: true,
      isHidden: true,
      identifier: 'a',
      tapHint: 'a',
      longPressHint: 'a',
      liveRegionPoliteness: FiberLiveRegionPoliteness.polite,
      labelLocale: Locale('en'),
      isSpelledOut: true,
      traversalParent: 'a',
      traversalChild: 'a',
      isAccessibilityFocusBlocked: true,
      controls: <String>['a'],
      isLargeContentViewerShown: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
