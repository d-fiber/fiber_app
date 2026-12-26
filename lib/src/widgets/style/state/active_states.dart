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

import 'package:fiber_app/src/widgets/style/state/custom_state.dart';
import 'package:fiber_app/src/widgets/style/state/style_state.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The states a widget is in right now, one flag each, from which every facet picks its value.
///
/// A widget builds it from what it knows, its own flags and what the user does, and resolves its facets with it:
///
/// ```dart
/// final states = ActiveStates(isPressed: isPressed, isSelected: isSelected);
/// final states = ActiveStates.of(states: <StyleState>[StyleState.hovered, StyleState.selected]);
/// ```
///
/// A widget in [isFocusVisible] is [isFocused] too. A widget whose focus moves with the arrows of a remote shows its
/// focus whenever it has it, and sets both.
final class ActiveStates with Parity {
  /// No state at all: the widget at rest.
  static const ActiveStates none = ActiveStates();

  /// Whether the widget answers: false puts it in [StyleState.disabled].
  final bool isEnabled;

  /// Whether the value of the widget can be read but not changed.
  final bool isReadOnly;

  /// Whether the widget runs an action and waits for its end.
  final bool isLoading;

  /// Whether the content of the widget is not loaded yet.
  final bool isSkeleton;

  /// Whether something dragged over the widget would be refused.
  final bool isDropRejected;

  /// Whether something dragged over the widget would be taken.
  final bool isDraggedOver;

  /// Whether the widget follows a drag.
  final bool isDragged;

  /// Whether the widget is held down for longer than a long press.
  final bool isLongPressed;

  /// Whether the widget is held down.
  final bool isPressed;

  /// Whether the widget has the focus and shows it.
  final bool isFocusVisible;

  /// Whether the widget has the focus.
  final bool isFocused;

  /// Whether a widget inside this one has the focus.
  final bool isFocusWithin;

  /// Whether the widget is the active choice of its list.
  final bool isHighlighted;

  /// Whether the mouse rests over the widget.
  final bool isHovered;

  /// Whether content scrolls under the widget.
  final bool isScrolledUnder;

  /// Whether the widget sticks to an edge of its scrolling area.
  final bool isStuck;

  /// Whether the widget is the one its scrolling area settled on.
  final bool isSnapped;

  /// Whether the scrolling area of the widget is at its start.
  final bool isAtScrollStart;

  /// Whether the scrolling area of the widget is at its end.
  final bool isAtScrollEnd;

  /// Whether the scrolling area of the widget has moved away from its start.
  final bool isScrolled;

  /// Whether the window of the app is not the one in front.
  final bool isWindowInactive;

  /// Whether the keyboard of the screen is shown.
  final bool isKeyboardVisible;

  /// Whether the list of the widget is being edited.
  final bool isInEditMode;

  /// Whether the value of the widget is wrong.
  final bool isError;

  /// Whether the value of the widget needs care.
  final bool isWarning;

  /// Whether the value of the widget passed its check.
  final bool isSuccess;

  /// Whether the value of the widget is neither on nor off.
  final bool isIndeterminate;

  /// Whether the widget is checked.
  final bool isChecked;

  /// Whether the widget is picked.
  final bool isSelected;

  /// Whether the widget starts a range.
  final bool isRangeStart;

  /// Whether the widget ends a range.
  final bool isRangeEnd;

  /// Whether the widget lies inside a range.
  final bool isInRange;

  /// Whether the widget is the current one of a set.
  final bool isCurrent;

  /// Whether the widget is open.
  final bool isOpen;

  /// Whether the widget holds no value yet.
  final bool isEmpty;

  /// Whether the widget leads where the user has already been.
  final bool isVisited;

  /// Whether the widget must be given a value, such as a field of a form that cannot stay empty.
  ///
  /// It changes no look by itself: it is told to a screen reader and may show a mark, such as an asterisk.
  final bool isRequired;

  /// The states of the app the widget is in, such as unread or pinned, which the layers of `States.custom` read.
  final List<CustomState> customStates;

  /// The states a widget is in, none of them unless given.
  const ActiveStates({
    this.isEnabled = true,
    this.isReadOnly = false,
    this.isLoading = false,
    this.isSkeleton = false,
    this.isDropRejected = false,
    this.isDraggedOver = false,
    this.isDragged = false,
    this.isLongPressed = false,
    this.isPressed = false,
    this.isFocusVisible = false,
    this.isFocused = false,
    this.isFocusWithin = false,
    this.isHighlighted = false,
    this.isHovered = false,
    this.isScrolledUnder = false,
    this.isStuck = false,
    this.isSnapped = false,
    this.isAtScrollStart = false,
    this.isAtScrollEnd = false,
    this.isScrolled = false,
    this.isWindowInactive = false,
    this.isKeyboardVisible = false,
    this.isInEditMode = false,
    this.isError = false,
    this.isWarning = false,
    this.isSuccess = false,
    this.isIndeterminate = false,
    this.isChecked = false,
    this.isSelected = false,
    this.isRangeStart = false,
    this.isRangeEnd = false,
    this.isInRange = false,
    this.isCurrent = false,
    this.isOpen = false,
    this.isEmpty = false,
    this.isVisited = false,
    this.isRequired = false,
    this.customStates = const <CustomState>[],
  });

