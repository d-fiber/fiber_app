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

import 'package:fiber_app/src/widgets/style/states/fiber_active_states.dart';
import 'package:fiber_app/src/widgets/style/states/fiber_state.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// A value for a widget at rest and for each state that follows the user, the device or the availability of the
/// widget.
///
/// Only [normal] is required. A widget takes the value of the first state it is in that has one, in the order of
/// `FiberState.interactionOrder`, and [normal] when none has one:
///
/// ```dart
/// const border = FiberStateValues<Color>(normal: grey, hovered: blue, pressed: darkBlue);
/// border.resolve(const FiberActiveStates(isPressed: true, isHovered: true)); // darkBlue
/// border.resolve(const FiberActiveStates(isFocused: true)); // grey
/// ```
///
/// It is also the set of looks of a value layer of `FiberStates`, such as the looks of a selected chip.
final class FiberStateValues<T extends Object> with Parity {
  /// The value at rest.
  final T normal;

  /// The value while the widget does not answer.
  final T? disabled;

  /// The value while the value of the widget can be read but not changed.
  final T? readOnly;

  /// The value while the widget runs an action.
  final T? loading;

  /// The value while the content of the widget is not loaded yet.
  final T? skeleton;

  /// The value while something dragged over the widget would be refused.
  final T? dropRejected;

  /// The value while something dragged over the widget would be taken.
  final T? dragOver;

  /// The value while the widget follows a drag.
  final T? dragged;

  /// The value while the widget is held down for longer than a long press.
  final T? longPressed;

  /// The value while the widget is held down.
  final T? pressed;

  /// The value while the widget has the focus and shows it.
  final T? focusVisible;

  /// The value while the widget has the focus.
  final T? focused;

  /// The value while a widget inside this one has the focus.
  final T? focusWithin;

  /// The value while the widget is the active choice of its list.
  final T? highlighted;

  /// The value while the mouse rests over the widget.
  final T? hovered;

  /// The value while content scrolls under the widget.
  final T? scrolledUnder;

  /// The value while the widget sticks to an edge of its scrolling area.
  final T? stuck;

  /// The value while the widget is the one its scrolling area settled on.
  final T? snapped;

  /// The value while the scrolling area of the widget is at its start.
  final T? atScrollStart;

  /// The value while the scrolling area of the widget is at its end.
  final T? atScrollEnd;

  /// The value while the scrolling area of the widget has moved away from its start.
  final T? scrolled;

  /// The value while the window of the app is not the one in front.
  final T? windowInactive;

  /// The value while the keyboard of the screen is shown.
  final T? keyboardVisible;

  /// The value while the list of the widget is being edited.
  final T? editMode;

  /// A value for each state, [normal] for those left null.
  const FiberStateValues({
    required this.normal,
    this.disabled,
    this.readOnly,
    this.loading,
    this.skeleton,
    this.dropRejected,
    this.dragOver,
    this.dragged,
    this.longPressed,
    this.pressed,
    this.focusVisible,
    this.focused,
    this.focusWithin,
    this.highlighted,
    this.hovered,
    this.scrolledUnder,
    this.stuck,
    this.snapped,
    this.atScrollStart,
    this.atScrollEnd,
    this.scrolled,
    this.windowInactive,
    this.keyboardVisible,
    this.editMode,
  });

  /// [value] in every state.
  const FiberStateValues.all(T value)
    : normal = value,
      disabled = null,
      readOnly = null,
      loading = null,
      skeleton = null,
      dropRejected = null,
      dragOver = null,
      dragged = null,
      longPressed = null,
      pressed = null,
      focusVisible = null,
      focused = null,
      focusWithin = null,
      highlighted = null,
      hovered = null,
      scrolledUnder = null,
      stuck = null,
      snapped = null,
      atScrollStart = null,
      atScrollEnd = null,
      scrolled = null,
      windowInactive = null,
      keyboardVisible = null,
      editMode = null;

  /// The value given for [state], or null when it gives none or [state] is a value layer.
  T? valueOf(FiberState state) => switch (state) {
    FiberState.disabled => disabled,
    FiberState.readOnly => readOnly,
    FiberState.loading => loading,
    FiberState.skeleton => skeleton,
    FiberState.dropRejected => dropRejected,
    FiberState.dragOver => dragOver,
    FiberState.dragged => dragged,
    FiberState.longPressed => longPressed,
    FiberState.pressed => pressed,
    FiberState.focusVisible => focusVisible,
    FiberState.focused => focused,
    FiberState.focusWithin => focusWithin,
    FiberState.highlighted => highlighted,
    FiberState.hovered => hovered,
    FiberState.scrolledUnder => scrolledUnder,
    FiberState.stuck => stuck,
    FiberState.snapped => snapped,
    FiberState.atScrollStart => atScrollStart,
    FiberState.atScrollEnd => atScrollEnd,
    FiberState.scrolled => scrolled,
    FiberState.windowInactive => windowInactive,
    FiberState.keyboardVisible => keyboardVisible,
    FiberState.editMode => editMode,
    FiberState.error ||
    FiberState.warning ||
    FiberState.success ||
    FiberState.indeterminate ||
    FiberState.checked ||
    FiberState.selected ||
    FiberState.rangeStart ||
    FiberState.rangeEnd ||
    FiberState.inRange ||
    FiberState.current ||
    FiberState.open ||
    FiberState.empty ||
    FiberState.visited => null,
  };

