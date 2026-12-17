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
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberTooltipStyle with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    const second = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberTooltipStyle(
        waitDuration: Duration(milliseconds: 200),
        showDuration: Duration(milliseconds: 200),
        exitDuration: Duration(milliseconds: 200),
        trigger: FiberTooltipTrigger.tap,
        anchor: FiberAnchor(offset: FiberOffset(dx: 2, dy: 2)),
        offset: 2,
        isBelowPreferred: false,
        background: FiberFill.none(),
        textStyle: TextStyle(fontSize: 2),
        textAlign: TextAlign.end,
        padding: EdgeInsets.all(2),
        margin: EdgeInsets.all(2),
        shape: FiberPillShape(),
        border: FiberBorderSide(width: 2),
        shadow: FiberShadowLayers(elevation: 2),
        maxWidth: 2,
        minHeight: 2,
        isDismissedOnTap: false,
        motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        arrow: FiberArrow(width: 2),
        isShownOnFocus: false,
        isHoverable: false,
        isEscapeDismissing: false,
        maxLines: 2,
        warmup: Duration(milliseconds: 200),
        isPointerFollowing: false,
        titleStyle: TextStyle(fontSize: 2),
        bodyStyle: TextStyle(fontSize: 2),
        actionStyle: TextStyle(fontSize: 2),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberTooltipStyle sets and clears waitDuration alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(waitDuration: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(waitDuration: () => null);

    // Assert
    expect(changed.waitDuration, const Duration(milliseconds: 200));
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.waitDuration, isNull);
  });

  test('merge of FiberTooltipStyle takes waitDuration from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(waitDuration: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.waitDuration, const Duration(milliseconds: 200));
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears showDuration alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(showDuration: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(showDuration: () => null);

    // Assert
    expect(changed.showDuration, const Duration(milliseconds: 200));
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.showDuration, isNull);
  });

  test('merge of FiberTooltipStyle takes showDuration from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(showDuration: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.showDuration, const Duration(milliseconds: 200));
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears exitDuration alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(exitDuration: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(exitDuration: () => null);

    // Assert
    expect(changed.exitDuration, const Duration(milliseconds: 200));
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.exitDuration, isNull);
  });

  test('merge of FiberTooltipStyle takes exitDuration from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(exitDuration: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.exitDuration, const Duration(milliseconds: 200));
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears trigger alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(trigger: () => FiberTooltipTrigger.tap);
    final cleared = first.copyWith(trigger: () => null);

    // Assert
    expect(changed.trigger, FiberTooltipTrigger.tap);
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.trigger, isNull);
  });

  test('merge of FiberTooltipStyle takes trigger from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(trigger: () => FiberTooltipTrigger.tap);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.trigger, FiberTooltipTrigger.tap);
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears anchor alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(anchor: () => const FiberAnchor(offset: FiberOffset(dx: 2, dy: 2)));
    final cleared = first.copyWith(anchor: () => null);

    // Assert
    expect(changed.anchor, const FiberAnchor(offset: FiberOffset(dx: 2, dy: 2)));
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.anchor, isNull);
  });

  test('merge of FiberTooltipStyle takes anchor from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(
      anchor: () => const FiberAnchor(offset: FiberOffset(dx: 2, dy: 2)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.anchor, const FiberAnchor(offset: FiberOffset(dx: 2, dy: 2)));
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears offset alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(offset: () => 2);
    final cleared = first.copyWith(offset: () => null);

    // Assert
    expect(changed.offset, 2);
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.offset, isNull);
  });

  test('merge of FiberTooltipStyle takes offset from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(offset: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.offset, 2);
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears isBelowPreferred alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(isBelowPreferred: () => false);
    final cleared = first.copyWith(isBelowPreferred: () => null);

    // Assert
    expect(changed.isBelowPreferred, false);
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.isBelowPreferred, isNull);
  });

  test('merge of FiberTooltipStyle takes isBelowPreferred from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(isBelowPreferred: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isBelowPreferred, false);
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears background alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(background: () => const FiberFill.none());
    final cleared = first.copyWith(background: () => null);

    // Assert
    expect(changed.background, const FiberFill.none());
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.background, isNull);
  });

  test('merge of FiberTooltipStyle takes background from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(background: () => const FiberFill.none());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.background, const FiberFill.none());
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears textStyle alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(textStyle: () => const TextStyle(fontSize: 2));
    final cleared = first.copyWith(textStyle: () => null);

    // Assert
    expect(changed.textStyle, const TextStyle(fontSize: 2));
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.textStyle, isNull);
  });

  test('merge of FiberTooltipStyle takes textStyle from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(textStyle: () => const TextStyle(fontSize: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.textStyle, const TextStyle(fontSize: 2));
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears textAlign alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(textAlign: () => TextAlign.end);
    final cleared = first.copyWith(textAlign: () => null);

    // Assert
    expect(changed.textAlign, TextAlign.end);
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.textAlign, isNull);
  });

  test('merge of FiberTooltipStyle takes textAlign from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(textAlign: () => TextAlign.end);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.textAlign, TextAlign.end);
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears padding alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(padding: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(padding: () => null);

    // Assert
    expect(changed.padding, const EdgeInsets.all(2));
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.padding, isNull);
  });

  test('merge of FiberTooltipStyle takes padding from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(padding: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.padding, const EdgeInsets.all(2));
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears margin alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(margin: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(margin: () => null);

    // Assert
    expect(changed.margin, const EdgeInsets.all(2));
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.margin, isNull);
  });

  test('merge of FiberTooltipStyle takes margin from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(margin: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.margin, const EdgeInsets.all(2));
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears shape alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(shape: () => const FiberPillShape());
    final cleared = first.copyWith(shape: () => null);

    // Assert
    expect(changed.shape, const FiberPillShape());
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.shape, isNull);
  });

  test('merge of FiberTooltipStyle takes shape from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(shape: () => const FiberPillShape());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shape, const FiberPillShape());
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears border alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(border: () => const FiberBorderSide(width: 2));
    final cleared = first.copyWith(border: () => null);

    // Assert
    expect(changed.border, const FiberBorderSide(width: 2));
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.border, isNull);
  });

  test('merge of FiberTooltipStyle takes border from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(border: () => const FiberBorderSide(width: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.border, const FiberBorderSide(width: 2));
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears shadow alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(shadow: () => const FiberShadowLayers(elevation: 2));
    final cleared = first.copyWith(shadow: () => null);

    // Assert
    expect(changed.shadow, const FiberShadowLayers(elevation: 2));
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.shadow, isNull);
  });

  test('merge of FiberTooltipStyle takes shadow from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(shadow: () => const FiberShadowLayers(elevation: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shadow, const FiberShadowLayers(elevation: 2));
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears maxWidth alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(maxWidth: () => 2);
    final cleared = first.copyWith(maxWidth: () => null);

    // Assert
    expect(changed.maxWidth, 2);
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.maxWidth, isNull);
  });

  test('merge of FiberTooltipStyle takes maxWidth from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(maxWidth: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.maxWidth, 2);
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears minHeight alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(minHeight: () => 2);
    final cleared = first.copyWith(minHeight: () => null);

    // Assert
    expect(changed.minHeight, 2);
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.minHeight, isNull);
  });

  test('merge of FiberTooltipStyle takes minHeight from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(minHeight: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.minHeight, 2);
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears isDismissedOnTap alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(isDismissedOnTap: () => false);
    final cleared = first.copyWith(isDismissedOnTap: () => null);

    // Assert
    expect(changed.isDismissedOnTap, false);
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.isDismissedOnTap, isNull);
  });

  test('merge of FiberTooltipStyle takes isDismissedOnTap from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(isDismissedOnTap: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isDismissedOnTap, false);
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears motion alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.motion, isNull);
  });

  test('merge of FiberTooltipStyle takes motion from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(
      motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears arrow alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(arrow: () => const FiberArrow(width: 2));
    final cleared = first.copyWith(arrow: () => null);

    // Assert
    expect(changed.arrow, const FiberArrow(width: 2));
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.arrow, isNull);
  });

  test('merge of FiberTooltipStyle takes arrow from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(arrow: () => const FiberArrow(width: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.arrow, const FiberArrow(width: 2));
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears isShownOnFocus alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(isShownOnFocus: () => false);
    final cleared = first.copyWith(isShownOnFocus: () => null);

    // Assert
    expect(changed.isShownOnFocus, false);
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.isShownOnFocus, isNull);
  });

  test('merge of FiberTooltipStyle takes isShownOnFocus from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(isShownOnFocus: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isShownOnFocus, false);
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears isHoverable alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(isHoverable: () => false);
    final cleared = first.copyWith(isHoverable: () => null);

    // Assert
    expect(changed.isHoverable, false);
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.isHoverable, isNull);
  });

  test('merge of FiberTooltipStyle takes isHoverable from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(isHoverable: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isHoverable, false);
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears isEscapeDismissing alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(isEscapeDismissing: () => false);
    final cleared = first.copyWith(isEscapeDismissing: () => null);

    // Assert
    expect(changed.isEscapeDismissing, false);
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.isEscapeDismissing, isNull);
  });

  test('merge of FiberTooltipStyle takes isEscapeDismissing from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(isEscapeDismissing: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isEscapeDismissing, false);
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears maxLines alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(maxLines: () => 2);
    final cleared = first.copyWith(maxLines: () => null);

    // Assert
    expect(changed.maxLines, 2);
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.maxLines, isNull);
  });

  test('merge of FiberTooltipStyle takes maxLines from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(maxLines: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.maxLines, 2);
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears warmup alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(warmup: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(warmup: () => null);

    // Assert
    expect(changed.warmup, const Duration(milliseconds: 200));
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.warmup, isNull);
  });

  test('merge of FiberTooltipStyle takes warmup from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(warmup: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.warmup, const Duration(milliseconds: 200));
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears isPointerFollowing alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(isPointerFollowing: () => false);
    final cleared = first.copyWith(isPointerFollowing: () => null);

    // Assert
    expect(changed.isPointerFollowing, false);
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.isPointerFollowing, isNull);
  });

  test('merge of FiberTooltipStyle takes isPointerFollowing from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(isPointerFollowing: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isPointerFollowing, false);
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears titleStyle alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(titleStyle: () => const TextStyle(fontSize: 2));
    final cleared = first.copyWith(titleStyle: () => null);

    // Assert
    expect(changed.titleStyle, const TextStyle(fontSize: 2));
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.titleStyle, isNull);
  });

  test('merge of FiberTooltipStyle takes titleStyle from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(titleStyle: () => const TextStyle(fontSize: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.titleStyle, const TextStyle(fontSize: 2));
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.bodyStyle, first.bodyStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears bodyStyle alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(bodyStyle: () => const TextStyle(fontSize: 2));
    final cleared = first.copyWith(bodyStyle: () => null);

    // Assert
    expect(changed.bodyStyle, const TextStyle(fontSize: 2));
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.actionStyle, first.actionStyle);
    expect(cleared.bodyStyle, isNull);
  });

  test('merge of FiberTooltipStyle takes bodyStyle from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(bodyStyle: () => const TextStyle(fontSize: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.bodyStyle, const TextStyle(fontSize: 2));
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.actionStyle, first.actionStyle);
  });

  test('copyWith of FiberTooltipStyle sets and clears actionStyle alone', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final changed = first.copyWith(actionStyle: () => const TextStyle(fontSize: 2));
    final cleared = first.copyWith(actionStyle: () => null);

    // Assert
    expect(changed.actionStyle, const TextStyle(fontSize: 2));
    expect(changed.waitDuration, first.waitDuration);
    expect(changed.showDuration, first.showDuration);
    expect(changed.exitDuration, first.exitDuration);
    expect(changed.trigger, first.trigger);
    expect(changed.anchor, first.anchor);
    expect(changed.offset, first.offset);
    expect(changed.isBelowPreferred, first.isBelowPreferred);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.textAlign, first.textAlign);
    expect(changed.padding, first.padding);
    expect(changed.margin, first.margin);
    expect(changed.shape, first.shape);
    expect(changed.border, first.border);
    expect(changed.shadow, first.shadow);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.minHeight, first.minHeight);
    expect(changed.isDismissedOnTap, first.isDismissedOnTap);
    expect(changed.motion, first.motion);
    expect(changed.arrow, first.arrow);
    expect(changed.isShownOnFocus, first.isShownOnFocus);
    expect(changed.isHoverable, first.isHoverable);
    expect(changed.isEscapeDismissing, first.isEscapeDismissing);
    expect(changed.maxLines, first.maxLines);
    expect(changed.warmup, first.warmup);
    expect(changed.isPointerFollowing, first.isPointerFollowing);
    expect(changed.titleStyle, first.titleStyle);
    expect(changed.bodyStyle, first.bodyStyle);
    expect(cleared.actionStyle, isNull);
  });

  test('merge of FiberTooltipStyle takes actionStyle from the other when it sets it', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );
    final other = const FiberTooltipStyle().copyWith(actionStyle: () => const TextStyle(fontSize: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.actionStyle, const TextStyle(fontSize: 2));
    expect(merged.waitDuration, first.waitDuration);
    expect(merged.showDuration, first.showDuration);
    expect(merged.exitDuration, first.exitDuration);
    expect(merged.trigger, first.trigger);
    expect(merged.anchor, first.anchor);
    expect(merged.offset, first.offset);
    expect(merged.isBelowPreferred, first.isBelowPreferred);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.textAlign, first.textAlign);
    expect(merged.padding, first.padding);
    expect(merged.margin, first.margin);
    expect(merged.shape, first.shape);
    expect(merged.border, first.border);
    expect(merged.shadow, first.shadow);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.minHeight, first.minHeight);
    expect(merged.isDismissedOnTap, first.isDismissedOnTap);
    expect(merged.motion, first.motion);
    expect(merged.arrow, first.arrow);
    expect(merged.isShownOnFocus, first.isShownOnFocus);
    expect(merged.isHoverable, first.isHoverable);
    expect(merged.isEscapeDismissing, first.isEscapeDismissing);
    expect(merged.maxLines, first.maxLines);
    expect(merged.warmup, first.warmup);
    expect(merged.isPointerFollowing, first.isPointerFollowing);
    expect(merged.titleStyle, first.titleStyle);
    expect(merged.bodyStyle, first.bodyStyle);
  });

  test('merge of FiberTooltipStyle keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberTooltipStyle(
      waitDuration: Duration(milliseconds: 100),
      showDuration: Duration(milliseconds: 100),
      exitDuration: Duration(milliseconds: 100),
      trigger: FiberTooltipTrigger.hover,
      anchor: FiberAnchor(offset: FiberOffset(dx: 1, dy: 1)),
      offset: 1,
      isBelowPreferred: true,
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      textAlign: TextAlign.start,
      padding: EdgeInsets.all(1),
      margin: EdgeInsets.all(1),
      shape: FiberRectangleShape(),
      border: FiberBorderSide(width: 1),
      shadow: FiberShadowLayers(elevation: 1),
      maxWidth: 1,
      minHeight: 1,
      isDismissedOnTap: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      arrow: FiberArrow(width: 1),
      isShownOnFocus: true,
      isHoverable: true,
      isEscapeDismissing: true,
      maxLines: 1,
      warmup: Duration(milliseconds: 100),
      isPointerFollowing: true,
      titleStyle: TextStyle(fontSize: 1),
      bodyStyle: TextStyle(fontSize: 1),
      actionStyle: TextStyle(fontSize: 1),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
