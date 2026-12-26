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

import 'package:fiber_app/src/widgets/style/state/active_states.dart';
import 'package:fiber_app/src/widgets/style/state/style_state.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// A value for a widget at rest and for each state that follows the user, the device or the availability of the
/// widget.
///
/// Only [normal] is required. A widget takes the value of the first state it is in that has one, in the order of
/// `StyleState.interactionOrder`, and [normal] when none has one:
///
/// ```dart
/// const border = StateValues<Color>(normal: grey, hovered: blue, pressed: darkBlue);
/// border.resolve(const ActiveStates(isPressed: true, isHovered: true)); // darkBlue
/// border.resolve(const ActiveStates(isFocused: true)); // grey
/// ```
///
/// It is also the set of looks of a value layer of `States`, such as the looks of a selected chip.
final class StateValues<T extends Object> with Parity {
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
  const StateValues({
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
  const StateValues.all(T value)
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
  T? valueOf(StyleState state) => switch (state) {
    StyleState.disabled => disabled,
    StyleState.readOnly => readOnly,
    StyleState.loading => loading,
    StyleState.skeleton => skeleton,
    StyleState.dropRejected => dropRejected,
    StyleState.dragOver => dragOver,
    StyleState.dragged => dragged,
    StyleState.longPressed => longPressed,
    StyleState.pressed => pressed,
    StyleState.focusVisible => focusVisible,
    StyleState.focused => focused,
    StyleState.focusWithin => focusWithin,
    StyleState.highlighted => highlighted,
    StyleState.hovered => hovered,
    StyleState.scrolledUnder => scrolledUnder,
    StyleState.stuck => stuck,
    StyleState.snapped => snapped,
    StyleState.atScrollStart => atScrollStart,
    StyleState.atScrollEnd => atScrollEnd,
    StyleState.scrolled => scrolled,
    StyleState.windowInactive => windowInactive,
    StyleState.keyboardVisible => keyboardVisible,
    StyleState.editMode => editMode,
    StyleState.error ||
    StyleState.warning ||
    StyleState.success ||
    StyleState.indeterminate ||
    StyleState.checked ||
    StyleState.selected ||
    StyleState.rangeStart ||
    StyleState.rangeEnd ||
    StyleState.inRange ||
    StyleState.current ||
    StyleState.open ||
    StyleState.empty ||
    StyleState.visited => null,
  };

  /// The value for a widget in [states]: the first state it is in that has a value, in the order of
  /// `StyleState.interactionOrder`, or [normal].
  T resolve(ActiveStates states) {
    for (final state in StyleState.interactionOrder) {
      final value = valueOf(state);
      if (value != null && states.isActive(state)) return value;
    }
    return normal;
  }

  /// These values with those given changed; a function given for a state sets it, to null too.
  StateValues<T> copyWith({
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
  }) => StateValues<T>(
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
  StateValues<R> map<R extends Object>(R Function(T value) convert) => StateValues<R>(
    normal: convert(normal),
    disabled: _mapped(value: disabled, convert: convert),
    readOnly: _mapped(value: readOnly, convert: convert),
    loading: _mapped(value: loading, convert: convert),
    skeleton: _mapped(value: skeleton, convert: convert),
    dropRejected: _mapped(value: dropRejected, convert: convert),
    dragOver: _mapped(value: dragOver, convert: convert),
    dragged: _mapped(value: dragged, convert: convert),
    longPressed: _mapped(value: longPressed, convert: convert),
    pressed: _mapped(value: pressed, convert: convert),
    focusVisible: _mapped(value: focusVisible, convert: convert),
    focused: _mapped(value: focused, convert: convert),
    focusWithin: _mapped(value: focusWithin, convert: convert),
    highlighted: _mapped(value: highlighted, convert: convert),
    hovered: _mapped(value: hovered, convert: convert),
    scrolledUnder: _mapped(value: scrolledUnder, convert: convert),
    stuck: _mapped(value: stuck, convert: convert),
    snapped: _mapped(value: snapped, convert: convert),
    atScrollStart: _mapped(value: atScrollStart, convert: convert),
    atScrollEnd: _mapped(value: atScrollEnd, convert: convert),
    scrolled: _mapped(value: scrolled, convert: convert),
    windowInactive: _mapped(value: windowInactive, convert: convert),
    keyboardVisible: _mapped(value: keyboardVisible, convert: convert),
    editMode: _mapped(value: editMode, convert: convert),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'normal', value: normal)
    ..value(name: 'disabled', value: disabled)
    ..value(name: 'readOnly', value: readOnly)
    ..value(name: 'loading', value: loading)
    ..value(name: 'skeleton', value: skeleton)
    ..value(name: 'dropRejected', value: dropRejected)
    ..value(name: 'dragOver', value: dragOver)
    ..value(name: 'dragged', value: dragged)
    ..value(name: 'longPressed', value: longPressed)
    ..value(name: 'pressed', value: pressed)
    ..value(name: 'focusVisible', value: focusVisible)
    ..value(name: 'focused', value: focused)
    ..value(name: 'focusWithin', value: focusWithin)
    ..value(name: 'highlighted', value: highlighted)
    ..value(name: 'hovered', value: hovered)
    ..value(name: 'scrolledUnder', value: scrolledUnder)
    ..value(name: 'stuck', value: stuck)
    ..value(name: 'snapped', value: snapped)
    ..value(name: 'atScrollStart', value: atScrollStart)
    ..value(name: 'atScrollEnd', value: atScrollEnd)
    ..value(name: 'scrolled', value: scrolled)
    ..value(name: 'windowInactive', value: windowInactive)
    ..value(name: 'keyboardVisible', value: keyboardVisible)
    ..value(name: 'editMode', value: editMode);

  static R? _mapped<T extends Object, R extends Object>({required T? value, required R Function(T value) convert}) =>
      value == null ? null : convert(value);
}
