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
  test('two FiberLayoutFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    const second = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberLayoutFacet(
        leadingGap: 2,
        trailingGap: 2,
        leadingSize: 2,
        trailingSize: 2,
        slotAlignment: CrossAxisAlignment.end,
        isLabelExpanded: false,
        labelAlignment: Alignment.topLeft,
        isTrailingPinned: false,
        textDirection: FiberTextDirection.rtl,
        isLeadingHiddenWhileLoading: false,
        isTrailingHiddenWhileLoading: false,
        slotPlacement: FiberSlotPlacement.bottom,
        labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
          FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.whenRoomy),
        ),
        layoutPriority: FiberLayoutPriority.slots,
        isIconOnlyWhenTight: false,
        loaderPlacement: FiberLoaderPlacement.overlay,
        isWidthKeptWhileLoading: false,
        leadingVisibility: FiberSlotVisibility.whenEmpty,
        trailingVisibility: FiberSlotVisibility.whenEmpty,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberLayoutFacet sets and clears leadingGap alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(leadingGap: () => 2);
    final cleared = first.copyWith(leadingGap: () => null);

    // Assert
    expect(changed.leadingGap, 2);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.leadingGap, isNull);
  });

  test('merge of FiberLayoutFacet takes leadingGap from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(leadingGap: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.leadingGap, 2);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears trailingGap alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(trailingGap: () => 2);
    final cleared = first.copyWith(trailingGap: () => null);

    // Assert
    expect(changed.trailingGap, 2);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.trailingGap, isNull);
  });

  test('merge of FiberLayoutFacet takes trailingGap from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(trailingGap: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.trailingGap, 2);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears leadingSize alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(leadingSize: () => 2);
    final cleared = first.copyWith(leadingSize: () => null);

    // Assert
    expect(changed.leadingSize, 2);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.leadingSize, isNull);
  });

  test('merge of FiberLayoutFacet takes leadingSize from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(leadingSize: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.leadingSize, 2);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears trailingSize alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(trailingSize: () => 2);
    final cleared = first.copyWith(trailingSize: () => null);

    // Assert
    expect(changed.trailingSize, 2);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.trailingSize, isNull);
  });

  test('merge of FiberLayoutFacet takes trailingSize from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(trailingSize: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.trailingSize, 2);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears slotAlignment alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(slotAlignment: () => CrossAxisAlignment.end);
    final cleared = first.copyWith(slotAlignment: () => null);

    // Assert
    expect(changed.slotAlignment, CrossAxisAlignment.end);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.slotAlignment, isNull);
  });

  test('merge of FiberLayoutFacet takes slotAlignment from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(slotAlignment: () => CrossAxisAlignment.end);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.slotAlignment, CrossAxisAlignment.end);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears isLabelExpanded alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(isLabelExpanded: () => false);
    final cleared = first.copyWith(isLabelExpanded: () => null);

    // Assert
    expect(changed.isLabelExpanded, false);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.isLabelExpanded, isNull);
  });

  test('merge of FiberLayoutFacet takes isLabelExpanded from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(isLabelExpanded: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isLabelExpanded, false);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears labelAlignment alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(labelAlignment: () => Alignment.topLeft);
    final cleared = first.copyWith(labelAlignment: () => null);

    // Assert
    expect(changed.labelAlignment, Alignment.topLeft);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.labelAlignment, isNull);
  });

  test('merge of FiberLayoutFacet takes labelAlignment from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(labelAlignment: () => Alignment.topLeft);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.labelAlignment, Alignment.topLeft);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears isTrailingPinned alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(isTrailingPinned: () => false);
    final cleared = first.copyWith(isTrailingPinned: () => null);

    // Assert
    expect(changed.isTrailingPinned, false);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.isTrailingPinned, isNull);
  });

  test('merge of FiberLayoutFacet takes isTrailingPinned from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(isTrailingPinned: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isTrailingPinned, false);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears textDirection alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(textDirection: () => FiberTextDirection.rtl);
    final cleared = first.copyWith(textDirection: () => null);

    // Assert
    expect(changed.textDirection, FiberTextDirection.rtl);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.textDirection, isNull);
  });

  test('merge of FiberLayoutFacet takes textDirection from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(textDirection: () => FiberTextDirection.rtl);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.textDirection, FiberTextDirection.rtl);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears isLeadingHiddenWhileLoading alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(isLeadingHiddenWhileLoading: () => false);
    final cleared = first.copyWith(isLeadingHiddenWhileLoading: () => null);

    // Assert
    expect(changed.isLeadingHiddenWhileLoading, false);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.isLeadingHiddenWhileLoading, isNull);
  });

  test('merge of FiberLayoutFacet takes isLeadingHiddenWhileLoading from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(isLeadingHiddenWhileLoading: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isLeadingHiddenWhileLoading, false);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears isTrailingHiddenWhileLoading alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(isTrailingHiddenWhileLoading: () => false);
    final cleared = first.copyWith(isTrailingHiddenWhileLoading: () => null);

    // Assert
    expect(changed.isTrailingHiddenWhileLoading, false);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.isTrailingHiddenWhileLoading, isNull);
  });

  test('merge of FiberLayoutFacet takes isTrailingHiddenWhileLoading from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(isTrailingHiddenWhileLoading: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isTrailingHiddenWhileLoading, false);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears slotPlacement alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(slotPlacement: () => FiberSlotPlacement.bottom);
    final cleared = first.copyWith(slotPlacement: () => null);

    // Assert
    expect(changed.slotPlacement, FiberSlotPlacement.bottom);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.slotPlacement, isNull);
  });

  test('merge of FiberLayoutFacet takes slotPlacement from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(slotPlacement: () => FiberSlotPlacement.bottom);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.slotPlacement, FiberSlotPlacement.bottom);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears labelVisibility alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(
      labelVisibility: () => const FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.whenRoomy),
      ),
    );
    final cleared = first.copyWith(labelVisibility: () => null);

    // Assert
    expect(
      changed.labelVisibility,
      const FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.whenRoomy),
      ),
    );
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.labelVisibility, isNull);
  });

  test('merge of FiberLayoutFacet takes labelVisibility from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(
      labelVisibility: () => const FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.whenRoomy),
      ),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(
      merged.labelVisibility,
      const FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.whenRoomy),
      ),
    );
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears layoutPriority alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(layoutPriority: () => FiberLayoutPriority.slots);
    final cleared = first.copyWith(layoutPriority: () => null);

    // Assert
    expect(changed.layoutPriority, FiberLayoutPriority.slots);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.layoutPriority, isNull);
  });

  test('merge of FiberLayoutFacet takes layoutPriority from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(layoutPriority: () => FiberLayoutPriority.slots);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.layoutPriority, FiberLayoutPriority.slots);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears isIconOnlyWhenTight alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(isIconOnlyWhenTight: () => false);
    final cleared = first.copyWith(isIconOnlyWhenTight: () => null);

    // Assert
    expect(changed.isIconOnlyWhenTight, false);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.isIconOnlyWhenTight, isNull);
  });

  test('merge of FiberLayoutFacet takes isIconOnlyWhenTight from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(isIconOnlyWhenTight: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isIconOnlyWhenTight, false);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears loaderPlacement alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(loaderPlacement: () => FiberLoaderPlacement.overlay);
    final cleared = first.copyWith(loaderPlacement: () => null);

    // Assert
    expect(changed.loaderPlacement, FiberLoaderPlacement.overlay);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.loaderPlacement, isNull);
  });

  test('merge of FiberLayoutFacet takes loaderPlacement from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(loaderPlacement: () => FiberLoaderPlacement.overlay);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.loaderPlacement, FiberLoaderPlacement.overlay);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears isWidthKeptWhileLoading alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(isWidthKeptWhileLoading: () => false);
    final cleared = first.copyWith(isWidthKeptWhileLoading: () => null);

    // Assert
    expect(changed.isWidthKeptWhileLoading, false);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.isWidthKeptWhileLoading, isNull);
  });

  test('merge of FiberLayoutFacet takes isWidthKeptWhileLoading from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(isWidthKeptWhileLoading: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isWidthKeptWhileLoading, false);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.leadingVisibility, first.leadingVisibility);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears leadingVisibility alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(leadingVisibility: () => FiberSlotVisibility.whenEmpty);
    final cleared = first.copyWith(leadingVisibility: () => null);

    // Assert
    expect(changed.leadingVisibility, FiberSlotVisibility.whenEmpty);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.trailingVisibility, first.trailingVisibility);
    expect(cleared.leadingVisibility, isNull);
  });

  test('merge of FiberLayoutFacet takes leadingVisibility from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(leadingVisibility: () => FiberSlotVisibility.whenEmpty);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.leadingVisibility, FiberSlotVisibility.whenEmpty);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.trailingVisibility, first.trailingVisibility);
  });

  test('copyWith of FiberLayoutFacet sets and clears trailingVisibility alone', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final changed = first.copyWith(trailingVisibility: () => FiberSlotVisibility.whenEmpty);
    final cleared = first.copyWith(trailingVisibility: () => null);

    // Assert
    expect(changed.trailingVisibility, FiberSlotVisibility.whenEmpty);
    expect(changed.leadingGap, first.leadingGap);
    expect(changed.trailingGap, first.trailingGap);
    expect(changed.leadingSize, first.leadingSize);
    expect(changed.trailingSize, first.trailingSize);
    expect(changed.slotAlignment, first.slotAlignment);
    expect(changed.isLabelExpanded, first.isLabelExpanded);
    expect(changed.labelAlignment, first.labelAlignment);
    expect(changed.isTrailingPinned, first.isTrailingPinned);
    expect(changed.textDirection, first.textDirection);
    expect(changed.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(changed.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(changed.slotPlacement, first.slotPlacement);
    expect(changed.labelVisibility, first.labelVisibility);
    expect(changed.layoutPriority, first.layoutPriority);
    expect(changed.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(changed.loaderPlacement, first.loaderPlacement);
    expect(changed.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(changed.leadingVisibility, first.leadingVisibility);
    expect(cleared.trailingVisibility, isNull);
  });

  test('merge of FiberLayoutFacet takes trailingVisibility from the other when it sets it', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );
    final other = const FiberLayoutFacet().copyWith(trailingVisibility: () => FiberSlotVisibility.whenEmpty);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.trailingVisibility, FiberSlotVisibility.whenEmpty);
    expect(merged.leadingGap, first.leadingGap);
    expect(merged.trailingGap, first.trailingGap);
    expect(merged.leadingSize, first.leadingSize);
    expect(merged.trailingSize, first.trailingSize);
    expect(merged.slotAlignment, first.slotAlignment);
    expect(merged.isLabelExpanded, first.isLabelExpanded);
    expect(merged.labelAlignment, first.labelAlignment);
    expect(merged.isTrailingPinned, first.isTrailingPinned);
    expect(merged.textDirection, first.textDirection);
    expect(merged.isLeadingHiddenWhileLoading, first.isLeadingHiddenWhileLoading);
    expect(merged.isTrailingHiddenWhileLoading, first.isTrailingHiddenWhileLoading);
    expect(merged.slotPlacement, first.slotPlacement);
    expect(merged.labelVisibility, first.labelVisibility);
    expect(merged.layoutPriority, first.layoutPriority);
    expect(merged.isIconOnlyWhenTight, first.isIconOnlyWhenTight);
    expect(merged.loaderPlacement, first.loaderPlacement);
    expect(merged.isWidthKeptWhileLoading, first.isWidthKeptWhileLoading);
    expect(merged.leadingVisibility, first.leadingVisibility);
  });

  test('merge of FiberLayoutFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberLayoutFacet(
      leadingGap: 1,
      trailingGap: 1,
      leadingSize: 1,
      trailingSize: 1,
      slotAlignment: CrossAxisAlignment.start,
      isLabelExpanded: true,
      labelAlignment: Alignment.center,
      isTrailingPinned: true,
      textDirection: FiberTextDirection.inherit,
      isLeadingHiddenWhileLoading: true,
      isTrailingHiddenWhileLoading: true,
      slotPlacement: FiberSlotPlacement.start,
      labelVisibility: FiberResponsive<FiberStates<FiberLabelVisibility>>.all(
        FiberStates<FiberLabelVisibility>.all(FiberLabelVisibility.shown),
      ),
      layoutPriority: FiberLayoutPriority.label,
      isIconOnlyWhenTight: true,
      loaderPlacement: FiberLoaderPlacement.replaceContent,
      isWidthKeptWhileLoading: true,
      leadingVisibility: FiberSlotVisibility.always,
      trailingVisibility: FiberSlotVisibility.always,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
