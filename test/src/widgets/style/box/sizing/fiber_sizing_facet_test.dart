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
  test('two FiberSizingFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    const second = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberSizingFacet(
        width: 2,
        height: 2,
        minWidth: 2,
        maxWidth: 2,
        minHeight: 2,
        maxHeight: 2,
        isExpanded: false,
        widthFactor: 2,
        heightFactor: 2,
        aspectRatio: 2,
        isShrinkWrapped: false,
        isMinTargetKept: false,
        widthMode: FiberSizeMode.fill,
        heightMode: FiberSizeMode.fill,
        flex: 2,
        flexFit: FlexFit.loose,
        alignSelf: CrossAxisAlignment.end,
        intrinsicWidth: FiberIntrinsicSize.fitContent,
        hitInsets: EdgeInsets.all(2),
        hitShape: FiberPillShape(),
        isBaselineAligned: false,
        baseline: 2,
        isScaledWithText: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberSizingFacet sets and clears width alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(width: () => 2);
    final cleared = first.copyWith(width: () => null);

    // Assert
    expect(changed.width, 2);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.width, isNull);
  });

  test('merge of FiberSizingFacet takes width from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(width: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.width, 2);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears height alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(height: () => 2);
    final cleared = first.copyWith(height: () => null);

    // Assert
    expect(changed.height, 2);
    expect(changed.width, first.width);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.height, isNull);
  });

  test('merge of FiberSizingFacet takes height from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(height: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.height, 2);
    expect(merged.width, first.width);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears minWidth alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(minWidth: () => 2);
    final cleared = first.copyWith(minWidth: () => null);

    // Assert
    expect(changed.minWidth, 2);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.minWidth, isNull);
  });

  test('merge of FiberSizingFacet takes minWidth from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(minWidth: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.minWidth, 2);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears maxWidth alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(maxWidth: () => 2);
    final cleared = first.copyWith(maxWidth: () => null);

    // Assert
    expect(changed.maxWidth, 2);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.maxWidth, isNull);
  });

  test('merge of FiberSizingFacet takes maxWidth from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(maxWidth: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.maxWidth, 2);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears minHeight alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(minHeight: () => 2);
    final cleared = first.copyWith(minHeight: () => null);

    // Assert
    expect(changed.minHeight, 2);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.minHeight, isNull);
  });

  test('merge of FiberSizingFacet takes minHeight from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(minHeight: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.minHeight, 2);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears maxHeight alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(maxHeight: () => 2);
    final cleared = first.copyWith(maxHeight: () => null);

    // Assert
    expect(changed.maxHeight, 2);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.maxHeight, isNull);
  });

  test('merge of FiberSizingFacet takes maxHeight from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(maxHeight: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.maxHeight, 2);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears isExpanded alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(isExpanded: () => false);
    final cleared = first.copyWith(isExpanded: () => null);

    // Assert
    expect(changed.isExpanded, false);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.isExpanded, isNull);
  });

  test('merge of FiberSizingFacet takes isExpanded from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(isExpanded: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isExpanded, false);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears widthFactor alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(widthFactor: () => 2);
    final cleared = first.copyWith(widthFactor: () => null);

    // Assert
    expect(changed.widthFactor, 2);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.widthFactor, isNull);
  });

  test('merge of FiberSizingFacet takes widthFactor from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(widthFactor: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.widthFactor, 2);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears heightFactor alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(heightFactor: () => 2);
    final cleared = first.copyWith(heightFactor: () => null);

    // Assert
    expect(changed.heightFactor, 2);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.heightFactor, isNull);
  });

  test('merge of FiberSizingFacet takes heightFactor from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(heightFactor: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.heightFactor, 2);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears aspectRatio alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(aspectRatio: () => 2);
    final cleared = first.copyWith(aspectRatio: () => null);

    // Assert
    expect(changed.aspectRatio, 2);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.aspectRatio, isNull);
  });

  test('merge of FiberSizingFacet takes aspectRatio from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(aspectRatio: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.aspectRatio, 2);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears isShrinkWrapped alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(isShrinkWrapped: () => false);
    final cleared = first.copyWith(isShrinkWrapped: () => null);

    // Assert
    expect(changed.isShrinkWrapped, false);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.isShrinkWrapped, isNull);
  });

  test('merge of FiberSizingFacet takes isShrinkWrapped from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(isShrinkWrapped: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isShrinkWrapped, false);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears isMinTargetKept alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(isMinTargetKept: () => false);
    final cleared = first.copyWith(isMinTargetKept: () => null);

    // Assert
    expect(changed.isMinTargetKept, false);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.isMinTargetKept, isNull);
  });

  test('merge of FiberSizingFacet takes isMinTargetKept from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(isMinTargetKept: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isMinTargetKept, false);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears widthMode alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(widthMode: () => FiberSizeMode.fill);
    final cleared = first.copyWith(widthMode: () => null);

    // Assert
    expect(changed.widthMode, FiberSizeMode.fill);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.widthMode, isNull);
  });

  test('merge of FiberSizingFacet takes widthMode from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(widthMode: () => FiberSizeMode.fill);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.widthMode, FiberSizeMode.fill);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears heightMode alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(heightMode: () => FiberSizeMode.fill);
    final cleared = first.copyWith(heightMode: () => null);

    // Assert
    expect(changed.heightMode, FiberSizeMode.fill);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.heightMode, isNull);
  });

  test('merge of FiberSizingFacet takes heightMode from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(heightMode: () => FiberSizeMode.fill);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.heightMode, FiberSizeMode.fill);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears flex alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(flex: () => 2);
    final cleared = first.copyWith(flex: () => null);

    // Assert
    expect(changed.flex, 2);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.flex, isNull);
  });

  test('merge of FiberSizingFacet takes flex from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(flex: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.flex, 2);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears flexFit alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(flexFit: () => FlexFit.loose);
    final cleared = first.copyWith(flexFit: () => null);

    // Assert
    expect(changed.flexFit, FlexFit.loose);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.flexFit, isNull);
  });

  test('merge of FiberSizingFacet takes flexFit from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(flexFit: () => FlexFit.loose);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.flexFit, FlexFit.loose);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears alignSelf alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(alignSelf: () => CrossAxisAlignment.end);
    final cleared = first.copyWith(alignSelf: () => null);

    // Assert
    expect(changed.alignSelf, CrossAxisAlignment.end);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.alignSelf, isNull);
  });

  test('merge of FiberSizingFacet takes alignSelf from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(alignSelf: () => CrossAxisAlignment.end);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.alignSelf, CrossAxisAlignment.end);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears intrinsicWidth alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(intrinsicWidth: () => FiberIntrinsicSize.fitContent);
    final cleared = first.copyWith(intrinsicWidth: () => null);

    // Assert
    expect(changed.intrinsicWidth, FiberIntrinsicSize.fitContent);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.intrinsicWidth, isNull);
  });

  test('merge of FiberSizingFacet takes intrinsicWidth from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(intrinsicWidth: () => FiberIntrinsicSize.fitContent);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.intrinsicWidth, FiberIntrinsicSize.fitContent);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears hitInsets alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(hitInsets: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(hitInsets: () => null);

    // Assert
    expect(changed.hitInsets, const EdgeInsets.all(2));
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.hitInsets, isNull);
  });

  test('merge of FiberSizingFacet takes hitInsets from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(hitInsets: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.hitInsets, const EdgeInsets.all(2));
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears hitShape alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(hitShape: () => const FiberPillShape());
    final cleared = first.copyWith(hitShape: () => null);

    // Assert
    expect(changed.hitShape, const FiberPillShape());
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.hitShape, isNull);
  });

  test('merge of FiberSizingFacet takes hitShape from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(hitShape: () => const FiberPillShape());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.hitShape, const FiberPillShape());
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears isBaselineAligned alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(isBaselineAligned: () => false);
    final cleared = first.copyWith(isBaselineAligned: () => null);

    // Assert
    expect(changed.isBaselineAligned, false);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.baseline, first.baseline);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.isBaselineAligned, isNull);
  });

  test('merge of FiberSizingFacet takes isBaselineAligned from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(isBaselineAligned: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isBaselineAligned, false);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.baseline, first.baseline);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears baseline alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(baseline: () => 2);
    final cleared = first.copyWith(baseline: () => null);

    // Assert
    expect(changed.baseline, 2);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.isScaledWithText, first.isScaledWithText);
    expect(cleared.baseline, isNull);
  });

  test('merge of FiberSizingFacet takes baseline from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(baseline: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.baseline, 2);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.isScaledWithText, first.isScaledWithText);
  });

  test('copyWith of FiberSizingFacet sets and clears isScaledWithText alone', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );

    // Act
    final changed = first.copyWith(isScaledWithText: () => false);
    final cleared = first.copyWith(isScaledWithText: () => null);

    // Assert
    expect(changed.isScaledWithText, false);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.minWidth, first.minWidth);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.isExpanded, first.isExpanded);
    expect(changed.widthFactor, first.widthFactor);
    expect(changed.heightFactor, first.heightFactor);
    expect(changed.aspectRatio, first.aspectRatio);
    expect(changed.isShrinkWrapped, first.isShrinkWrapped);
    expect(changed.isMinTargetKept, first.isMinTargetKept);
    expect(changed.widthMode, first.widthMode);
    expect(changed.heightMode, first.heightMode);
    expect(changed.flex, first.flex);
    expect(changed.flexFit, first.flexFit);
    expect(changed.alignSelf, first.alignSelf);
    expect(changed.intrinsicWidth, first.intrinsicWidth);
    expect(changed.hitInsets, first.hitInsets);
    expect(changed.hitShape, first.hitShape);
    expect(changed.isBaselineAligned, first.isBaselineAligned);
    expect(changed.baseline, first.baseline);
    expect(cleared.isScaledWithText, isNull);
  });

  test('merge of FiberSizingFacet takes isScaledWithText from the other when it sets it', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
      isScaledWithText: true,
    );
    final other = const FiberSizingFacet().copyWith(isScaledWithText: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isScaledWithText, false);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.minWidth, first.minWidth);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.isExpanded, first.isExpanded);
    expect(merged.widthFactor, first.widthFactor);
    expect(merged.heightFactor, first.heightFactor);
    expect(merged.aspectRatio, first.aspectRatio);
    expect(merged.isShrinkWrapped, first.isShrinkWrapped);
    expect(merged.isMinTargetKept, first.isMinTargetKept);
    expect(merged.widthMode, first.widthMode);
    expect(merged.heightMode, first.heightMode);
    expect(merged.flex, first.flex);
    expect(merged.flexFit, first.flexFit);
    expect(merged.alignSelf, first.alignSelf);
    expect(merged.intrinsicWidth, first.intrinsicWidth);
    expect(merged.hitInsets, first.hitInsets);
    expect(merged.hitShape, first.hitShape);
    expect(merged.isBaselineAligned, first.isBaselineAligned);
    expect(merged.baseline, first.baseline);
  });

  test('merge of FiberSizingFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberSizingFacet(
      width: 1,
      height: 1,
      minWidth: 1,
      maxWidth: 1,
      minHeight: 1,
      maxHeight: 1,
      isExpanded: true,
      widthFactor: 1,
      heightFactor: 1,
      aspectRatio: 1,
      isShrinkWrapped: true,
      isMinTargetKept: true,
      widthMode: FiberSizeMode.fixed,
      heightMode: FiberSizeMode.fixed,
      flex: 1,
      flexFit: FlexFit.tight,
      alignSelf: CrossAxisAlignment.start,
      intrinsicWidth: FiberIntrinsicSize.minContent,
      hitInsets: EdgeInsets.all(1),
      hitShape: FiberRectangleShape(),
      isBaselineAligned: true,
      baseline: 1,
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
