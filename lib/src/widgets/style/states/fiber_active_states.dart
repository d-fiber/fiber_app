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

import 'package:fiber_app/src/widgets/style/states/fiber_custom_state.dart';
import 'package:fiber_app/src/widgets/style/states/fiber_state.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The states a widget is in right now, one flag each, from which every facet picks its value.
///
/// A widget builds it from what it knows, its own flags and what the user does, and resolves its facets with it:
///
/// ```dart
/// final states = FiberActiveStates(isPressed: isPressed, isSelected: isSelected);
/// final states = FiberActiveStates.of(<FiberState>[FiberState.hovered, FiberState.selected]);
/// ```
///
/// A widget in [isFocusVisible] is [isFocused] too. A widget whose focus moves with the arrows of a remote shows its
/// focus whenever it has it, and sets both.
final class FiberActiveStates with Parity {
  /// No state at all: the widget at rest.
  static const FiberActiveStates none = FiberActiveStates();

  /// Whether the widget does not answer.
  final bool isDisabled;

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

  /// The states of the app the widget is in, such as unread or pinned, which the layers of `FiberStates.custom` read.
  final List<FiberCustomState> customStates;

  /// The states a widget is in, none of them unless given.
  const FiberActiveStates({
    this.isDisabled = false,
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
    this.customStates = const <FiberCustomState>[],
  });

  /// The widget in each state of [states] and none other, such as a preview that shows a widget pressed.
  factory FiberActiveStates.of(
    List<FiberState> states, {
    bool isRequired = false,
    List<FiberCustomState> customStates = const <FiberCustomState>[],
  }) => FiberActiveStates(
    isDisabled: states.contains(FiberState.disabled),
    isReadOnly: states.contains(FiberState.readOnly),
    isLoading: states.contains(FiberState.loading),
    isSkeleton: states.contains(FiberState.skeleton),
    isDropRejected: states.contains(FiberState.dropRejected),
    isDraggedOver: states.contains(FiberState.dragOver),
    isDragged: states.contains(FiberState.dragged),
    isLongPressed: states.contains(FiberState.longPressed),
    isPressed: states.contains(FiberState.pressed),
    isFocusVisible: states.contains(FiberState.focusVisible),
    isFocused: states.contains(FiberState.focused),
    isFocusWithin: states.contains(FiberState.focusWithin),
    isHighlighted: states.contains(FiberState.highlighted),
    isHovered: states.contains(FiberState.hovered),
    isScrolledUnder: states.contains(FiberState.scrolledUnder),
    isStuck: states.contains(FiberState.stuck),
    isSnapped: states.contains(FiberState.snapped),
    isAtScrollStart: states.contains(FiberState.atScrollStart),
    isAtScrollEnd: states.contains(FiberState.atScrollEnd),
    isScrolled: states.contains(FiberState.scrolled),
    isWindowInactive: states.contains(FiberState.windowInactive),
    isKeyboardVisible: states.contains(FiberState.keyboardVisible),
    isInEditMode: states.contains(FiberState.editMode),
    isError: states.contains(FiberState.error),
    isWarning: states.contains(FiberState.warning),
    isSuccess: states.contains(FiberState.success),
    isIndeterminate: states.contains(FiberState.indeterminate),
    isChecked: states.contains(FiberState.checked),
    isSelected: states.contains(FiberState.selected),
    isRangeStart: states.contains(FiberState.rangeStart),
    isRangeEnd: states.contains(FiberState.rangeEnd),
    isInRange: states.contains(FiberState.inRange),
    isCurrent: states.contains(FiberState.current),
    isOpen: states.contains(FiberState.open),
    isEmpty: states.contains(FiberState.empty),
    isVisited: states.contains(FiberState.visited),
    isRequired: isRequired,
    customStates: customStates,
  );

  /// The states the widget is in, in the order of `FiberState.values`; [FiberState.focused] is listed when
  /// [isFocusVisible] alone is set.
  List<FiberState> get states => <FiberState>[
    for (final state in FiberState.values)
      if (isActive(state)) state,
  ];