  /// The widget in each state of [states] and none other, such as a preview that shows a widget pressed.
  factory ActiveStates.of({
    required List<StyleState> states,
    bool isRequired = false,
    List<CustomState> customStates = const <CustomState>[],
  }) => ActiveStates(
    isEnabled: !states.contains(StyleState.disabled),
    isReadOnly: states.contains(StyleState.readOnly),
    isLoading: states.contains(StyleState.loading),
    isSkeleton: states.contains(StyleState.skeleton),
    isDropRejected: states.contains(StyleState.dropRejected),
    isDraggedOver: states.contains(StyleState.dragOver),
    isDragged: states.contains(StyleState.dragged),
    isLongPressed: states.contains(StyleState.longPressed),
    isPressed: states.contains(StyleState.pressed),
    isFocusVisible: states.contains(StyleState.focusVisible),
    isFocused: states.contains(StyleState.focused),
    isFocusWithin: states.contains(StyleState.focusWithin),
    isHighlighted: states.contains(StyleState.highlighted),
    isHovered: states.contains(StyleState.hovered),
    isScrolledUnder: states.contains(StyleState.scrolledUnder),
    isStuck: states.contains(StyleState.stuck),
    isSnapped: states.contains(StyleState.snapped),
    isAtScrollStart: states.contains(StyleState.atScrollStart),
    isAtScrollEnd: states.contains(StyleState.atScrollEnd),
    isScrolled: states.contains(StyleState.scrolled),
    isWindowInactive: states.contains(StyleState.windowInactive),
    isKeyboardVisible: states.contains(StyleState.keyboardVisible),
    isInEditMode: states.contains(StyleState.editMode),
    isError: states.contains(StyleState.error),
    isWarning: states.contains(StyleState.warning),
    isSuccess: states.contains(StyleState.success),
    isIndeterminate: states.contains(StyleState.indeterminate),
    isChecked: states.contains(StyleState.checked),
    isSelected: states.contains(StyleState.selected),
    isRangeStart: states.contains(StyleState.rangeStart),
    isRangeEnd: states.contains(StyleState.rangeEnd),
    isInRange: states.contains(StyleState.inRange),
    isCurrent: states.contains(StyleState.current),
    isOpen: states.contains(StyleState.open),
    isEmpty: states.contains(StyleState.empty),
    isVisited: states.contains(StyleState.visited),
    isRequired: isRequired,
    customStates: customStates,
  );

  /// The states the widget is in, in the order of `StyleState.values`; [StyleState.focused] is listed when
  /// [isFocusVisible] alone is set.
  List<StyleState> get states => <StyleState>[
    for (final state in StyleState.values)
      if (isActive(state)) state,
  ];

  /// Whether the widget is in [state]. A widget that shows its focus has it: [StyleState.focused] is active when
  /// [isFocusVisible] is set.
  bool isActive(StyleState state) => switch (state) {
    StyleState.disabled => !isEnabled,
    StyleState.readOnly => isReadOnly,
    StyleState.loading => isLoading,
    StyleState.skeleton => isSkeleton,
    StyleState.dropRejected => isDropRejected,
    StyleState.dragOver => isDraggedOver,
    StyleState.dragged => isDragged,
    StyleState.longPressed => isLongPressed,
    StyleState.pressed => isPressed,
    StyleState.focusVisible => isFocusVisible,
    StyleState.focused => isFocused || isFocusVisible,
    StyleState.focusWithin => isFocusWithin,
    StyleState.highlighted => isHighlighted,
    StyleState.hovered => isHovered,
    StyleState.scrolledUnder => isScrolledUnder,
    StyleState.stuck => isStuck,
    StyleState.snapped => isSnapped,
    StyleState.atScrollStart => isAtScrollStart,
    StyleState.atScrollEnd => isAtScrollEnd,
    StyleState.scrolled => isScrolled,
    StyleState.windowInactive => isWindowInactive,
    StyleState.keyboardVisible => isKeyboardVisible,
    StyleState.editMode => isInEditMode,
    StyleState.error => isError,
    StyleState.warning => isWarning,
    StyleState.success => isSuccess,
    StyleState.indeterminate => isIndeterminate,
    StyleState.checked => isChecked,
    StyleState.selected => isSelected,
    StyleState.rangeStart => isRangeStart,
    StyleState.rangeEnd => isRangeEnd,
    StyleState.inRange => isInRange,
    StyleState.current => isCurrent,
    StyleState.open => isOpen,
    StyleState.empty => isEmpty,
    StyleState.visited => isVisited,
  };

