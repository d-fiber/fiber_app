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
import 'package:fiber_app/src/widgets/style/context/conditions/resolve_context.dart';
import 'package:fiber_app/src/widgets/style/context/position/position_match.dart';
import 'package:fiber_app/src/widgets/style/context/sizing/control_size.dart';
import 'package:fiber_app/src/widgets/style/context/sizing/density.dart';
import 'package:fiber_app/src/widgets/style/context/sizing/size_class.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// When a value given for a context applies: every field set must match, and a field left null matches any context.
///
/// A list field matches when the context meets one of its entries; a field about something the context does not know,
/// such as a position for a widget outside a list, does not match:
///
/// ```dart
/// // The first or the single row, in a compact window.
/// const condition = ContextCondition(
///   positions: <PositionMatch>[PositionMatch.first, PositionMatch.only],
///   windowClasses: <SizeClass>[SizeClass.compact],
/// );
/// ```
final class ContextCondition with Parity {
  /// The places among the siblings, one of which the widget must sit at.
  final List<PositionMatch>? positions;

  /// The classes of the window, one of which the window must be in.
  final List<SizeClass>? windowClasses;

  /// The classes of the room the parent gives, one of which the widget must have.
  final List<SizeClass>? containerClasses;

  /// The orientation the screen must have.
  final Orientation? orientation;

  /// Whether the text must be, or must not be, at a large size of accessibility.
  final bool? isAccessibilityTextSize;

  /// Whether the system must ask, or must not ask, to show the shape of buttons.
  final bool? isButtonShapesShown;

  /// Whether the system must ask, or must not ask, to show states with more than a color.
  final bool? isDifferentiatedWithoutColor;

  /// The kinds of pointer, one of which the user must point with.
  final List<PointerKind>? pointerKinds;

  /// Whether a mouse must be, or must not be, connected.
  final bool? isMouseConnected;

  /// Whether a physical keyboard must be, or must not be, connected.
  final bool? isKeyboardConnected;

  /// The sizes of controls, one of which the nearest `StyleScope` must give.
  final List<ControlSize>? controlSizes;

  /// The densities, one of which the nearest `StyleScope` must give.
  final List<Density>? densities;

  /// A condition on the fields given, any context for the others.
  const ContextCondition({
    this.positions,
    this.windowClasses,
    this.containerClasses,
    this.orientation,
    this.isAccessibilityTextSize,
    this.isButtonShapesShown,
    this.isDifferentiatedWithoutColor,
    this.pointerKinds,
    this.isMouseConnected,
    this.isKeyboardConnected,
    this.controlSizes,
    this.densities,
  });

  /// Whether [context] meets every field set.
  bool matches(ResolveContext context) =>
      _isPositionMet(context) &&
      _isMetBy(accepted: windowClasses, actual: context.windowClass) &&
      _isMetBy(accepted: containerClasses, actual: context.containerClass) &&
      (orientation == null || orientation == context.orientation) &&
      (isAccessibilityTextSize == null || isAccessibilityTextSize == context.isAccessibilityTextSize) &&
      (isButtonShapesShown == null || isButtonShapesShown == context.isButtonShapesShown) &&
      (isDifferentiatedWithoutColor == null || isDifferentiatedWithoutColor == context.isDifferentiatedWithoutColor) &&
      _isMetBy(accepted: pointerKinds, actual: context.pointerKind) &&
      (isMouseConnected == null || isMouseConnected == context.isMouseConnected) &&
      (isKeyboardConnected == null || isKeyboardConnected == context.isKeyboardConnected) &&
      _isMetBy(accepted: controlSizes, actual: context.controlSize) &&
      _isMetBy(accepted: densities, actual: context.density);

  /// This condition with those given changed; a function given sets its value, to null too.
  ContextCondition copyWith({
    List<PositionMatch>? Function()? positions,
    List<SizeClass>? Function()? windowClasses,
    List<SizeClass>? Function()? containerClasses,
    Orientation? Function()? orientation,
    bool? Function()? isAccessibilityTextSize,
    bool? Function()? isButtonShapesShown,
    bool? Function()? isDifferentiatedWithoutColor,
    List<PointerKind>? Function()? pointerKinds,
    bool? Function()? isMouseConnected,
    bool? Function()? isKeyboardConnected,
    List<ControlSize>? Function()? controlSizes,
    List<Density>? Function()? densities,
  }) => ContextCondition(
    positions: positions == null ? this.positions : positions(),
    windowClasses: windowClasses == null ? this.windowClasses : windowClasses(),
    containerClasses: containerClasses == null ? this.containerClasses : containerClasses(),
    orientation: orientation == null ? this.orientation : orientation(),
    isAccessibilityTextSize: isAccessibilityTextSize == null ? this.isAccessibilityTextSize : isAccessibilityTextSize(),
    isButtonShapesShown: isButtonShapesShown == null ? this.isButtonShapesShown : isButtonShapesShown(),
    isDifferentiatedWithoutColor: isDifferentiatedWithoutColor == null
        ? this.isDifferentiatedWithoutColor
        : isDifferentiatedWithoutColor(),
    pointerKinds: pointerKinds == null ? this.pointerKinds : pointerKinds(),
    isMouseConnected: isMouseConnected == null ? this.isMouseConnected : isMouseConnected(),
    isKeyboardConnected: isKeyboardConnected == null ? this.isKeyboardConnected : isKeyboardConnected(),
    controlSizes: controlSizes == null ? this.controlSizes : controlSizes(),
    densities: densities == null ? this.densities : densities(),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'positions', value: positions)
    ..value(name: 'windowClasses', value: windowClasses)
    ..value(name: 'containerClasses', value: containerClasses)
    ..value(name: 'orientation', value: orientation)
    ..value(name: 'isAccessibilityTextSize', value: isAccessibilityTextSize)
    ..value(name: 'isButtonShapesShown', value: isButtonShapesShown)
    ..value(name: 'isDifferentiatedWithoutColor', value: isDifferentiatedWithoutColor)
    ..value(name: 'pointerKinds', value: pointerKinds)
    ..value(name: 'isMouseConnected', value: isMouseConnected)
    ..value(name: 'isKeyboardConnected', value: isKeyboardConnected)
    ..value(name: 'controlSizes', value: controlSizes)
    ..value(name: 'densities', value: densities);

  bool _isPositionMet(ResolveContext context) {
    final positions = this.positions;
    if (positions == null) return true;
    final position = context.position;
    return position != null && positions.any(position.matches);
  }

  static bool _isMetBy<T extends Object>({required List<T>? accepted, required T? actual}) =>
      accepted == null || (actual != null && accepted.contains(actual));
}