  /// Whether the widget is in [state]. A widget that shows its focus has it: [FiberState.focused] is active when
  /// [isFocusVisible] is set.
  bool isActive(FiberState state) => switch (state) {
    FiberState.disabled => isDisabled,
    FiberState.readOnly => isReadOnly,
    FiberState.loading => isLoading,
    FiberState.skeleton => isSkeleton,
    FiberState.dropRejected => isDropRejected,
    FiberState.dragOver => isDraggedOver,
    FiberState.dragged => isDragged,
    FiberState.longPressed => isLongPressed,
    FiberState.pressed => isPressed,
    FiberState.focusVisible => isFocusVisible,
    FiberState.focused => isFocused || isFocusVisible,
    FiberState.focusWithin => isFocusWithin,
    FiberState.highlighted => isHighlighted,
    FiberState.hovered => isHovered,
    FiberState.scrolledUnder => isScrolledUnder,
    FiberState.stuck => isStuck,
    FiberState.snapped => isSnapped,
    FiberState.atScrollStart => isAtScrollStart,
    FiberState.atScrollEnd => isAtScrollEnd,
    FiberState.scrolled => isScrolled,
    FiberState.windowInactive => isWindowInactive,
    FiberState.keyboardVisible => isKeyboardVisible,
    FiberState.editMode => isInEditMode,
    FiberState.error => isError,
    FiberState.warning => isWarning,
    FiberState.success => isSuccess,
    FiberState.indeterminate => isIndeterminate,
    FiberState.checked => isChecked,
    FiberState.selected => isSelected,
    FiberState.rangeStart => isRangeStart,
    FiberState.rangeEnd => isRangeEnd,
    FiberState.inRange => isInRange,
    FiberState.current => isCurrent,
    FiberState.open => isOpen,
    FiberState.empty => isEmpty,
    FiberState.visited => isVisited,
  };

  /// Whether the widget is in the state of the app [state].
  bool isCustomActive(FiberCustomState state) => customStates.contains(state);

  /// These states, with the flags given changed.
  FiberActiveStates copyWith({
    bool? isDisabled,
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
    List<FiberCustomState>? customStates,
  }) => FiberActiveStates(
    isDisabled: isDisabled ?? this.isDisabled,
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

  /// The states of both: a flag set in either is set, and the states of the app of [other] follow those here, each
  /// once.
  ///
  /// A part of a widget, such as the thumb of a switch, is resolved with the states of the widget joined with its own,
  /// so that the thumb follows the hover of the whole switch:
  ///
  /// ```dart
  /// final thumbStates = switchStates.union(const FiberActiveStates(isDragged: true));
  /// ```
  FiberActiveStates union(FiberActiveStates other) => FiberActiveStates(
    isDisabled: isDisabled || other.isDisabled,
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
    customStates: <FiberCustomState>[
      ...customStates,
      for (final state in other.customStates)
        if (!customStates.contains(state)) state,
    ],
  );

  @override
  void props(ParityProps props) => props
    ..value('isDisabled', isDisabled)
    ..value('isReadOnly', isReadOnly)
    ..value('isLoading', isLoading)
    ..value('isSkeleton', isSkeleton)
    ..value('isDropRejected', isDropRejected)
    ..value('isDraggedOver', isDraggedOver)
    ..value('isDragged', isDragged)
    ..value('isLongPressed', isLongPressed)
    ..value('isPressed', isPressed)
    ..value('isFocusVisible', isFocusVisible)
    ..value('isFocused', isFocused)
    ..value('isFocusWithin', isFocusWithin)
    ..value('isHighlighted', isHighlighted)
    ..value('isHovered', isHovered)
    ..value('isScrolledUnder', isScrolledUnder)
    ..value('isStuck', isStuck)
    ..value('isSnapped', isSnapped)
    ..value('isAtScrollStart', isAtScrollStart)
    ..value('isAtScrollEnd', isAtScrollEnd)
    ..value('isScrolled', isScrolled)
    ..value('isWindowInactive', isWindowInactive)
    ..value('isKeyboardVisible', isKeyboardVisible)
    ..value('isInEditMode', isInEditMode)
    ..value('isError', isError)
    ..value('isWarning', isWarning)
    ..value('isSuccess', isSuccess)
    ..value('isIndeterminate', isIndeterminate)
    ..value('isChecked', isChecked)
    ..value('isSelected', isSelected)
    ..value('isRangeStart', isRangeStart)
    ..value('isRangeEnd', isRangeEnd)
    ..value('isInRange', isInRange)
    ..value('isCurrent', isCurrent)
    ..value('isOpen', isOpen)
    ..value('isEmpty', isEmpty)
    ..value('isVisited', isVisited)
    ..value('isRequired', isRequired)
    ..value('customStates', customStates);
}
