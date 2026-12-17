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

/// A state a widget can be in, which changes how it looks.
///
/// A facet that changes with the state, such as a background or a border, gives its values through `FiberStates`, and
/// the widget picks the one of the states it is in now:
///
/// ```dart
/// FiberStates<Color>(normal: blue, pressed: darkBlue, disabled: grey);
/// ```
///
/// The states of [interactionOrder] follow the user, the device or the availability of the widget; those of
/// [layerOrder] follow the value the widget shows, and each gives a whole set of looks of its own. Both orders are fixed:
/// changing them would change how every app looks with no change to its code.
enum FiberState {
  /// The widget does not answer, such as a button with no action.
  disabled,

  /// The widget shows its value, which can be selected and copied but not changed, such as a locked field; it can
  /// still be focused and hovered.
  readOnly,

  /// The widget runs an action and waits for its end.
  loading,

  /// The content of the widget is not loaded yet, and a placeholder stands in its place.
  skeleton,

  /// Something dragged over the widget would be refused if dropped there.
  dropRejected,

  /// Something dragged over the widget would be taken if dropped there.
  dragOver,

  /// The widget follows a drag.
  dragged,

  /// The widget is held down for longer than a long press.
  longPressed,

  /// The widget is held down by a finger, a mouse button or a key.
  pressed,

  /// The widget has the focus and shows it, because the keyboard or a remote moves the focus; such a widget is
  /// [focused] too. A focus ring reads this state.
  focusVisible,

  /// The widget has the focus, however it got it: a tap, a click or the keyboard. The border of a field reads this
  /// state.
  focused,

  /// A widget inside this one has the focus, such as the text inside the box of a field.
  focusWithin,

  /// The widget is the active choice of a list the arrow keys move through, such as an option of a menu, while the
  /// focus stays on the list.
  highlighted,

  /// The mouse rests over the widget.
  hovered,

  /// Content scrolls under the widget, such as a bar at the top of a list.
  scrolledUnder,

  /// The widget sticks to an edge of its scrolling area, such as a section header held at the top.
  stuck,

  /// The widget is the one its scrolling area settled on, such as the centered card of a carousel.
  snapped,

  /// The scrolling area of the widget is at its start, with nothing before.
  atScrollStart,

  /// The scrolling area of the widget is at its end, with nothing after.
  atScrollEnd,

  /// The scrolling area of the widget has moved away from its start.
  scrolled,

  /// The window of the app is not the one in front, on a computer or in a browser, such as a list whose selection
  /// turns grey.
  windowInactive,

  /// The keyboard of the screen is shown.
  keyboardVisible,

  /// The list of the widget is being edited, its rows showing their handles and checkboxes.
  editMode,

  /// The value of the widget is wrong, such as a field that failed its check.
  error,

  /// The value of the widget is accepted but needs care, such as a weak password.
  warning,

  /// The value of the widget passed its check, such as a field checked by the server.
  success,

  /// The value of the widget is neither on nor off, such as a checkbox for a group partly checked.
  indeterminate,

  /// The widget is checked, such as a checkbox, or an item of a menu with a check mark that may be [selected] too.
  checked,

  /// The widget is picked, such as a chip, a segment or a row.
  selected,

  /// The widget starts a range, such as the first night of a stay.
  rangeStart,

  /// The widget ends a range, such as the last night of a stay.
  rangeEnd,

  /// The widget lies inside a range, between its start and its end.
  inRange,

  /// The widget is the current one of a set, such as today in a calendar, the page shown in a navigation or the step
  /// reached in a stepper.
  current,

  /// The widget is open, such as an expanded section or a menu shown.
  open,

  /// The widget holds no value yet, such as a field with nothing typed.
  empty,

  /// The widget leads where the user has already been, such as a link followed.
  visited;

  /// The states that follow the user, the device or the availability of the widget, from the one that wins to the one
  /// that yields: a pressed and hovered widget looks pressed.
  static const List<FiberState> interactionOrder = <FiberState>[
    disabled,
    readOnly,
    loading,
    skeleton,
    dropRejected,
    dragOver,
    dragged,
    longPressed,
    pressed,
    focusVisible,
    focused,
    focusWithin,
    highlighted,
    hovered,
    scrolledUnder,
    stuck,
    snapped,
    atScrollStart,
    atScrollEnd,
    scrolled,
    windowInactive,
    keyboardVisible,
    editMode,
  ];

  /// The states that give a whole set of looks of their own, from the one that wins to the one that yields: a selected
  /// widget in error looks in error. The layers of the app, `FiberCustomState`, come after them all.
  static const List<FiberState> layerOrder = <FiberState>[
    error,
    warning,
    success,
    indeterminate,
    checked,
    selected,
    rangeStart,
    rangeEnd,
    inRange,
    current,
    open,
    empty,
    visited,
  ];

  /// Whether this state gives a whole set of looks of its own, as the states of [layerOrder] do.
  bool get isLayer => layerOrder.contains(this);
}
