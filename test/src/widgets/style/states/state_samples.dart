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

/// Values named after their state, given for the states of `FiberState.interactionOrder` from [index] on.
FiberStateValues<String> valuesFrom(int index) => FiberStateValues<String>(
  normal: 'normal',
  disabled: index <= 0 ? 'disabled' : null,
  readOnly: index <= 1 ? 'readOnly' : null,
  loading: index <= 2 ? 'loading' : null,
  skeleton: index <= 3 ? 'skeleton' : null,
  dropRejected: index <= 4 ? 'dropRejected' : null,
  dragOver: index <= 5 ? 'dragOver' : null,
  dragged: index <= 6 ? 'dragged' : null,
  longPressed: index <= 7 ? 'longPressed' : null,
  pressed: index <= 8 ? 'pressed' : null,
  focusVisible: index <= 9 ? 'focusVisible' : null,
  focused: index <= 10 ? 'focused' : null,
  focusWithin: index <= 11 ? 'focusWithin' : null,
  highlighted: index <= 12 ? 'highlighted' : null,
  hovered: index <= 13 ? 'hovered' : null,
  scrolledUnder: index <= 14 ? 'scrolledUnder' : null,
  stuck: index <= 15 ? 'stuck' : null,
  snapped: index <= 16 ? 'snapped' : null,
  atScrollStart: index <= 17 ? 'atScrollStart' : null,
  atScrollEnd: index <= 18 ? 'atScrollEnd' : null,
  scrolled: index <= 19 ? 'scrolled' : null,
  windowInactive: index <= 20 ? 'windowInactive' : null,
  keyboardVisible: index <= 21 ? 'keyboardVisible' : null,
  editMode: index <= 22 ? 'editMode' : null,
);

/// The interaction values of [valuesFrom] from 0, with the value layers of `FiberState.layerOrder` from [index] on, each
/// named after its layer in every state.
FiberStates<String> layersFrom(int index) => FiberStates<String>(
  normal: 'normal',
  disabled: 'disabled',
  hovered: 'hovered',
  error: index <= 0 ? const FiberStateValues<String>.all('error') : null,
  warning: index <= 1 ? const FiberStateValues<String>.all('warning') : null,
  success: index <= 2 ? const FiberStateValues<String>.all('success') : null,
  indeterminate: index <= 3 ? const FiberStateValues<String>.all('indeterminate') : null,
  checked: index <= 4 ? const FiberStateValues<String>.all('checked') : null,
  selected: index <= 5 ? const FiberStateValues<String>.all('selected') : null,
  rangeStart: index <= 6 ? const FiberStateValues<String>.all('rangeStart') : null,
  rangeEnd: index <= 7 ? const FiberStateValues<String>.all('rangeEnd') : null,
  inRange: index <= 8 ? const FiberStateValues<String>.all('inRange') : null,
  current: index <= 9 ? const FiberStateValues<String>.all('current') : null,
  open: index <= 10 ? const FiberStateValues<String>.all('open') : null,
  empty: index <= 11 ? const FiberStateValues<String>.all('empty') : null,
  visited: index <= 12 ? const FiberStateValues<String>.all('visited') : null,
);

/// [states] with every flag set through `copyWith`.
FiberActiveStates everyFlagSet(FiberActiveStates states) => states.copyWith(
  isDisabled: true,
  isReadOnly: true,
  isLoading: true,
  isSkeleton: true,
  isDropRejected: true,
  isDraggedOver: true,
  isDragged: true,
  isLongPressed: true,
  isPressed: true,
  isFocusVisible: true,
  isFocused: true,
  isFocusWithin: true,
  isHighlighted: true,
  isHovered: true,
  isScrolledUnder: true,
  isStuck: true,
  isSnapped: true,
  isAtScrollStart: true,
  isAtScrollEnd: true,
  isScrolled: true,
  isWindowInactive: true,
  isKeyboardVisible: true,
  isInEditMode: true,
  isError: true,
  isWarning: true,
  isSuccess: true,
  isIndeterminate: true,
  isChecked: true,
  isSelected: true,
  isRangeStart: true,
  isRangeEnd: true,
  isInRange: true,
  isCurrent: true,
  isOpen: true,
  isEmpty: true,
  isVisited: true,
  isRequired: true,
);

