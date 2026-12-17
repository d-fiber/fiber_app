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

import 'package:fiber_app/src/widgets/style/context/fiber_states.dart';
import 'package:fiber_app/src/widgets/style/family/input/fiber_cursor_shape.dart';
import 'package:fiber_app/src/widgets/style/family/input/fiber_keyboard_appearance.dart';
import 'package:fiber_app/src/widgets/style/family/input/fiber_label_behavior.dart';
import 'package:fiber_app/src/widgets/style/family/input/fiber_magnifier_style.dart';
import 'package:fiber_app/src/widgets/style/family/input/fiber_selection_toolbar.dart';
import 'package:fiber_app/src/widgets/style/values/motion/fiber_motion_spec.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The cursor, the selection, the label and the keyboard of a field.
///
/// ```dart
/// FiberInputFacet(cursorColor: FiberStates<Color>(normal: primary, error: FiberStateValues<Color>(normal: red)), cursorWidth: 2);
/// ```
final class FiberInputFacet with Parity {
  /// The color of the cursor, per state.
  final FiberStates<Color>? cursorColor;

  /// The width of the cursor.
  final double? cursorWidth;

  /// The height of the cursor.
  final double? cursorHeight;

  /// The corners of the cursor.
  final Radius? cursorRadius;

  /// Whether the cursor blinks.
  final bool? isCursorBlinking;

  /// Whether the cursor fades as it blinks.
  final bool? isCursorOpacityAnimated;

  /// The color of the selected text.
  final Color? selectionColor;

  /// The color of the handles of the selection.
  final Color? selectionHandleColor;

  /// Whether a magnifier shows while the cursor is dragged.
  final bool? isMagnifierEnabled;

  /// The character shown for each letter of a password.
  final String? obscuringCharacter;

  /// The colors of the keyboard.
  final FiberKeyboardAppearance? keyboardAppearance;

  /// The space kept around the field when the screen scrolls to show it.
  final EdgeInsetsGeometry? scrollPadding;

  /// Where the label sits.
  final FiberLabelBehavior? labelBehavior;

  /// Whether the label lines up with the hint of a field of several lines.
  final bool? isLabelAlignedWithHint;

  /// Whether the field takes less room.
  final bool? isDense;

  /// Whether the count of letters shows.
  final bool? isCounterShown;

  /// The fewest lines the field shows.
  final int? minLines;

  /// Whether the field grows with its text, up to its most lines.
  final bool? isAutoGrowing;

  /// Where the text sits in a high field.
  final TextAlignVertical? textAlignVertical;

  /// How high the selection is drawn.
  final BoxHeightStyle? selectionHeightStyle;

  /// How wide the selection is drawn.
  final BoxWidthStyle? selectionWidthStyle;

  /// The style of a word spelled wrong.
  final TextStyle? misspelledStyle;

  /// How far the cursor moves from its place.
  final Offset? cursorOffset;

  /// The shape of the cursor.
  final FiberCursorShape? cursorShape;

  /// How the hint fades as the field is typed in.
  final FiberMotionSpec? hintFade;

  /// Whether the hint hides as soon as the field has the focus.
  final bool? isHintHiddenOnFocus;

  /// The toolbar over a selected text.
  final FiberSelectionToolbar? selectionToolbar;

  /// The look of the magnifier.
  final FiberMagnifierStyle? magnifier;

  /// Whether the last letter typed in a password shows a moment.
  ///
  /// Until Fiber reads the setting of the system, the last letter shows on Android only.
  final bool? isLastCharacterShown;

