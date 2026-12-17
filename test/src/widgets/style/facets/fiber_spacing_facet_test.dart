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
  test('two FiberSpacingFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    const second = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberSpacingFacet(
        padding: EdgeInsets.all(2),
        margin: EdgeInsets.all(2),
        gap: 2,
        alignment: Alignment.topLeft,
        mainAlignment: MainAxisAlignment.end,
        crossAlignment: CrossAxisAlignment.end,
        direction: FiberResponsive<Axis>.all(Axis.vertical),
        isReversed: false,
        safeAreaEdges: <FiberEdge>[FiberEdge.end],
        isWrapped: false,
        runGap: 2,
        runAlignment: WrapAlignment.end,
        textBaseline: TextBaseline.ideographic,
        insetKinds: <FiberInsetKind>[FiberInsetKind.systemGestures],
        safeAreaMode: FiberSafeAreaMode.ignore,
        safeAreaMinimum: EdgeInsets.all(2),
        isBottomPaddingKept: false,
        zIndex: 2,
        isScaledWithText: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberSpacingFacet sets and clears padding alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(padding: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(padding: () => null);

    // Assert
    expect(changed.padding, const EdgeInsets.all(2));
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.padding, isNull);
  });

  test('merge of FiberSpacingFacet takes padding from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(padding: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.padding, const EdgeInsets.all(2));
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears margin alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(margin: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(margin: () => null);

    // Assert
    expect(changed.margin, const EdgeInsets.all(2));
    expect(changed.padding, first.padding);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.margin, isNull);
  });

  test('merge of FiberSpacingFacet takes margin from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(margin: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.margin, const EdgeInsets.all(2));
    expect(merged.padding, first.padding);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears gap alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(gap: () => 2);
    final cleared = first.copyWith(gap: () => null);

    // Assert
    expect(changed.gap, 2);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.gap, isNull);
  });

  test('merge of FiberSpacingFacet takes gap from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(gap: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.gap, 2);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears alignment alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(alignment: () => Alignment.topLeft);
    final cleared = first.copyWith(alignment: () => null);

    // Assert
    expect(changed.alignment, Alignment.topLeft);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.alignment, isNull);
  });

  test('merge of FiberSpacingFacet takes alignment from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(alignment: () => Alignment.topLeft);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.alignment, Alignment.topLeft);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears mainAlignment alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(mainAlignment: () => MainAxisAlignment.end);
    final cleared = first.copyWith(mainAlignment: () => null);

    // Assert
    expect(changed.mainAlignment, MainAxisAlignment.end);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.mainAlignment, isNull);
  });

  test('merge of FiberSpacingFacet takes mainAlignment from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(mainAlignment: () => MainAxisAlignment.end);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.mainAlignment, MainAxisAlignment.end);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears crossAlignment alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(crossAlignment: () => CrossAxisAlignment.end);
    final cleared = first.copyWith(crossAlignment: () => null);

    // Assert
    expect(changed.crossAlignment, CrossAxisAlignment.end);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.crossAlignment, isNull);
  });

  test('merge of FiberSpacingFacet takes crossAlignment from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(crossAlignment: () => CrossAxisAlignment.end);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.crossAlignment, CrossAxisAlignment.end);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears direction alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(direction: () => const FiberResponsive<Axis>.all(Axis.vertical));
    final cleared = first.copyWith(direction: () => null);

    // Assert
    expect(changed.direction, const FiberResponsive<Axis>.all(Axis.vertical));
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.direction, isNull);
  });

  test('merge of FiberSpacingFacet takes direction from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(direction: () => const FiberResponsive<Axis>.all(Axis.vertical));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.direction, const FiberResponsive<Axis>.all(Axis.vertical));
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears isReversed alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(isReversed: () => false);
    final cleared = first.copyWith(isReversed: () => null);

    // Assert
    expect(changed.isReversed, false);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.isReversed, isNull);
  });

  test('merge of FiberSpacingFacet takes isReversed from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(isReversed: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isReversed, false);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears safeAreaEdges alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(safeAreaEdges: () => const <FiberEdge>[FiberEdge.end]);
    final cleared = first.copyWith(safeAreaEdges: () => null);

    // Assert
    expect(changed.safeAreaEdges, const <FiberEdge>[FiberEdge.end]);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.safeAreaEdges, isNull);
  });

  test('merge of FiberSpacingFacet takes safeAreaEdges from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(safeAreaEdges: () => const <FiberEdge>[FiberEdge.end]);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.safeAreaEdges, const <FiberEdge>[FiberEdge.end]);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears isWrapped alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(isWrapped: () => false);
    final cleared = first.copyWith(isWrapped: () => null);

    // Assert
    expect(changed.isWrapped, false);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.isWrapped, isNull);
  });

  test('merge of FiberSpacingFacet takes isWrapped from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(isWrapped: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isWrapped, false);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears runGap alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(runGap: () => 2);
    final cleared = first.copyWith(runGap: () => null);

    // Assert
    expect(changed.runGap, 2);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.runGap, isNull);
  });

  test('merge of FiberSpacingFacet takes runGap from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(runGap: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.runGap, 2);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears runAlignment alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(runAlignment: () => WrapAlignment.end);
    final cleared = first.copyWith(runAlignment: () => null);

    // Assert
    expect(changed.runAlignment, WrapAlignment.end);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.runAlignment, isNull);
  });

  test('merge of FiberSpacingFacet takes runAlignment from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(runAlignment: () => WrapAlignment.end);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.runAlignment, WrapAlignment.end);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears textBaseline alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(textBaseline: () => TextBaseline.ideographic);
    final cleared = first.copyWith(textBaseline: () => null);

    // Assert
    expect(changed.textBaseline, TextBaseline.ideographic);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.textBaseline, isNull);
  });

  test('merge of FiberSpacingFacet takes textBaseline from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(textBaseline: () => TextBaseline.ideographic);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.textBaseline, TextBaseline.ideographic);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears insetKinds alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(insetKinds: () => const <FiberInsetKind>[FiberInsetKind.systemGestures]);
    final cleared = first.copyWith(insetKinds: () => null);

    // Assert
    expect(changed.insetKinds, const <FiberInsetKind>[FiberInsetKind.systemGestures]);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.insetKinds, isNull);
  });

  test('merge of FiberSpacingFacet takes insetKinds from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(
      insetKinds: () => const <FiberInsetKind>[FiberInsetKind.systemGestures],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.insetKinds, const <FiberInsetKind>[FiberInsetKind.systemGestures]);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears safeAreaMode alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(safeAreaMode: () => FiberSafeAreaMode.ignore);
    final cleared = first.copyWith(safeAreaMode: () => null);

    // Assert
    expect(changed.safeAreaMode, FiberSafeAreaMode.ignore);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.safeAreaMode, isNull);
  });

  test('merge of FiberSpacingFacet takes safeAreaMode from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(safeAreaMode: () => FiberSafeAreaMode.ignore);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.safeAreaMode, FiberSafeAreaMode.ignore);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears safeAreaMinimum alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(safeAreaMinimum: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(safeAreaMinimum: () => null);

    // Assert
    expect(changed.safeAreaMinimum, const EdgeInsets.all(2));
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.safeAreaMinimum, isNull);
  });

  test('merge of FiberSpacingFacet takes safeAreaMinimum from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(safeAreaMinimum: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.safeAreaMinimum, const EdgeInsets.all(2));
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears isBottomPaddingKept alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(isBottomPaddingKept: () => false);
    final cleared = first.copyWith(isBottomPaddingKept: () => null);

    // Assert
    expect(changed.isBottomPaddingKept, false);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.zIndex, first.zIndex);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.isBottomPaddingKept, isNull);
  });

  test('merge of FiberSpacingFacet takes isBottomPaddingKept from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(isBottomPaddingKept: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isBottomPaddingKept, false);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.zIndex, first.zIndex);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears zIndex alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(zIndex: () => 2);
    final cleared = first.copyWith(zIndex: () => null);

    // Assert
    expect(changed.zIndex, 2);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.zIndex, isNull);
  });

  test('merge of FiberSpacingFacet takes zIndex from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(zIndex: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.zIndex, 2);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSpacingFacet sets and clears isScaledWithText alone', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(isScaledWithText: () => false);
    final cleared = first.copyWith(isScaledWithText: () => null);

    // Assert
    expect(changed.isScaledWithText, false);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.gap, first.gap);
    expect(changed.alignment, first.alignment);
    expect(changed.mainAlignment, first.mainAlignment);
    expect(changed.crossAlignment, first.crossAlignment);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.safeAreaEdges, first.safeAreaEdges);
    expect(changed.isWrapped, first.isWrapped);
    expect(changed.runGap, first.runGap);
    expect(changed.runAlignment, first.runAlignment);
    expect(changed.textBaseline, first.textBaseline);
    expect(changed.insetKinds, first.insetKinds);
    expect(changed.safeAreaMode, first.safeAreaMode);
    expect(changed.safeAreaMinimum, first.safeAreaMinimum);
    expect(changed.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(changed.zIndex, first.zIndex);
    expect(cleared.isScaledWithText, isNull);
  });

  test('merge of FiberSpacingFacet takes isScaledWithText from the other when it sets it', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );
    final other = const FiberSpacingFacet().copyWith(isScaledWithText: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isScaledWithText, false);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.gap, first.gap);
    expect(merged.alignment, first.alignment);
    expect(merged.mainAlignment, first.mainAlignment);
    expect(merged.crossAlignment, first.crossAlignment);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.safeAreaEdges, first.safeAreaEdges);
    expect(merged.isWrapped, first.isWrapped);
    expect(merged.runGap, first.runGap);
    expect(merged.runAlignment, first.runAlignment);
    expect(merged.textBaseline, first.textBaseline);
    expect(merged.insetKinds, first.insetKinds);
    expect(merged.safeAreaMode, first.safeAreaMode);
    expect(merged.safeAreaMinimum, first.safeAreaMinimum);
    expect(merged.isBottomPaddingKept, first.isBottomPaddingKept);
    expect(merged.zIndex, first.zIndex);
  });

  test('merge of FiberSpacingFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberSpacingFacet(
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      gap: 1,
      alignment: Alignment.center,
      mainAlignment: MainAxisAlignment.start,
      crossAlignment: CrossAxisAlignment.start,
      direction: FiberResponsive<Axis>.all(Axis.horizontal),
      isReversed: true,
      safeAreaEdges: <FiberEdge>[FiberEdge.top],
      isWrapped: true,
      runGap: 1,
      runAlignment: WrapAlignment.start,
      textBaseline: TextBaseline.alphabetic,
      insetKinds: <FiberInsetKind>[FiberInsetKind.systemBars],
      safeAreaMode: FiberSafeAreaMode.padding,
      safeAreaMinimum: EdgeInsets.all(1),
      isBottomPaddingKept: true,
      zIndex: 1,
      isScaledWithText: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