  /// Whether the widget is in the state of the app [state].
  bool isCustomActive(CustomState state) => customStates.contains(state);

  /// These states, with the flags given changed.
  ActiveStates copyWith({
    bool? isEnabled,
    bool? isReadOnly,
    bool? isLoading,
    bool? isSkeleton,
    bool? isDropRejected,
    bool? isDraggedOver,
    bool? isDragged,
    bool? isLongPressed,
    bool? isPressed,
    bool? isFocusVisible,
    bool? isFocused,
    bool? isFocusWithin,
    bool? isHighlighted,
    bool? isHovered,
    bool? isScrolledUnder,
    bool? isStuck,
    bool? isSnapped,
    bool? isAtScrollStart,
    bool? isAtScrollEnd,
    bool? isScrolled,
    bool? isWindowInactive,
    bool? isKeyboardVisible,
    bool? isInEditMode,
    bool? isError,
    bool? isWarning,
    bool? isSuccess,
    bool? isIndeterminate,
    bool? isChecked,
    bool? isSelected,
    bool? isRangeStart,
    bool? isRangeEnd,
    bool? isInRange,
    bool? isCurrent,
    bool? isOpen,
    bool? isEmpty,
    bool? isVisited,
    bool? isRequired,
    List<CustomState>? customStates,
  }) => ActiveStates(
    isEnabled: isEnabled ?? this.isEnabled,
    isReadOnly: isReadOnly ?? this.isReadOnly,
    isLoading: isLoading ?? this.isLoading,
    isSkeleton: isSkeleton ?? this.isSkeleton,
    isDropRejected: isDropRejected ?? this.isDropRejected,
    isDraggedOver: isDraggedOver ?? this.isDraggedOver,
    isDragged: isDragged ?? this.isDragged,
    isLongPressed: isLongPressed ?? this.isLongPressed,
    isPressed: isPressed ?? this.isPressed,
    isFocusVisible: isFocusVisible ?? this.isFocusVisible,
    isFocused: isFocused ?? this.isFocused,
    isFocusWithin: isFocusWithin ?? this.isFocusWithin,
    isHighlighted: isHighlighted ?? this.isHighlighted,
    isHovered: isHovered ?? this.isHovered,
    isScrolledUnder: isScrolledUnder ?? this.isScrolledUnder,
    isStuck: isStuck ?? this.isStuck,
    isSnapped: isSnapped ?? this.isSnapped,
    isAtScrollStart: isAtScrollStart ?? this.isAtScrollStart,
    isAtScrollEnd: isAtScrollEnd ?? this.isAtScrollEnd,
    isScrolled: isScrolled ?? this.isScrolled,
    isWindowInactive: isWindowInactive ?? this.isWindowInactive,
    isKeyboardVisible: isKeyboardVisible ?? this.isKeyboardVisible,
    isInEditMode: isInEditMode ?? this.isInEditMode,
    isError: isError ?? this.isError,
    isWarning: isWarning ?? this.isWarning,
    isSuccess: isSuccess ?? this.isSuccess,
    isIndeterminate: isIndeterminate ?? this.isIndeterminate,
    isChecked: isChecked ?? this.isChecked,
    isSelected: isSelected ?? this.isSelected,
    isRangeStart: isRangeStart ?? this.isRangeStart,
    isRangeEnd: isRangeEnd ?? this.isRangeEnd,
    isInRange: isInRange ?? this.isInRange,
    isCurrent: isCurrent ?? this.isCurrent,
    isOpen: isOpen ?? this.isOpen,
    isEmpty: isEmpty ?? this.isEmpty,
    isVisited: isVisited ?? this.isVisited,
    isRequired: isRequired ?? this.isRequired,
    customStates: customStates ?? this.customStates,
  );

