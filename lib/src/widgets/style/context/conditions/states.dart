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

import 'package:fiber_app/src/widgets/style/context/conditions/context_variant.dart';
import 'package:fiber_app/src/widgets/style/context/resolve_context.dart';
import 'package:fiber_app/src/widgets/style/state/active_states.dart';
import 'package:fiber_app/src/widgets/style/state/custom_layer.dart';
import 'package:fiber_app/src/widgets/style/state/state_values.dart';
import 'package:fiber_app/src/widgets/style/state/style_state.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// A value for each state a widget can be in, such as the background of a button at rest, pressed, disabled or
/// selected.
///
/// Only [normal] is required; the other states fall back in a fixed order, so that a style names only the states it
/// changes:
///
/// 1. The context: the first of [variants] whose condition the widget meets takes the place of these values, such as
///    the first row of a list or a wide window.
/// 2. The value layer: the first layer of `StyleState.layerOrder` the widget is in and the style gives, then the
///    layers of the app in the order of [custom]; the base values otherwise.
/// 3. Within it, the first state the widget is in that has a value, in the order of `StyleState.interactionOrder`; its
///    `normal` otherwise.
///
/// A layer never falls back on the base values: a selected chip that is hovered takes `selected.hovered`, else
/// `selected.normal`, never [hovered].
///
/// ```dart
/// final fill = States<Color>(
///   normal: Theme.colors.surface.primary,
///   pressed: Theme.colors.surface.secondary,
///   selected: StateValues<Color>(normal: Theme.colors.action.primary),
/// );
/// fill.resolve(const ResolveContext(states: ActiveStates(isSelected: true, isPressed: true)));
/// // Theme.colors.action.primary
/// ```
final class States<T extends Object> with Parity {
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

  /// The values while the value of the widget is wrong.
  final StateValues<T>? error;

  /// The values while the value of the widget needs care.
  final StateValues<T>? warning;

  /// The values while the value of the widget passed its check.
  final StateValues<T>? success;

  /// The values while the value of the widget is neither on nor off.
  final StateValues<T>? indeterminate;

  /// The values while the widget is checked.
  final StateValues<T>? checked;

  /// The values while the widget is picked.
  final StateValues<T>? selected;

  /// The values while the widget starts a range.
  final StateValues<T>? rangeStart;

  /// The values while the widget ends a range.
  final StateValues<T>? rangeEnd;

  /// The values while the widget lies inside a range.
  final StateValues<T>? inRange;

  /// The values while the widget is the current one of a set.
  final StateValues<T>? current;

  /// The values while the widget is open.
  final StateValues<T>? open;

  /// The values while the widget holds no value yet.
  final StateValues<T>? empty;

  /// The values while the widget leads where the user has already been.
  final StateValues<T>? visited;

  /// The layers of the app, such as unread or pinned, read after the layers of Fiber, in this order.
  final List<CustomLayer<T>>? custom;

  /// Values that take the place of these ones in a context, such as the first row of a list or a wide window; the first
  /// whose condition the widget meets wins.
  final List<ContextVariant<States<T>>>? variants;

  /// A value for each state, falling back as the class explains.
  const States({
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
    this.error,
    this.warning,
    this.success,
    this.indeterminate,
    this.checked,
    this.selected,
    this.rangeStart,
    this.rangeEnd,
    this.inRange,
    this.current,
    this.open,
    this.empty,
    this.visited,
    this.custom,
    this.variants,
  });

  /// [value] in every state.
  const States.all(T value)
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
      editMode = null,
      error = null,
      warning = null,
      success = null,
      indeterminate = null,
      checked = null,
      selected = null,
      rangeStart = null,
      rangeEnd = null,
      inRange = null,
      current = null,
      open = null,
      empty = null,
      visited = null,
      custom = null,
      variants = null;

  /// The values of the widget when no value layer applies.
  StateValues<T> get base => StateValues<T>(
    normal: normal,
    disabled: disabled,
    readOnly: readOnly,
    loading: loading,
    skeleton: skeleton,
    dropRejected: dropRejected,
    dragOver: dragOver,
    dragged: dragged,
    longPressed: longPressed,
    pressed: pressed,
    focusVisible: focusVisible,
    focused: focused,
    focusWithin: focusWithin,
    highlighted: highlighted,
    hovered: hovered,
    scrolledUnder: scrolledUnder,
    stuck: stuck,
    snapped: snapped,
    atScrollStart: atScrollStart,
    atScrollEnd: atScrollEnd,
    scrolled: scrolled,
    windowInactive: windowInactive,
    keyboardVisible: keyboardVisible,
    editMode: editMode,
  );

  /// The value layer given for [state], or null when it is left null or [state] is not a value layer.
  StateValues<T>? layerOf(StyleState state) => switch (state) {
    StyleState.error => error,
    StyleState.warning => warning,
    StyleState.success => success,
    StyleState.indeterminate => indeterminate,
    StyleState.checked => checked,
    StyleState.selected => selected,
    StyleState.rangeStart => rangeStart,
    StyleState.rangeEnd => rangeEnd,
    StyleState.inRange => inRange,
    StyleState.current => current,
    StyleState.open => open,
    StyleState.empty => empty,
    StyleState.visited => visited,
    StyleState.disabled ||
    StyleState.readOnly ||
    StyleState.loading ||
    StyleState.skeleton ||
    StyleState.dropRejected ||
    StyleState.dragOver ||
    StyleState.dragged ||
    StyleState.longPressed ||
    StyleState.pressed ||
    StyleState.focusVisible ||
    StyleState.focused ||
    StyleState.focusWithin ||
    StyleState.highlighted ||
    StyleState.hovered ||
    StyleState.scrolledUnder ||
    StyleState.stuck ||
    StyleState.snapped ||
    StyleState.atScrollStart ||
    StyleState.atScrollEnd ||
    StyleState.scrolled ||
    StyleState.windowInactive ||
    StyleState.keyboardVisible ||
    StyleState.editMode => null,
  };

