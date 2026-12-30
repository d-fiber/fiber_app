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

import 'package:fiber_app/src/widgets/style/context/conditions/pointer_kind.dart';
import 'package:fiber_app/src/widgets/style/context/position/position.dart';
import 'package:fiber_app/src/widgets/style/context/sizing/control_size.dart';
import 'package:fiber_app/src/widgets/style/context/sizing/density.dart';
import 'package:fiber_app/src/widgets/style/context/sizing/size_class.dart';
import 'package:fiber_app/src/widgets/style/state/active_states.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// All a widget knows when it picks the value of a facet: its states, its place among its siblings, the room it has,
/// the settings of the device and the size and density of its controls.
///
/// The context is read before the states: a `States` first takes the variant for the context, such as the first
/// row of a list, then the value for the states:
///
/// ```dart
/// final context = ResolveContext(
///   states: const ActiveStates(isPressed: true),
///   position: const Position(index: 0, count: 4),
///   windowClass: SizeClass.compact,
/// );
/// final fill = background.resolve(context);
/// ```
final class ResolveContext with Parity {
  /// No state, no place and no room known: a widget at rest.
  static const ResolveContext none = ResolveContext();

  /// The states the widget is in.
  final ActiveStates states;

  /// Where the widget sits among its siblings, when its parent tells.
  final Position? position;

  /// The class of the width of the window.
  final SizeClass? windowClass;

  /// The class of the width the parent gives the widget.
  final SizeClass? containerClass;

  /// Whether the screen is upright or sideways.
  final Orientation? orientation;

  /// Whether the text is set to one of the large sizes of accessibility, where a row of text and icons may better
  /// become a column.
  final bool isAccessibilityTextSize;

  /// Whether the system asks to show the shape of buttons, such as an underline under a button made of text.
  final bool isButtonShapesShown;

  /// Whether the system asks to show states with a shape or an icon too, not with a color alone.
  final bool isDifferentiatedWithoutColor;

  /// What the user points with now.
  final PointerKind? pointerKind;

  /// Whether a mouse or a trackpad is connected, which brings the cursor and the hover, even on a phone or a tablet.
  final bool isMouseConnected;

  /// Whether a physical keyboard is connected, which brings the shortcuts and the focus moved by the keys.
  final bool isKeyboardConnected;

  /// The size of the controls the nearest `StyleScope` gives.
  final ControlSize? controlSize;

  /// The density the nearest `StyleScope` gives.
  final Density? density;

  /// The context given, nothing known for the rest.
  const ResolveContext({
    this.states = ActiveStates.none,
    this.position,
    this.windowClass,
    this.containerClass,
    this.orientation,
    this.isAccessibilityTextSize = false,
    this.isButtonShapesShown = false,
    this.isDifferentiatedWithoutColor = false,
    this.pointerKind,
    this.isMouseConnected = false,
    this.isKeyboardConnected = false,
    this.controlSize,
    this.density,
  });

  /// This context with those given changed; a function given sets its value, to null too.
  ResolveContext copyWith({
    ActiveStates? states,
    Position? Function()? position,
    SizeClass? Function()? windowClass,
    SizeClass? Function()? containerClass,
    Orientation? Function()? orientation,
    bool? isAccessibilityTextSize,
    bool? isButtonShapesShown,
    bool? isDifferentiatedWithoutColor,
    PointerKind? Function()? pointerKind,
    bool? isMouseConnected,
    bool? isKeyboardConnected,
    ControlSize? Function()? controlSize,
    Density? Function()? density,
  }) => ResolveContext(
    states: states ?? this.states,
    position: position == null ? this.position : position(),
    windowClass: windowClass == null ? this.windowClass : windowClass(),
    containerClass: containerClass == null ? this.containerClass : containerClass(),
    orientation: orientation == null ? this.orientation : orientation(),
    isAccessibilityTextSize: isAccessibilityTextSize ?? this.isAccessibilityTextSize,
    isButtonShapesShown: isButtonShapesShown ?? this.isButtonShapesShown,
    isDifferentiatedWithoutColor: isDifferentiatedWithoutColor ?? this.isDifferentiatedWithoutColor,
    pointerKind: pointerKind == null ? this.pointerKind : pointerKind(),
    isMouseConnected: isMouseConnected ?? this.isMouseConnected,
    isKeyboardConnected: isKeyboardConnected ?? this.isKeyboardConnected,
    controlSize: controlSize == null ? this.controlSize : controlSize(),
    density: density == null ? this.density : density(),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'states', value: states)
    ..value(name: 'position', value: position)
    ..value(name: 'windowClass', value: windowClass)
    ..value(name: 'containerClass', value: containerClass)
    ..value(name: 'orientation', value: orientation)
    ..value(name: 'isAccessibilityTextSize', value: isAccessibilityTextSize)
    ..value(name: 'isButtonShapesShown', value: isButtonShapesShown)
    ..value(name: 'isDifferentiatedWithoutColor', value: isDifferentiatedWithoutColor)
    ..value(name: 'pointerKind', value: pointerKind)
    ..value(name: 'isMouseConnected', value: isMouseConnected)
    ..value(name: 'isKeyboardConnected', value: isKeyboardConnected)
    ..value(name: 'controlSize', value: controlSize)
    ..value(name: 'density', value: density);
}