  /// The states of both: a flag set in either is set, [isEnabled] holds only when both are enabled, and the states of the
  /// app of [other] follow those here, each once.
  ///
  /// A part of a widget, such as the thumb of a switch, is resolved with the states of the widget joined with its own,
  /// so that the thumb follows the hover of the whole switch:
  ///
  /// ```dart
  /// final thumbStates = switchStates.union(const ActiveStates(isDragged: true));
  /// ```
  ActiveStates union(ActiveStates other) => ActiveStates(
    isEnabled: isEnabled && other.isEnabled,
    isReadOnly: isReadOnly || other.isReadOnly,
    isLoading: isLoading || other.isLoading,
    isSkeleton: isSkeleton || other.isSkeleton,
    isDropRejected: isDropRejected || other.isDropRejected,
    isDraggedOver: isDraggedOver || other.isDraggedOver,
    isDragged: isDragged || other.isDragged,
    isLongPressed: isLongPressed || other.isLongPressed,
    isPressed: isPressed || other.isPressed,
    isFocusVisible: isFocusVisible || other.isFocusVisible,
    isFocused: isFocused || other.isFocused,
    isFocusWithin: isFocusWithin || other.isFocusWithin,
    isHighlighted: isHighlighted || other.isHighlighted,
    isHovered: isHovered || other.isHovered,
    isScrolledUnder: isScrolledUnder || other.isScrolledUnder,
    isStuck: isStuck || other.isStuck,
    isSnapped: isSnapped || other.isSnapped,
    isAtScrollStart: isAtScrollStart || other.isAtScrollStart,
    isAtScrollEnd: isAtScrollEnd || other.isAtScrollEnd,
    isScrolled: isScrolled || other.isScrolled,
    isWindowInactive: isWindowInactive || other.isWindowInactive,
    isKeyboardVisible: isKeyboardVisible || other.isKeyboardVisible,
    isInEditMode: isInEditMode || other.isInEditMode,
    isError: isError || other.isError,
    isWarning: isWarning || other.isWarning,
    isSuccess: isSuccess || other.isSuccess,
    isIndeterminate: isIndeterminate || other.isIndeterminate,
    isChecked: isChecked || other.isChecked,
    isSelected: isSelected || other.isSelected,
    isRangeStart: isRangeStart || other.isRangeStart,
    isRangeEnd: isRangeEnd || other.isRangeEnd,
    isInRange: isInRange || other.isInRange,
    isCurrent: isCurrent || other.isCurrent,
    isOpen: isOpen || other.isOpen,
    isEmpty: isEmpty || other.isEmpty,
    isVisited: isVisited || other.isVisited,
    isRequired: isRequired || other.isRequired,
    customStates: <CustomState>[
      ...customStates,
      for (final state in other.customStates)
        if (!customStates.contains(state)) state,
    ],
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'isEnabled', value: isEnabled)
    ..value(name: 'isReadOnly', value: isReadOnly)
    ..value(name: 'isLoading', value: isLoading)
    ..value(name: 'isSkeleton', value: isSkeleton)
    ..value(name: 'isDropRejected', value: isDropRejected)
    ..value(name: 'isDraggedOver', value: isDraggedOver)
    ..value(name: 'isDragged', value: isDragged)
    ..value(name: 'isLongPressed', value: isLongPressed)
    ..value(name: 'isPressed', value: isPressed)
    ..value(name: 'isFocusVisible', value: isFocusVisible)
    ..value(name: 'isFocused', value: isFocused)
    ..value(name: 'isFocusWithin', value: isFocusWithin)
    ..value(name: 'isHighlighted', value: isHighlighted)
    ..value(name: 'isHovered', value: isHovered)
    ..value(name: 'isScrolledUnder', value: isScrolledUnder)
    ..value(name: 'isStuck', value: isStuck)
    ..value(name: 'isSnapped', value: isSnapped)
    ..value(name: 'isAtScrollStart', value: isAtScrollStart)
    ..value(name: 'isAtScrollEnd', value: isAtScrollEnd)
    ..value(name: 'isScrolled', value: isScrolled)
    ..value(name: 'isWindowInactive', value: isWindowInactive)
    ..value(name: 'isKeyboardVisible', value: isKeyboardVisible)
    ..value(name: 'isInEditMode', value: isInEditMode)
    ..value(name: 'isError', value: isError)
    ..value(name: 'isWarning', value: isWarning)
    ..value(name: 'isSuccess', value: isSuccess)
    ..value(name: 'isIndeterminate', value: isIndeterminate)
    ..value(name: 'isChecked', value: isChecked)
    ..value(name: 'isSelected', value: isSelected)
    ..value(name: 'isRangeStart', value: isRangeStart)
    ..value(name: 'isRangeEnd', value: isRangeEnd)
    ..value(name: 'isInRange', value: isInRange)
    ..value(name: 'isCurrent', value: isCurrent)
    ..value(name: 'isOpen', value: isOpen)
    ..value(name: 'isEmpty', value: isEmpty)
    ..value(name: 'isVisited', value: isVisited)
    ..value(name: 'isRequired', value: isRequired)
    ..value(name: 'customStates', value: customStates);
}