  /// Each value left unset unless given.
  const FiberInputFacet({
    this.cursorColor,
    this.cursorWidth,
    this.cursorHeight,
    this.cursorRadius,
    this.isCursorBlinking,
    this.isCursorOpacityAnimated,
    this.selectionColor,
    this.selectionHandleColor,
    this.isMagnifierEnabled,
    this.obscuringCharacter,
    this.keyboardAppearance,
    this.scrollPadding,
    this.labelBehavior,
    this.isLabelAlignedWithHint,
    this.isDense,
    this.isCounterShown,
    this.minLines,
    this.isAutoGrowing,
    this.textAlignVertical,
    this.selectionHeightStyle,
    this.selectionWidthStyle,
    this.misspelledStyle,
    this.cursorOffset,
    this.cursorShape,
    this.hintFade,
    this.isHintHiddenOnFocus,
    this.selectionToolbar,
    this.magnifier,
    this.isLastCharacterShown,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  FiberInputFacet copyWith({
    FiberStates<Color>? Function()? cursorColor,
    double? Function()? cursorWidth,
    double? Function()? cursorHeight,
    Radius? Function()? cursorRadius,
    bool? Function()? isCursorBlinking,
    bool? Function()? isCursorOpacityAnimated,
    Color? Function()? selectionColor,
    Color? Function()? selectionHandleColor,
    bool? Function()? isMagnifierEnabled,
    String? Function()? obscuringCharacter,
    FiberKeyboardAppearance? Function()? keyboardAppearance,
    EdgeInsetsGeometry? Function()? scrollPadding,
    FiberLabelBehavior? Function()? labelBehavior,
    bool? Function()? isLabelAlignedWithHint,
    bool? Function()? isDense,
    bool? Function()? isCounterShown,
    int? Function()? minLines,
    bool? Function()? isAutoGrowing,
    TextAlignVertical? Function()? textAlignVertical,
    BoxHeightStyle? Function()? selectionHeightStyle,
    BoxWidthStyle? Function()? selectionWidthStyle,
    TextStyle? Function()? misspelledStyle,
    Offset? Function()? cursorOffset,
    FiberCursorShape? Function()? cursorShape,
    FiberMotionSpec? Function()? hintFade,
    bool? Function()? isHintHiddenOnFocus,
    FiberSelectionToolbar? Function()? selectionToolbar,
    FiberMagnifierStyle? Function()? magnifier,
    bool? Function()? isLastCharacterShown,
  }) => FiberInputFacet(
    cursorColor: cursorColor == null ? this.cursorColor : cursorColor(),
    cursorWidth: cursorWidth == null ? this.cursorWidth : cursorWidth(),
    cursorHeight: cursorHeight == null ? this.cursorHeight : cursorHeight(),
    cursorRadius: cursorRadius == null ? this.cursorRadius : cursorRadius(),
    isCursorBlinking: isCursorBlinking == null ? this.isCursorBlinking : isCursorBlinking(),
    isCursorOpacityAnimated: isCursorOpacityAnimated == null ? this.isCursorOpacityAnimated : isCursorOpacityAnimated(),
    selectionColor: selectionColor == null ? this.selectionColor : selectionColor(),
    selectionHandleColor: selectionHandleColor == null ? this.selectionHandleColor : selectionHandleColor(),
    isMagnifierEnabled: isMagnifierEnabled == null ? this.isMagnifierEnabled : isMagnifierEnabled(),
    obscuringCharacter: obscuringCharacter == null ? this.obscuringCharacter : obscuringCharacter(),
    keyboardAppearance: keyboardAppearance == null ? this.keyboardAppearance : keyboardAppearance(),
    scrollPadding: scrollPadding == null ? this.scrollPadding : scrollPadding(),
    labelBehavior: labelBehavior == null ? this.labelBehavior : labelBehavior(),
    isLabelAlignedWithHint: isLabelAlignedWithHint == null ? this.isLabelAlignedWithHint : isLabelAlignedWithHint(),
    isDense: isDense == null ? this.isDense : isDense(),
    isCounterShown: isCounterShown == null ? this.isCounterShown : isCounterShown(),
    minLines: minLines == null ? this.minLines : minLines(),
    isAutoGrowing: isAutoGrowing == null ? this.isAutoGrowing : isAutoGrowing(),
    textAlignVertical: textAlignVertical == null ? this.textAlignVertical : textAlignVertical(),
    selectionHeightStyle: selectionHeightStyle == null ? this.selectionHeightStyle : selectionHeightStyle(),
    selectionWidthStyle: selectionWidthStyle == null ? this.selectionWidthStyle : selectionWidthStyle(),
    misspelledStyle: misspelledStyle == null ? this.misspelledStyle : misspelledStyle(),
    cursorOffset: cursorOffset == null ? this.cursorOffset : cursorOffset(),
    cursorShape: cursorShape == null ? this.cursorShape : cursorShape(),
    hintFade: hintFade == null ? this.hintFade : hintFade(),
    isHintHiddenOnFocus: isHintHiddenOnFocus == null ? this.isHintHiddenOnFocus : isHintHiddenOnFocus(),
    selectionToolbar: selectionToolbar == null ? this.selectionToolbar : selectionToolbar(),
    magnifier: magnifier == null ? this.magnifier : magnifier(),
    isLastCharacterShown: isLastCharacterShown == null ? this.isLastCharacterShown : isLastCharacterShown(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberInputFacet merge(FiberInputFacet? other) => other == null
      ? this
      : FiberInputFacet(
          cursorColor: other.cursorColor ?? cursorColor,
          cursorWidth: other.cursorWidth ?? cursorWidth,
          cursorHeight: other.cursorHeight ?? cursorHeight,
          cursorRadius: other.cursorRadius ?? cursorRadius,
          isCursorBlinking: other.isCursorBlinking ?? isCursorBlinking,
          isCursorOpacityAnimated: other.isCursorOpacityAnimated ?? isCursorOpacityAnimated,
          selectionColor: other.selectionColor ?? selectionColor,
          selectionHandleColor: other.selectionHandleColor ?? selectionHandleColor,
          isMagnifierEnabled: other.isMagnifierEnabled ?? isMagnifierEnabled,
          obscuringCharacter: other.obscuringCharacter ?? obscuringCharacter,
          keyboardAppearance: other.keyboardAppearance ?? keyboardAppearance,
          scrollPadding: other.scrollPadding ?? scrollPadding,
          labelBehavior: other.labelBehavior ?? labelBehavior,
          isLabelAlignedWithHint: other.isLabelAlignedWithHint ?? isLabelAlignedWithHint,
          isDense: other.isDense ?? isDense,
          isCounterShown: other.isCounterShown ?? isCounterShown,
          minLines: other.minLines ?? minLines,
          isAutoGrowing: other.isAutoGrowing ?? isAutoGrowing,
          textAlignVertical: other.textAlignVertical ?? textAlignVertical,
          selectionHeightStyle: other.selectionHeightStyle ?? selectionHeightStyle,
          selectionWidthStyle: other.selectionWidthStyle ?? selectionWidthStyle,
          misspelledStyle: other.misspelledStyle ?? misspelledStyle,
          cursorOffset: other.cursorOffset ?? cursorOffset,
          cursorShape: other.cursorShape ?? cursorShape,
          hintFade: other.hintFade ?? hintFade,
          isHintHiddenOnFocus: other.isHintHiddenOnFocus ?? isHintHiddenOnFocus,
          selectionToolbar: other.selectionToolbar ?? selectionToolbar,
          magnifier: other.magnifier ?? magnifier,
          isLastCharacterShown: other.isLastCharacterShown ?? isLastCharacterShown,
        );

  @override
  void props(ParityProps props) => props
    ..value('cursorColor', cursorColor)
    ..value('cursorWidth', cursorWidth)
    ..value('cursorHeight', cursorHeight)
    ..value('cursorRadius', cursorRadius)
    ..value('isCursorBlinking', isCursorBlinking)
    ..value('isCursorOpacityAnimated', isCursorOpacityAnimated)
    ..value('selectionColor', selectionColor)
    ..value('selectionHandleColor', selectionHandleColor)
    ..value('isMagnifierEnabled', isMagnifierEnabled)
    ..value('obscuringCharacter', obscuringCharacter)
    ..value('keyboardAppearance', keyboardAppearance)
    ..value('scrollPadding', scrollPadding)
    ..value('labelBehavior', labelBehavior)
    ..value('isLabelAlignedWithHint', isLabelAlignedWithHint)
    ..value('isDense', isDense)
    ..value('isCounterShown', isCounterShown)
    ..value('minLines', minLines)
    ..value('isAutoGrowing', isAutoGrowing)
    ..value('textAlignVertical', textAlignVertical)
    ..value('selectionHeightStyle', selectionHeightStyle)
    ..value('selectionWidthStyle', selectionWidthStyle)
    ..value('misspelledStyle', misspelledStyle)
    ..value('cursorOffset', cursorOffset)
    ..value('cursorShape', cursorShape)
    ..value('hintFade', hintFade)
    ..value('isHintHiddenOnFocus', isHintHiddenOnFocus)
    ..value('selectionToolbar', selectionToolbar)
    ..value('magnifier', magnifier)
    ..value('isLastCharacterShown', isLastCharacterShown);
}
