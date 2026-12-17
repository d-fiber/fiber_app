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

import 'dart:ui';

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberInputFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    const second = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberInputFacet(
        cursorColor: FiberStates<Color>.all(Color(0xFF000002)),
        cursorWidth: 2,
        cursorHeight: 2,
        cursorRadius: Radius.circular(2),
        isCursorBlinking: false,
        isCursorOpacityAnimated: false,
        selectionColor: Color(0xFF000002),
        selectionHandleColor: Color(0xFF000002),
        isMagnifierEnabled: false,
        obscuringCharacter: 'b',
        keyboardAppearance: FiberKeyboardAppearance.dark,
        scrollPadding: EdgeInsets.all(2),
        labelBehavior: FiberLabelBehavior.never,
        isLabelAlignedWithHint: false,
        isDense: false,
        isCounterShown: false,
        minLines: 2,
        isAutoGrowing: false,
        textAlignVertical: TextAlignVertical.bottom,
        selectionHeightStyle: BoxHeightStyle.max,
        selectionWidthStyle: BoxWidthStyle.max,
        misspelledStyle: TextStyle(fontSize: 2),
        cursorOffset: Offset(2, 2),
        cursorShape: FiberCursorShape.underscore,
        hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        isHintHiddenOnFocus: false,
        selectionToolbar: FiberSelectionToolbar.none,
        magnifier: FiberMagnifierStyle(zoom: 2),
        isLastCharacterShown: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberInputFacet sets and clears cursorColor alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(cursorColor: () => const FiberStates<Color>.all(Color(0xFF000002)));
    final cleared = first.copyWith(cursorColor: () => null);

    // Assert
    expect(changed.cursorColor, const FiberStates<Color>.all(Color(0xFF000002)));
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.cursorColor, isNull);
  });

  test('merge of FiberInputFacet takes cursorColor from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(cursorColor: () => const FiberStates<Color>.all(Color(0xFF000002)));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.cursorColor, const FiberStates<Color>.all(Color(0xFF000002)));
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears cursorWidth alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(cursorWidth: () => 2);
    final cleared = first.copyWith(cursorWidth: () => null);

    // Assert
    expect(changed.cursorWidth, 2);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.cursorWidth, isNull);
  });

  test('merge of FiberInputFacet takes cursorWidth from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(cursorWidth: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.cursorWidth, 2);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears cursorHeight alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(cursorHeight: () => 2);
    final cleared = first.copyWith(cursorHeight: () => null);

    // Assert
    expect(changed.cursorHeight, 2);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.cursorHeight, isNull);
  });

  test('merge of FiberInputFacet takes cursorHeight from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(cursorHeight: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.cursorHeight, 2);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears cursorRadius alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(cursorRadius: () => const Radius.circular(2));
    final cleared = first.copyWith(cursorRadius: () => null);

    // Assert
    expect(changed.cursorRadius, const Radius.circular(2));
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.cursorRadius, isNull);
  });

  test('merge of FiberInputFacet takes cursorRadius from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(cursorRadius: () => const Radius.circular(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.cursorRadius, const Radius.circular(2));
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears isCursorBlinking alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(isCursorBlinking: () => false);
    final cleared = first.copyWith(isCursorBlinking: () => null);

    // Assert
    expect(changed.isCursorBlinking, false);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.isCursorBlinking, isNull);
  });

  test('merge of FiberInputFacet takes isCursorBlinking from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(isCursorBlinking: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isCursorBlinking, false);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears isCursorOpacityAnimated alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(isCursorOpacityAnimated: () => false);
    final cleared = first.copyWith(isCursorOpacityAnimated: () => null);

    // Assert
    expect(changed.isCursorOpacityAnimated, false);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.isCursorOpacityAnimated, isNull);
  });

  test('merge of FiberInputFacet takes isCursorOpacityAnimated from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(isCursorOpacityAnimated: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isCursorOpacityAnimated, false);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears selectionColor alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(selectionColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(selectionColor: () => null);

    // Assert
    expect(changed.selectionColor, const Color(0xFF000002));
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.selectionColor, isNull);
  });

  test('merge of FiberInputFacet takes selectionColor from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(selectionColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.selectionColor, const Color(0xFF000002));
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears selectionHandleColor alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(selectionHandleColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(selectionHandleColor: () => null);

    // Assert
    expect(changed.selectionHandleColor, const Color(0xFF000002));
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.selectionHandleColor, isNull);
  });

  test('merge of FiberInputFacet takes selectionHandleColor from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(selectionHandleColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.selectionHandleColor, const Color(0xFF000002));
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears isMagnifierEnabled alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(isMagnifierEnabled: () => false);
    final cleared = first.copyWith(isMagnifierEnabled: () => null);

    // Assert
    expect(changed.isMagnifierEnabled, false);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.isMagnifierEnabled, isNull);
  });

  test('merge of FiberInputFacet takes isMagnifierEnabled from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(isMagnifierEnabled: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isMagnifierEnabled, false);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears obscuringCharacter alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(obscuringCharacter: () => 'b');
    final cleared = first.copyWith(obscuringCharacter: () => null);

    // Assert
    expect(changed.obscuringCharacter, 'b');
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.obscuringCharacter, isNull);
  });

  test('merge of FiberInputFacet takes obscuringCharacter from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(obscuringCharacter: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.obscuringCharacter, 'b');
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears keyboardAppearance alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(keyboardAppearance: () => FiberKeyboardAppearance.dark);
    final cleared = first.copyWith(keyboardAppearance: () => null);

    // Assert
    expect(changed.keyboardAppearance, FiberKeyboardAppearance.dark);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.keyboardAppearance, isNull);
  });

  test('merge of FiberInputFacet takes keyboardAppearance from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(keyboardAppearance: () => FiberKeyboardAppearance.dark);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.keyboardAppearance, FiberKeyboardAppearance.dark);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears scrollPadding alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(scrollPadding: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(scrollPadding: () => null);

    // Assert
    expect(changed.scrollPadding, const EdgeInsets.all(2));
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.scrollPadding, isNull);
  });

  test('merge of FiberInputFacet takes scrollPadding from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(scrollPadding: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.scrollPadding, const EdgeInsets.all(2));
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears labelBehavior alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(labelBehavior: () => FiberLabelBehavior.never);
    final cleared = first.copyWith(labelBehavior: () => null);

    // Assert
    expect(changed.labelBehavior, FiberLabelBehavior.never);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.labelBehavior, isNull);
  });

  test('merge of FiberInputFacet takes labelBehavior from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(labelBehavior: () => FiberLabelBehavior.never);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.labelBehavior, FiberLabelBehavior.never);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears isLabelAlignedWithHint alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(isLabelAlignedWithHint: () => false);
    final cleared = first.copyWith(isLabelAlignedWithHint: () => null);

    // Assert
    expect(changed.isLabelAlignedWithHint, false);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.isLabelAlignedWithHint, isNull);
  });

  test('merge of FiberInputFacet takes isLabelAlignedWithHint from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(isLabelAlignedWithHint: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isLabelAlignedWithHint, false);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears isDense alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(isDense: () => false);
    final cleared = first.copyWith(isDense: () => null);

    // Assert
    expect(changed.isDense, false);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.isDense, isNull);
  });

  test('merge of FiberInputFacet takes isDense from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(isDense: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isDense, false);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears isCounterShown alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(isCounterShown: () => false);
    final cleared = first.copyWith(isCounterShown: () => null);

    // Assert
    expect(changed.isCounterShown, false);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.isCounterShown, isNull);
  });

  test('merge of FiberInputFacet takes isCounterShown from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(isCounterShown: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isCounterShown, false);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears minLines alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(minLines: () => 2);
    final cleared = first.copyWith(minLines: () => null);

    // Assert
    expect(changed.minLines, 2);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.minLines, isNull);
  });

  test('merge of FiberInputFacet takes minLines from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(minLines: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.minLines, 2);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears isAutoGrowing alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(isAutoGrowing: () => false);
    final cleared = first.copyWith(isAutoGrowing: () => null);

    // Assert
    expect(changed.isAutoGrowing, false);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.isAutoGrowing, isNull);
  });

  test('merge of FiberInputFacet takes isAutoGrowing from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(isAutoGrowing: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isAutoGrowing, false);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears textAlignVertical alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(textAlignVertical: () => TextAlignVertical.bottom);
    final cleared = first.copyWith(textAlignVertical: () => null);

    // Assert
    expect(changed.textAlignVertical, TextAlignVertical.bottom);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.textAlignVertical, isNull);
  });

  test('merge of FiberInputFacet takes textAlignVertical from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(textAlignVertical: () => TextAlignVertical.bottom);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.textAlignVertical, TextAlignVertical.bottom);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears selectionHeightStyle alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(selectionHeightStyle: () => BoxHeightStyle.max);
    final cleared = first.copyWith(selectionHeightStyle: () => null);

    // Assert
    expect(changed.selectionHeightStyle, BoxHeightStyle.max);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.selectionHeightStyle, isNull);
  });

  test('merge of FiberInputFacet takes selectionHeightStyle from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(selectionHeightStyle: () => BoxHeightStyle.max);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.selectionHeightStyle, BoxHeightStyle.max);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears selectionWidthStyle alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(selectionWidthStyle: () => BoxWidthStyle.max);
    final cleared = first.copyWith(selectionWidthStyle: () => null);

    // Assert
    expect(changed.selectionWidthStyle, BoxWidthStyle.max);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.selectionWidthStyle, isNull);
  });

  test('merge of FiberInputFacet takes selectionWidthStyle from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(selectionWidthStyle: () => BoxWidthStyle.max);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.selectionWidthStyle, BoxWidthStyle.max);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears misspelledStyle alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(misspelledStyle: () => const TextStyle(fontSize: 2));
    final cleared = first.copyWith(misspelledStyle: () => null);

    // Assert
    expect(changed.misspelledStyle, const TextStyle(fontSize: 2));
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.misspelledStyle, isNull);
  });

  test('merge of FiberInputFacet takes misspelledStyle from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(misspelledStyle: () => const TextStyle(fontSize: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.misspelledStyle, const TextStyle(fontSize: 2));
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears cursorOffset alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(cursorOffset: () => const Offset(2, 2));
    final cleared = first.copyWith(cursorOffset: () => null);

    // Assert
    expect(changed.cursorOffset, const Offset(2, 2));
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.cursorOffset, isNull);
  });

  test('merge of FiberInputFacet takes cursorOffset from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(cursorOffset: () => const Offset(2, 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.cursorOffset, const Offset(2, 2));
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears cursorShape alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(cursorShape: () => FiberCursorShape.underscore);
    final cleared = first.copyWith(cursorShape: () => null);

    // Assert
    expect(changed.cursorShape, FiberCursorShape.underscore);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.cursorShape, isNull);
  });

  test('merge of FiberInputFacet takes cursorShape from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(cursorShape: () => FiberCursorShape.underscore);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.cursorShape, FiberCursorShape.underscore);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears hintFade alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(hintFade: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(hintFade: () => null);

    // Assert
    expect(changed.hintFade, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.hintFade, isNull);
  });

  test('merge of FiberInputFacet takes hintFade from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(
      hintFade: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.hintFade, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears isHintHiddenOnFocus alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(isHintHiddenOnFocus: () => false);
    final cleared = first.copyWith(isHintHiddenOnFocus: () => null);

    // Assert
    expect(changed.isHintHiddenOnFocus, false);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.isHintHiddenOnFocus, isNull);
  });

  test('merge of FiberInputFacet takes isHintHiddenOnFocus from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(isHintHiddenOnFocus: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isHintHiddenOnFocus, false);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears selectionToolbar alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(selectionToolbar: () => FiberSelectionToolbar.none);
    final cleared = first.copyWith(selectionToolbar: () => null);

    // Assert
    expect(changed.selectionToolbar, FiberSelectionToolbar.none);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.magnifier, first.magnifier);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.selectionToolbar, isNull);
  });

  test('merge of FiberInputFacet takes selectionToolbar from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(selectionToolbar: () => FiberSelectionToolbar.none);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.selectionToolbar, FiberSelectionToolbar.none);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.magnifier, first.magnifier);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears magnifier alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(magnifier: () => const FiberMagnifierStyle(zoom: 2));
    final cleared = first.copyWith(magnifier: () => null);

    // Assert
    expect(changed.magnifier, const FiberMagnifierStyle(zoom: 2));
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.isLastCharacterShown, first.isLastCharacterShown);
    expect(cleared.magnifier, isNull);
  });

  test('merge of FiberInputFacet takes magnifier from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(magnifier: () => const FiberMagnifierStyle(zoom: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.magnifier, const FiberMagnifierStyle(zoom: 2));
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.isLastCharacterShown, first.isLastCharacterShown);
  });

  test('copyWith of FiberInputFacet sets and clears isLastCharacterShown alone', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final changed = first.copyWith(isLastCharacterShown: () => false);
    final cleared = first.copyWith(isLastCharacterShown: () => null);

    // Assert
    expect(changed.isLastCharacterShown, false);
    expect(changed.cursorColor, first.cursorColor);
    expect(changed.cursorWidth, first.cursorWidth);
    expect(changed.cursorHeight, first.cursorHeight);
    expect(changed.cursorRadius, first.cursorRadius);
    expect(changed.isCursorBlinking, first.isCursorBlinking);
    expect(changed.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(changed.selectionColor, first.selectionColor);
    expect(changed.selectionHandleColor, first.selectionHandleColor);
    expect(changed.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(changed.obscuringCharacter, first.obscuringCharacter);
    expect(changed.keyboardAppearance, first.keyboardAppearance);
    expect(changed.scrollPadding, first.scrollPadding);
    expect(changed.labelBehavior, first.labelBehavior);
    expect(changed.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(changed.isDense, first.isDense);
    expect(changed.isCounterShown, first.isCounterShown);
    expect(changed.minLines, first.minLines);
    expect(changed.isAutoGrowing, first.isAutoGrowing);
    expect(changed.textAlignVertical, first.textAlignVertical);
    expect(changed.selectionHeightStyle, first.selectionHeightStyle);
    expect(changed.selectionWidthStyle, first.selectionWidthStyle);
    expect(changed.misspelledStyle, first.misspelledStyle);
    expect(changed.cursorOffset, first.cursorOffset);
    expect(changed.cursorShape, first.cursorShape);
    expect(changed.hintFade, first.hintFade);
    expect(changed.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(changed.selectionToolbar, first.selectionToolbar);
    expect(changed.magnifier, first.magnifier);
    expect(cleared.isLastCharacterShown, isNull);
  });

  test('merge of FiberInputFacet takes isLastCharacterShown from the other when it sets it', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );
    final other = const FiberInputFacet().copyWith(isLastCharacterShown: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isLastCharacterShown, false);
    expect(merged.cursorColor, first.cursorColor);
    expect(merged.cursorWidth, first.cursorWidth);
    expect(merged.cursorHeight, first.cursorHeight);
    expect(merged.cursorRadius, first.cursorRadius);
    expect(merged.isCursorBlinking, first.isCursorBlinking);
    expect(merged.isCursorOpacityAnimated, first.isCursorOpacityAnimated);
    expect(merged.selectionColor, first.selectionColor);
    expect(merged.selectionHandleColor, first.selectionHandleColor);
    expect(merged.isMagnifierEnabled, first.isMagnifierEnabled);
    expect(merged.obscuringCharacter, first.obscuringCharacter);
    expect(merged.keyboardAppearance, first.keyboardAppearance);
    expect(merged.scrollPadding, first.scrollPadding);
    expect(merged.labelBehavior, first.labelBehavior);
    expect(merged.isLabelAlignedWithHint, first.isLabelAlignedWithHint);
    expect(merged.isDense, first.isDense);
    expect(merged.isCounterShown, first.isCounterShown);
    expect(merged.minLines, first.minLines);
    expect(merged.isAutoGrowing, first.isAutoGrowing);
    expect(merged.textAlignVertical, first.textAlignVertical);
    expect(merged.selectionHeightStyle, first.selectionHeightStyle);
    expect(merged.selectionWidthStyle, first.selectionWidthStyle);
    expect(merged.misspelledStyle, first.misspelledStyle);
    expect(merged.cursorOffset, first.cursorOffset);
    expect(merged.cursorShape, first.cursorShape);
    expect(merged.hintFade, first.hintFade);
    expect(merged.isHintHiddenOnFocus, first.isHintHiddenOnFocus);
    expect(merged.selectionToolbar, first.selectionToolbar);
    expect(merged.magnifier, first.magnifier);
  });

  test('merge of FiberInputFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberInputFacet(
      cursorColor: FiberStates<Color>.all(Color(0xFF000001)),
      cursorWidth: 1,
      cursorHeight: 1,
      cursorRadius: Radius.circular(1),
      isCursorBlinking: true,
      isCursorOpacityAnimated: true,
      selectionColor: Color(0xFF000001),
      selectionHandleColor: Color(0xFF000001),
      isMagnifierEnabled: true,
      obscuringCharacter: 'a',
      keyboardAppearance: FiberKeyboardAppearance.platform,
      scrollPadding: EdgeInsets.all(1),
      labelBehavior: FiberLabelBehavior.auto,
      isLabelAlignedWithHint: true,
      isDense: true,
      isCounterShown: true,
      minLines: 1,
      isAutoGrowing: true,
      textAlignVertical: TextAlignVertical.top,
      selectionHeightStyle: BoxHeightStyle.tight,
      selectionWidthStyle: BoxWidthStyle.tight,
      misspelledStyle: TextStyle(fontSize: 1),
      cursorOffset: Offset(1, 1),
      cursorShape: FiberCursorShape.bar,
      hintFade: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isHintHiddenOnFocus: true,
      selectionToolbar: FiberSelectionToolbar.platform,
      magnifier: FiberMagnifierStyle(zoom: 1),
      isLastCharacterShown: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
