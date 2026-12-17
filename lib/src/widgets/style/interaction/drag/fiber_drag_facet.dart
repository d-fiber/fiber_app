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

import 'package:fiber_app/src/widgets/style/interaction/drag/fiber_auto_scroll.dart';
import 'package:fiber_app/src/widgets/style/interaction/drag/fiber_drag_handle.dart';
import 'package:fiber_app/src/widgets/style/interaction/drag/fiber_drag_lift.dart';
import 'package:fiber_app/src/widgets/style/interaction/drag/fiber_drag_threshold.dart';
import 'package:fiber_app/src/widgets/style/values/geometry/fiber_drag_direction.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How a widget is dragged: the directions, the points it settles on, the look while it is lifted, the handle of
/// a sheet.
///
/// ```dart
/// FiberDragFacet(directions: <FiberDragDirection>[FiberDragDirection.down], dismissThreshold: 0.4, snapPoints: <double>[0.5, 1]);
/// ```
final class FiberDragFacet with Parity {
  /// The directions the widget can be dragged in.
  final List<FiberDragDirection>? directions;

  /// How far the widget is dragged before it is dismissed, from 0 to 1.
  final double? dismissThreshold;

  /// How fast a fling dismisses the widget, in logical pixels per second.
  final double? flingVelocity;

  /// How much the widget resists past its ends, from 0, none, to 1, stuck.
  final double? resistance;

  /// Whether the widget can be dragged.
  final bool? isEnabled;

  /// The heights a sheet settles at, from 0 to 1.
  final List<double>? snapPoints;

  /// Whether the handle shows.
  final bool? isHandleShown;

  /// How far the widget is dragged before it is dismissed, per direction.
  final List<FiberDragThreshold>? thresholds;

  /// How long the widget is held before it can be dragged, so that a list still scrolls.
  final Duration? startDelay;

  /// How the widget looks while it is lifted.
  final FiberDragLift? lift;

  /// The opacity of the place the widget left.
  final double? sourceOpacity;

  /// How a list scrolls by itself near its edges.
  final FiberAutoScroll? autoScroll;

  /// The look of the handle.
  final FiberDragHandle? handle;

  /// Whether a drag from the edge of the screen is left to the back gesture of the system.
  final bool? isSystemGestureEdgeAvoided;

  /// Each value left unset unless given.
  const FiberDragFacet({
    this.directions,
    this.dismissThreshold,
    this.flingVelocity,
    this.resistance,
    this.isEnabled,
    this.snapPoints,
    this.isHandleShown,
    this.thresholds,
    this.startDelay,
    this.lift,
    this.sourceOpacity,
    this.autoScroll,
    this.handle,
    this.isSystemGestureEdgeAvoided,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  FiberDragFacet copyWith({
    List<FiberDragDirection>? Function()? directions,
    double? Function()? dismissThreshold,
    double? Function()? flingVelocity,
    double? Function()? resistance,
    bool? Function()? isEnabled,
    List<double>? Function()? snapPoints,
    bool? Function()? isHandleShown,
    List<FiberDragThreshold>? Function()? thresholds,
    Duration? Function()? startDelay,
    FiberDragLift? Function()? lift,
    double? Function()? sourceOpacity,
    FiberAutoScroll? Function()? autoScroll,
    FiberDragHandle? Function()? handle,
    bool? Function()? isSystemGestureEdgeAvoided,
  }) => FiberDragFacet(
    directions: directions == null ? this.directions : directions(),
    dismissThreshold: dismissThreshold == null ? this.dismissThreshold : dismissThreshold(),
    flingVelocity: flingVelocity == null ? this.flingVelocity : flingVelocity(),
    resistance: resistance == null ? this.resistance : resistance(),
    isEnabled: isEnabled == null ? this.isEnabled : isEnabled(),
    snapPoints: snapPoints == null ? this.snapPoints : snapPoints(),
    isHandleShown: isHandleShown == null ? this.isHandleShown : isHandleShown(),
    thresholds: thresholds == null ? this.thresholds : thresholds(),
    startDelay: startDelay == null ? this.startDelay : startDelay(),
    lift: lift == null ? this.lift : lift(),
    sourceOpacity: sourceOpacity == null ? this.sourceOpacity : sourceOpacity(),
    autoScroll: autoScroll == null ? this.autoScroll : autoScroll(),
    handle: handle == null ? this.handle : handle(),
    isSystemGestureEdgeAvoided: isSystemGestureEdgeAvoided == null
        ? this.isSystemGestureEdgeAvoided
        : isSystemGestureEdgeAvoided(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberDragFacet merge(FiberDragFacet? other) => other == null
      ? this
      : FiberDragFacet(
          directions: other.directions ?? directions,
          dismissThreshold: other.dismissThreshold ?? dismissThreshold,
          flingVelocity: other.flingVelocity ?? flingVelocity,
          resistance: other.resistance ?? resistance,
          isEnabled: other.isEnabled ?? isEnabled,
          snapPoints: other.snapPoints ?? snapPoints,
          isHandleShown: other.isHandleShown ?? isHandleShown,
          thresholds: other.thresholds ?? thresholds,
          startDelay: other.startDelay ?? startDelay,
          lift: other.lift ?? lift,
          sourceOpacity: other.sourceOpacity ?? sourceOpacity,
          autoScroll: other.autoScroll ?? autoScroll,
          handle: other.handle ?? handle,
          isSystemGestureEdgeAvoided: other.isSystemGestureEdgeAvoided ?? isSystemGestureEdgeAvoided,
        );

  @override
  void props(ParityProps props) => props
    ..value('directions', directions)
    ..value('dismissThreshold', dismissThreshold)
    ..value('flingVelocity', flingVelocity)
    ..value('resistance', resistance)
    ..value('isEnabled', isEnabled)
    ..value('snapPoints', snapPoints)
    ..value('isHandleShown', isHandleShown)
    ..value('thresholds', thresholds)
    ..value('startDelay', startDelay)
    ..value('lift', lift)
    ..value('sourceOpacity', sourceOpacity)
    ..value('autoScroll', autoScroll)
    ..value('handle', handle)
    ..value('isSystemGestureEdgeAvoided', isSystemGestureEdgeAvoided);
}
