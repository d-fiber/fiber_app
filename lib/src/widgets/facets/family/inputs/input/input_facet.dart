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

import 'package:fiber_app/src/values/design/motion/motion_spec.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/input/cursor_shape.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/input/keyboard_appearance.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/input/label_behavior.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/input/magnifier_style.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/input/selection_toolbar.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/states.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The cursor, the selection, the label and the keyboard of a field.
///
/// ```dart
/// InputFacet(cursorColor: States<Color>(normal: primary, error: StateValues<Color>(normal: red)), cursorWidth: 2);
/// ```
final class InputFacet with Parity {
  /// The color of the cursor, per state.
  final States<Color>? cursorColor;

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
  final KeyboardAppearance? keyboardAppearance;

  /// The space kept around the field when the screen scrolls to show it.
  final EdgeInsetsGeometry? scrollPadding;

  /// Where the label sits.
  final LabelBehavior? labelBehavior;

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
  final CursorShape? cursorShape;

  /// How the hint fades as the field is typed in.
  final MotionSpec? hintFade;

  /// Whether the hint hides as soon as the field has the focus.
  final bool? isHintHiddenOnFocus;

  /// The toolbar over a selected text.
  final SelectionToolbar? selectionToolbar;

  /// The look of the magnifier.
  final MagnifierStyle? magnifier;

  /// Whether the last letter typed in a password shows a moment.
  ///
  /// Until Fiber reads the setting of the system, the last letter shows on Android only.
  final bool? isLastCharacterShown;

  /// Each value left unset unless given.
  const InputFacet({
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
  InputFacet copyWith({
    States<Color>? Function()? cursorColor,
    double? Function()? cursorWidth,
    double? Function()? cursorHeight,
    Radius? Function()? cursorRadius,
    bool? Function()? isCursorBlinking,
    bool? Function()? isCursorOpacityAnimated,
    Color? Function()? selectionColor,
    Color? Function()? selectionHandleColor,
    bool? Function()? isMagnifierEnabled,
    String? Function()? obscuringCharacter,
    KeyboardAppearance? Function()? keyboardAppearance,
    EdgeInsetsGeometry? Function()? scrollPadding,
    LabelBehavior? Function()? labelBehavior,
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
    CursorShape? Function()? cursorShape,
    MotionSpec? Function()? hintFade,
    bool? Function()? isHintHiddenOnFocus,
    SelectionToolbar? Function()? selectionToolbar,
    MagnifierStyle? Function()? magnifier,
    bool? Function()? isLastCharacterShown,
  }) => InputFacet(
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
  InputFacet merge(InputFacet? other) => other == null
      ? this
      : InputFacet(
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
    ..value(name: 'cursorColor', value: cursorColor)
    ..value(name: 'cursorWidth', value: cursorWidth)
    ..value(name: 'cursorHeight', value: cursorHeight)
    ..value(name: 'cursorRadius', value: cursorRadius)
    ..value(name: 'isCursorBlinking', value: isCursorBlinking)
    ..value(name: 'isCursorOpacityAnimated', value: isCursorOpacityAnimated)
    ..value(name: 'selectionColor', value: selectionColor)
    ..value(name: 'selectionHandleColor', value: selectionHandleColor)
    ..value(name: 'isMagnifierEnabled', value: isMagnifierEnabled)
    ..value(name: 'obscuringCharacter', value: obscuringCharacter)
    ..value(name: 'keyboardAppearance', value: keyboardAppearance)
    ..value(name: 'scrollPadding', value: scrollPadding)
    ..value(name: 'labelBehavior', value: labelBehavior)
    ..value(name: 'isLabelAlignedWithHint', value: isLabelAlignedWithHint)
    ..value(name: 'isDense', value: isDense)
    ..value(name: 'isCounterShown', value: isCounterShown)
    ..value(name: 'minLines', value: minLines)
    ..value(name: 'isAutoGrowing', value: isAutoGrowing)
    ..value(name: 'textAlignVertical', value: textAlignVertical)
    ..value(name: 'selectionHeightStyle', value: selectionHeightStyle)
    ..value(name: 'selectionWidthStyle', value: selectionWidthStyle)
    ..value(name: 'misspelledStyle', value: misspelledStyle)
    ..value(name: 'cursorOffset', value: cursorOffset)
    ..value(name: 'cursorShape', value: cursorShape)
    ..value(name: 'hintFade', value: hintFade)
    ..value(name: 'isHintHiddenOnFocus', value: isHintHiddenOnFocus)
    ..value(name: 'selectionToolbar', value: selectionToolbar)
    ..value(name: 'magnifier', value: magnifier)
    ..value(name: 'isLastCharacterShown', value: isLastCharacterShown);
}