  /// The value for a widget in [context], as the class explains.
  T resolve(ResolveContext context) {
    final variants = this.variants;
    if (variants != null) {
      for (final variant in variants) {
        if (variant.when.matches(context)) {
          return variant.value.resolve(context);
        }
      }
    }
    return resolveStates(context.states);
  }

  /// The value for a widget in [states], with no context: [variants] are left aside.
  T resolveStates(ActiveStates states) {
    for (final state in StyleState.layerOrder) {
      final layer = layerOf(state);
      if (layer != null && states.isActive(state)) {
        return layer.resolve(states);
      }
    }
    final custom = this.custom;
    if (custom != null) {
      for (final layer in custom) {
        if (states.isCustomActive(layer.state)) {
          return layer.values.resolve(states);
        }
      }
    }
    return base.resolve(states);
  }

  /// These values with those given changed; a function given for a state sets it, to null too.
  States<T> copyWith({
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
    StateValues<T>? Function()? error,
    StateValues<T>? Function()? warning,
    StateValues<T>? Function()? success,
    StateValues<T>? Function()? indeterminate,
    StateValues<T>? Function()? checked,
    StateValues<T>? Function()? selected,
    StateValues<T>? Function()? rangeStart,
    StateValues<T>? Function()? rangeEnd,
    StateValues<T>? Function()? inRange,
    StateValues<T>? Function()? current,
    StateValues<T>? Function()? open,
    StateValues<T>? Function()? empty,
    StateValues<T>? Function()? visited,
    List<CustomLayer<T>>? Function()? custom,
    List<ContextVariant<States<T>>>? Function()? variants,
  }) => States<T>(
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
    error: error == null ? this.error : error(),
    warning: warning == null ? this.warning : warning(),
    success: success == null ? this.success : success(),
    indeterminate: indeterminate == null ? this.indeterminate : indeterminate(),
    checked: checked == null ? this.checked : checked(),
    selected: selected == null ? this.selected : selected(),
    rangeStart: rangeStart == null ? this.rangeStart : rangeStart(),
    rangeEnd: rangeEnd == null ? this.rangeEnd : rangeEnd(),
    inRange: inRange == null ? this.inRange : inRange(),
    current: current == null ? this.current : current(),
    open: open == null ? this.open : open(),
    empty: empty == null ? this.empty : empty(),
    visited: visited == null ? this.visited : visited(),
    custom: custom == null ? this.custom : custom(),
    variants: variants == null ? this.variants : variants(),
  );

  /// These values, each turned by [convert], such as colors turned into fills.
  States<R> map<R extends Object>(R Function(T value) convert) {
    final mapped = base.map(convert);
    return States<R>(
      normal: mapped.normal,
      disabled: mapped.disabled,
      readOnly: mapped.readOnly,
      loading: mapped.loading,
      skeleton: mapped.skeleton,
      dropRejected: mapped.dropRejected,
      dragOver: mapped.dragOver,
      dragged: mapped.dragged,
      longPressed: mapped.longPressed,
      pressed: mapped.pressed,
      focusVisible: mapped.focusVisible,
      focused: mapped.focused,
      focusWithin: mapped.focusWithin,
      highlighted: mapped.highlighted,
      hovered: mapped.hovered,
      scrolledUnder: mapped.scrolledUnder,
      stuck: mapped.stuck,
      snapped: mapped.snapped,
      atScrollStart: mapped.atScrollStart,
      atScrollEnd: mapped.atScrollEnd,
      scrolled: mapped.scrolled,
      windowInactive: mapped.windowInactive,
      keyboardVisible: mapped.keyboardVisible,
      editMode: mapped.editMode,
      error: error?.map(convert),
      warning: warning?.map(convert),
      success: success?.map(convert),
      indeterminate: indeterminate?.map(convert),
      checked: checked?.map(convert),
      selected: selected?.map(convert),
      rangeStart: rangeStart?.map(convert),
      rangeEnd: rangeEnd?.map(convert),
      inRange: inRange?.map(convert),
      current: current?.map(convert),
      open: open?.map(convert),
      empty: empty?.map(convert),
      visited: visited?.map(convert),
      custom: custom?.map((layer) => layer.map(convert)).toList(),
      variants: variants
          ?.map((variant) => ContextVariant<States<R>>(when: variant.when, value: variant.value.map(convert)))
          .toList(),
    );
  }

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
    ..value(name: 'editMode', value: editMode)
    ..value(name: 'error', value: error)
    ..value(name: 'warning', value: warning)
    ..value(name: 'success', value: success)
    ..value(name: 'indeterminate', value: indeterminate)
    ..value(name: 'checked', value: checked)
    ..value(name: 'selected', value: selected)
    ..value(name: 'rangeStart', value: rangeStart)
    ..value(name: 'rangeEnd', value: rangeEnd)
    ..value(name: 'inRange', value: inRange)
    ..value(name: 'current', value: current)
    ..value(name: 'open', value: open)
    ..value(name: 'empty', value: empty)
    ..value(name: 'visited', value: visited)
    ..value(name: 'custom', value: custom)
    ..value(name: 'variants', value: variants);
}