  /// The value for a widget in [states]: the first state it is in that has a value, in the order of
  /// `FiberState.interactionOrder`, or [normal].
  T resolve(FiberActiveStates states) {
    for (final state in FiberState.interactionOrder) {
      final value = valueOf(state);
      if (value != null && states.isActive(state)) {
        return value;
      }
    }
    return normal;
  }

  /// These values with those given changed; a function given for a state sets it, to null too.
  FiberStateValues<T> copyWith({
    T? normal,
    T? Function()? disabled,
    T? Function()? readOnly,
    T? Function()? loading,
    T? Function()? skeleton,
    T? Function()? dropRejected,
    T? Function()? dragOver,
    T? Function()? dragged,
    T? Function()? longPressed,
    T? Function()? pressed,
    T? Function()? focusVisible,
    T? Function()? focused,
    T? Function()? focusWithin,
    T? Function()? highlighted,
    T? Function()? hovered,
    T? Function()? scrolledUnder,
    T? Function()? stuck,
    T? Function()? snapped,
    T? Function()? atScrollStart,
    T? Function()? atScrollEnd,
    T? Function()? scrolled,
    T? Function()? windowInactive,
    T? Function()? keyboardVisible,
    T? Function()? editMode,
  }) => FiberStateValues<T>(
    normal: normal ?? this.normal,
    disabled: disabled == null ? this.disabled : disabled(),
    readOnly: readOnly == null ? this.readOnly : readOnly(),
    loading: loading == null ? this.loading : loading(),
    skeleton: skeleton == null ? this.skeleton : skeleton(),
    dropRejected: dropRejected == null ? this.dropRejected : dropRejected(),
    dragOver: dragOver == null ? this.dragOver : dragOver(),
    dragged: dragged == null ? this.dragged : dragged(),
    longPressed: longPressed == null ? this.longPressed : longPressed(),
    pressed: pressed == null ? this.pressed : pressed(),
    focusVisible: focusVisible == null ? this.focusVisible : focusVisible(),
    focused: focused == null ? this.focused : focused(),
    focusWithin: focusWithin == null ? this.focusWithin : focusWithin(),
    highlighted: highlighted == null ? this.highlighted : highlighted(),
    hovered: hovered == null ? this.hovered : hovered(),
    scrolledUnder: scrolledUnder == null ? this.scrolledUnder : scrolledUnder(),
    stuck: stuck == null ? this.stuck : stuck(),
    snapped: snapped == null ? this.snapped : snapped(),
    atScrollStart: atScrollStart == null ? this.atScrollStart : atScrollStart(),
    atScrollEnd: atScrollEnd == null ? this.atScrollEnd : atScrollEnd(),
    scrolled: scrolled == null ? this.scrolled : scrolled(),
    windowInactive: windowInactive == null ? this.windowInactive : windowInactive(),
    keyboardVisible: keyboardVisible == null ? this.keyboardVisible : keyboardVisible(),
    editMode: editMode == null ? this.editMode : editMode(),
  );

  /// These values, each turned by [convert], such as colors turned into fills.
  FiberStateValues<R> map<R extends Object>(R Function(T value) convert) => FiberStateValues<R>(
    normal: convert(normal),
    disabled: _mapped(disabled, convert),
    readOnly: _mapped(readOnly, convert),
    loading: _mapped(loading, convert),
    skeleton: _mapped(skeleton, convert),
    dropRejected: _mapped(dropRejected, convert),
    dragOver: _mapped(dragOver, convert),
    dragged: _mapped(dragged, convert),
    longPressed: _mapped(longPressed, convert),
    pressed: _mapped(pressed, convert),
    focusVisible: _mapped(focusVisible, convert),
    focused: _mapped(focused, convert),
    focusWithin: _mapped(focusWithin, convert),
    highlighted: _mapped(highlighted, convert),
    hovered: _mapped(hovered, convert),
    scrolledUnder: _mapped(scrolledUnder, convert),
    stuck: _mapped(stuck, convert),
    snapped: _mapped(snapped, convert),
    atScrollStart: _mapped(atScrollStart, convert),
    atScrollEnd: _mapped(atScrollEnd, convert),
    scrolled: _mapped(scrolled, convert),
    windowInactive: _mapped(windowInactive, convert),
    keyboardVisible: _mapped(keyboardVisible, convert),
    editMode: _mapped(editMode, convert),
  );

  @override
  void props(ParityProps props) => props
    ..value('normal', normal)
    ..value('disabled', disabled)
    ..value('readOnly', readOnly)
    ..value('loading', loading)
    ..value('skeleton', skeleton)
    ..value('dropRejected', dropRejected)
    ..value('dragOver', dragOver)
    ..value('dragged', dragged)
    ..value('longPressed', longPressed)
    ..value('pressed', pressed)
    ..value('focusVisible', focusVisible)
    ..value('focused', focused)
    ..value('focusWithin', focusWithin)
    ..value('highlighted', highlighted)
    ..value('hovered', hovered)
    ..value('scrolledUnder', scrolledUnder)
    ..value('stuck', stuck)
    ..value('snapped', snapped)
    ..value('atScrollStart', atScrollStart)
    ..value('atScrollEnd', atScrollEnd)
    ..value('scrolled', scrolled)
    ..value('windowInactive', windowInactive)
    ..value('keyboardVisible', keyboardVisible)
    ..value('editMode', editMode);

  static R? _mapped<T extends Object, R extends Object>(T? value, R Function(T value) convert) =>
      value == null ? null : convert(value);
}