/// [values] with every state named after itself through `copyWith`.
FiberStateValues<String> valuesNamed(FiberStateValues<String> values) => values.copyWith(
  disabled: () => 'disabled',
  readOnly: () => 'readOnly',
  loading: () => 'loading',
  skeleton: () => 'skeleton',
  dropRejected: () => 'dropRejected',
  dragOver: () => 'dragOver',
  dragged: () => 'dragged',
  longPressed: () => 'longPressed',
  pressed: () => 'pressed',
  focusVisible: () => 'focusVisible',
  focused: () => 'focused',
  focusWithin: () => 'focusWithin',
  highlighted: () => 'highlighted',
  hovered: () => 'hovered',
  scrolledUnder: () => 'scrolledUnder',
  stuck: () => 'stuck',
  snapped: () => 'snapped',
  atScrollStart: () => 'atScrollStart',
  atScrollEnd: () => 'atScrollEnd',
  scrolled: () => 'scrolled',
  windowInactive: () => 'windowInactive',
  keyboardVisible: () => 'keyboardVisible',
  editMode: () => 'editMode',
);

/// [values] with every state cleared through `copyWith`.
FiberStateValues<String> valuesCleared(FiberStateValues<String> values) => values.copyWith(
  disabled: () => null,
  readOnly: () => null,
  loading: () => null,
  skeleton: () => null,
  dropRejected: () => null,
  dragOver: () => null,
  dragged: () => null,
  longPressed: () => null,
  pressed: () => null,
  focusVisible: () => null,
  focused: () => null,
  focusWithin: () => null,
  highlighted: () => null,
  hovered: () => null,
  scrolledUnder: () => null,
  stuck: () => null,
  snapped: () => null,
  atScrollStart: () => null,
  atScrollEnd: () => null,
  scrolled: () => null,
  windowInactive: () => null,
  keyboardVisible: () => null,
  editMode: () => null,
);

/// [states] with every state and layer named after itself through `copyWith`.
FiberStates<String> statesNamed(FiberStates<String> states) => states.copyWith(
  disabled: () => 'disabled',
  readOnly: () => 'readOnly',
  loading: () => 'loading',
  skeleton: () => 'skeleton',
  dropRejected: () => 'dropRejected',
  dragOver: () => 'dragOver',
  dragged: () => 'dragged',
  longPressed: () => 'longPressed',
  pressed: () => 'pressed',
  focusVisible: () => 'focusVisible',
  focused: () => 'focused',
  focusWithin: () => 'focusWithin',
  highlighted: () => 'highlighted',
  hovered: () => 'hovered',
  scrolledUnder: () => 'scrolledUnder',
  stuck: () => 'stuck',
  snapped: () => 'snapped',
  atScrollStart: () => 'atScrollStart',
  atScrollEnd: () => 'atScrollEnd',
  scrolled: () => 'scrolled',
  windowInactive: () => 'windowInactive',
  keyboardVisible: () => 'keyboardVisible',
  editMode: () => 'editMode',
  error: () => const FiberStateValues<String>.all('error'),
  warning: () => const FiberStateValues<String>.all('warning'),
  success: () => const FiberStateValues<String>.all('success'),
  indeterminate: () => const FiberStateValues<String>.all('indeterminate'),
  checked: () => const FiberStateValues<String>.all('checked'),
  selected: () => const FiberStateValues<String>.all('selected'),
  rangeStart: () => const FiberStateValues<String>.all('rangeStart'),
  rangeEnd: () => const FiberStateValues<String>.all('rangeEnd'),
  inRange: () => const FiberStateValues<String>.all('inRange'),
  current: () => const FiberStateValues<String>.all('current'),
  open: () => const FiberStateValues<String>.all('open'),
  empty: () => const FiberStateValues<String>.all('empty'),
  visited: () => const FiberStateValues<String>.all('visited'),
);

/// [states] with every state, layer, custom layer and variant cleared through `copyWith`.
FiberStates<String> statesCleared(FiberStates<String> states) => states.copyWith(
  disabled: () => null,
  readOnly: () => null,
  loading: () => null,
  skeleton: () => null,
  dropRejected: () => null,
  dragOver: () => null,
  dragged: () => null,
  longPressed: () => null,
  pressed: () => null,
  focusVisible: () => null,
  focused: () => null,
  focusWithin: () => null,
  highlighted: () => null,
  hovered: () => null,
  scrolledUnder: () => null,
  stuck: () => null,
  snapped: () => null,
  atScrollStart: () => null,
  atScrollEnd: () => null,
  scrolled: () => null,
  windowInactive: () => null,
  keyboardVisible: () => null,
  editMode: () => null,
  error: () => null,
  warning: () => null,
  success: () => null,
  indeterminate: () => null,
  checked: () => null,
  selected: () => null,
  rangeStart: () => null,
  rangeEnd: () => null,
  inRange: () => null,
  current: () => null,
  open: () => null,
  empty: () => null,
  visited: () => null,
  custom: () => null,
  variants: () => null,
);
