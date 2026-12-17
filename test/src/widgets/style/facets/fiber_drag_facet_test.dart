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
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberDragFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    const second = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberDragFacet(
        directions: <FiberDragDirection>[FiberDragDirection.down],
        dismissThreshold: 2,
        flingVelocity: 2,
        resistance: 2,
        isEnabled: false,
        snapPoints: <double>[2],
        isHandleShown: false,
        thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.down, threshold: 0.2)],
        startDelay: Duration(milliseconds: 200),
        lift: FiberDragLift(scale: 2),
        sourceOpacity: 2,
        autoScroll: FiberAutoScroll(speed: 2),
        handle: FiberDragHandle(size: Size(2, 2)),
        isSystemGestureEdgeAvoided: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberDragFacet sets and clears directions alone', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final changed = first.copyWith(directions: () => const <FiberDragDirection>[FiberDragDirection.down]);
    final cleared = first.copyWith(directions: () => null);

    // Assert
    expect(changed.directions, const <FiberDragDirection>[FiberDragDirection.down]);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.flingVelocity, first.flingVelocity);
    expect(changed.resistance, first.resistance);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.snapPoints, first.snapPoints);
    expect(changed.isHandleShown, first.isHandleShown);
    expect(changed.thresholds, first.thresholds);
    expect(changed.startDelay, first.startDelay);
    expect(changed.lift, first.lift);
    expect(changed.sourceOpacity, first.sourceOpacity);
    expect(changed.autoScroll, first.autoScroll);
    expect(changed.handle, first.handle);
    expect(changed.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
    expect(cleared.directions, isNull);
  });

  test('merge of FiberDragFacet takes directions from the other when it sets it', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );
    final other = const FiberDragFacet().copyWith(
      directions: () => const <FiberDragDirection>[FiberDragDirection.down],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.directions, const <FiberDragDirection>[FiberDragDirection.down]);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.flingVelocity, first.flingVelocity);
    expect(merged.resistance, first.resistance);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.snapPoints, first.snapPoints);
    expect(merged.isHandleShown, first.isHandleShown);
    expect(merged.thresholds, first.thresholds);
    expect(merged.startDelay, first.startDelay);
    expect(merged.lift, first.lift);
    expect(merged.sourceOpacity, first.sourceOpacity);
    expect(merged.autoScroll, first.autoScroll);
    expect(merged.handle, first.handle);
    expect(merged.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
  });

  test('copyWith of FiberDragFacet sets and clears dismissThreshold alone', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final changed = first.copyWith(dismissThreshold: () => 2);
    final cleared = first.copyWith(dismissThreshold: () => null);

    // Assert
    expect(changed.dismissThreshold, 2);
    expect(changed.directions, first.directions);
    expect(changed.flingVelocity, first.flingVelocity);
    expect(changed.resistance, first.resistance);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.snapPoints, first.snapPoints);
    expect(changed.isHandleShown, first.isHandleShown);
    expect(changed.thresholds, first.thresholds);
    expect(changed.startDelay, first.startDelay);
    expect(changed.lift, first.lift);
    expect(changed.sourceOpacity, first.sourceOpacity);
    expect(changed.autoScroll, first.autoScroll);
    expect(changed.handle, first.handle);
    expect(changed.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
    expect(cleared.dismissThreshold, isNull);
  });

  test('merge of FiberDragFacet takes dismissThreshold from the other when it sets it', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );
    final other = const FiberDragFacet().copyWith(dismissThreshold: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.dismissThreshold, 2);
    expect(merged.directions, first.directions);
    expect(merged.flingVelocity, first.flingVelocity);
    expect(merged.resistance, first.resistance);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.snapPoints, first.snapPoints);
    expect(merged.isHandleShown, first.isHandleShown);
    expect(merged.thresholds, first.thresholds);
    expect(merged.startDelay, first.startDelay);
    expect(merged.lift, first.lift);
    expect(merged.sourceOpacity, first.sourceOpacity);
    expect(merged.autoScroll, first.autoScroll);
    expect(merged.handle, first.handle);
    expect(merged.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
  });

  test('copyWith of FiberDragFacet sets and clears flingVelocity alone', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final changed = first.copyWith(flingVelocity: () => 2);
    final cleared = first.copyWith(flingVelocity: () => null);

    // Assert
    expect(changed.flingVelocity, 2);
    expect(changed.directions, first.directions);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.resistance, first.resistance);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.snapPoints, first.snapPoints);
    expect(changed.isHandleShown, first.isHandleShown);
    expect(changed.thresholds, first.thresholds);
    expect(changed.startDelay, first.startDelay);
    expect(changed.lift, first.lift);
    expect(changed.sourceOpacity, first.sourceOpacity);
    expect(changed.autoScroll, first.autoScroll);
    expect(changed.handle, first.handle);
    expect(changed.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
    expect(cleared.flingVelocity, isNull);
  });

  test('merge of FiberDragFacet takes flingVelocity from the other when it sets it', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );
    final other = const FiberDragFacet().copyWith(flingVelocity: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.flingVelocity, 2);
    expect(merged.directions, first.directions);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.resistance, first.resistance);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.snapPoints, first.snapPoints);
    expect(merged.isHandleShown, first.isHandleShown);
    expect(merged.thresholds, first.thresholds);
    expect(merged.startDelay, first.startDelay);
    expect(merged.lift, first.lift);
    expect(merged.sourceOpacity, first.sourceOpacity);
    expect(merged.autoScroll, first.autoScroll);
    expect(merged.handle, first.handle);
    expect(merged.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
  });

  test('copyWith of FiberDragFacet sets and clears resistance alone', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final changed = first.copyWith(resistance: () => 2);
    final cleared = first.copyWith(resistance: () => null);

    // Assert
    expect(changed.resistance, 2);
    expect(changed.directions, first.directions);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.flingVelocity, first.flingVelocity);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.snapPoints, first.snapPoints);
    expect(changed.isHandleShown, first.isHandleShown);
    expect(changed.thresholds, first.thresholds);
    expect(changed.startDelay, first.startDelay);
    expect(changed.lift, first.lift);
    expect(changed.sourceOpacity, first.sourceOpacity);
    expect(changed.autoScroll, first.autoScroll);
    expect(changed.handle, first.handle);
    expect(changed.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
    expect(cleared.resistance, isNull);
  });

  test('merge of FiberDragFacet takes resistance from the other when it sets it', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );
    final other = const FiberDragFacet().copyWith(resistance: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.resistance, 2);
    expect(merged.directions, first.directions);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.flingVelocity, first.flingVelocity);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.snapPoints, first.snapPoints);
    expect(merged.isHandleShown, first.isHandleShown);
    expect(merged.thresholds, first.thresholds);
    expect(merged.startDelay, first.startDelay);
    expect(merged.lift, first.lift);
    expect(merged.sourceOpacity, first.sourceOpacity);
    expect(merged.autoScroll, first.autoScroll);
    expect(merged.handle, first.handle);
    expect(merged.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
  });

  test('copyWith of FiberDragFacet sets and clears isEnabled alone', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isEnabled: () => false);
    final cleared = first.copyWith(isEnabled: () => null);

    // Assert
    expect(changed.isEnabled, false);
    expect(changed.directions, first.directions);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.flingVelocity, first.flingVelocity);
    expect(changed.resistance, first.resistance);
    expect(changed.snapPoints, first.snapPoints);
    expect(changed.isHandleShown, first.isHandleShown);
    expect(changed.thresholds, first.thresholds);
    expect(changed.startDelay, first.startDelay);
    expect(changed.lift, first.lift);
    expect(changed.sourceOpacity, first.sourceOpacity);
    expect(changed.autoScroll, first.autoScroll);
    expect(changed.handle, first.handle);
    expect(changed.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
    expect(cleared.isEnabled, isNull);
  });

  test('merge of FiberDragFacet takes isEnabled from the other when it sets it', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );
    final other = const FiberDragFacet().copyWith(isEnabled: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isEnabled, false);
    expect(merged.directions, first.directions);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.flingVelocity, first.flingVelocity);
    expect(merged.resistance, first.resistance);
    expect(merged.snapPoints, first.snapPoints);
    expect(merged.isHandleShown, first.isHandleShown);
    expect(merged.thresholds, first.thresholds);
    expect(merged.startDelay, first.startDelay);
    expect(merged.lift, first.lift);
    expect(merged.sourceOpacity, first.sourceOpacity);
    expect(merged.autoScroll, first.autoScroll);
    expect(merged.handle, first.handle);
    expect(merged.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
  });

  test('copyWith of FiberDragFacet sets and clears snapPoints alone', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final changed = first.copyWith(snapPoints: () => const <double>[2]);
    final cleared = first.copyWith(snapPoints: () => null);

    // Assert
    expect(changed.snapPoints, const <double>[2]);
    expect(changed.directions, first.directions);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.flingVelocity, first.flingVelocity);
    expect(changed.resistance, first.resistance);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.isHandleShown, first.isHandleShown);
    expect(changed.thresholds, first.thresholds);
    expect(changed.startDelay, first.startDelay);
    expect(changed.lift, first.lift);
    expect(changed.sourceOpacity, first.sourceOpacity);
    expect(changed.autoScroll, first.autoScroll);
    expect(changed.handle, first.handle);
    expect(changed.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
    expect(cleared.snapPoints, isNull);
  });

  test('merge of FiberDragFacet takes snapPoints from the other when it sets it', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );
    final other = const FiberDragFacet().copyWith(snapPoints: () => const <double>[2]);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.snapPoints, const <double>[2]);
    expect(merged.directions, first.directions);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.flingVelocity, first.flingVelocity);
    expect(merged.resistance, first.resistance);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.isHandleShown, first.isHandleShown);
    expect(merged.thresholds, first.thresholds);
    expect(merged.startDelay, first.startDelay);
    expect(merged.lift, first.lift);
    expect(merged.sourceOpacity, first.sourceOpacity);
    expect(merged.autoScroll, first.autoScroll);
    expect(merged.handle, first.handle);
    expect(merged.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
  });

  test('copyWith of FiberDragFacet sets and clears isHandleShown alone', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isHandleShown: () => false);
    final cleared = first.copyWith(isHandleShown: () => null);

    // Assert
    expect(changed.isHandleShown, false);
    expect(changed.directions, first.directions);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.flingVelocity, first.flingVelocity);
    expect(changed.resistance, first.resistance);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.snapPoints, first.snapPoints);
    expect(changed.thresholds, first.thresholds);
    expect(changed.startDelay, first.startDelay);
    expect(changed.lift, first.lift);
    expect(changed.sourceOpacity, first.sourceOpacity);
    expect(changed.autoScroll, first.autoScroll);
    expect(changed.handle, first.handle);
    expect(changed.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
    expect(cleared.isHandleShown, isNull);
  });

  test('merge of FiberDragFacet takes isHandleShown from the other when it sets it', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );
    final other = const FiberDragFacet().copyWith(isHandleShown: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isHandleShown, false);
    expect(merged.directions, first.directions);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.flingVelocity, first.flingVelocity);
    expect(merged.resistance, first.resistance);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.snapPoints, first.snapPoints);
    expect(merged.thresholds, first.thresholds);
    expect(merged.startDelay, first.startDelay);
    expect(merged.lift, first.lift);
    expect(merged.sourceOpacity, first.sourceOpacity);
    expect(merged.autoScroll, first.autoScroll);
    expect(merged.handle, first.handle);
    expect(merged.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
  });

  test('copyWith of FiberDragFacet sets and clears thresholds alone', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final changed = first.copyWith(
      thresholds: () => const <FiberDragThreshold>[
        FiberDragThreshold(direction: FiberDragDirection.down, threshold: 0.2),
      ],
    );
    final cleared = first.copyWith(thresholds: () => null);

    // Assert
    expect(changed.thresholds, const <FiberDragThreshold>[
      FiberDragThreshold(direction: FiberDragDirection.down, threshold: 0.2),
    ]);
    expect(changed.directions, first.directions);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.flingVelocity, first.flingVelocity);
    expect(changed.resistance, first.resistance);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.snapPoints, first.snapPoints);
    expect(changed.isHandleShown, first.isHandleShown);
    expect(changed.startDelay, first.startDelay);
    expect(changed.lift, first.lift);
    expect(changed.sourceOpacity, first.sourceOpacity);
    expect(changed.autoScroll, first.autoScroll);
    expect(changed.handle, first.handle);
    expect(changed.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
    expect(cleared.thresholds, isNull);
  });

  test('merge of FiberDragFacet takes thresholds from the other when it sets it', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );
    final other = const FiberDragFacet().copyWith(
      thresholds: () => const <FiberDragThreshold>[
        FiberDragThreshold(direction: FiberDragDirection.down, threshold: 0.2),
      ],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.thresholds, const <FiberDragThreshold>[
      FiberDragThreshold(direction: FiberDragDirection.down, threshold: 0.2),
    ]);
    expect(merged.directions, first.directions);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.flingVelocity, first.flingVelocity);
    expect(merged.resistance, first.resistance);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.snapPoints, first.snapPoints);
    expect(merged.isHandleShown, first.isHandleShown);
    expect(merged.startDelay, first.startDelay);
    expect(merged.lift, first.lift);
    expect(merged.sourceOpacity, first.sourceOpacity);
    expect(merged.autoScroll, first.autoScroll);
    expect(merged.handle, first.handle);
    expect(merged.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
  });

  test('copyWith of FiberDragFacet sets and clears startDelay alone', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final changed = first.copyWith(startDelay: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(startDelay: () => null);

    // Assert
    expect(changed.startDelay, const Duration(milliseconds: 200));
    expect(changed.directions, first.directions);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.flingVelocity, first.flingVelocity);
    expect(changed.resistance, first.resistance);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.snapPoints, first.snapPoints);
    expect(changed.isHandleShown, first.isHandleShown);
    expect(changed.thresholds, first.thresholds);
    expect(changed.lift, first.lift);
    expect(changed.sourceOpacity, first.sourceOpacity);
    expect(changed.autoScroll, first.autoScroll);
    expect(changed.handle, first.handle);
    expect(changed.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
    expect(cleared.startDelay, isNull);
  });

  test('merge of FiberDragFacet takes startDelay from the other when it sets it', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );
    final other = const FiberDragFacet().copyWith(startDelay: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.startDelay, const Duration(milliseconds: 200));
    expect(merged.directions, first.directions);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.flingVelocity, first.flingVelocity);
    expect(merged.resistance, first.resistance);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.snapPoints, first.snapPoints);
    expect(merged.isHandleShown, first.isHandleShown);
    expect(merged.thresholds, first.thresholds);
    expect(merged.lift, first.lift);
    expect(merged.sourceOpacity, first.sourceOpacity);
    expect(merged.autoScroll, first.autoScroll);
    expect(merged.handle, first.handle);
    expect(merged.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
  });

  test('copyWith of FiberDragFacet sets and clears lift alone', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final changed = first.copyWith(lift: () => const FiberDragLift(scale: 2));
    final cleared = first.copyWith(lift: () => null);

    // Assert
    expect(changed.lift, const FiberDragLift(scale: 2));
    expect(changed.directions, first.directions);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.flingVelocity, first.flingVelocity);
    expect(changed.resistance, first.resistance);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.snapPoints, first.snapPoints);
    expect(changed.isHandleShown, first.isHandleShown);
    expect(changed.thresholds, first.thresholds);
    expect(changed.startDelay, first.startDelay);
    expect(changed.sourceOpacity, first.sourceOpacity);
    expect(changed.autoScroll, first.autoScroll);
    expect(changed.handle, first.handle);
    expect(changed.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
    expect(cleared.lift, isNull);
  });

  test('merge of FiberDragFacet takes lift from the other when it sets it', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );
    final other = const FiberDragFacet().copyWith(lift: () => const FiberDragLift(scale: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.lift, const FiberDragLift(scale: 2));
    expect(merged.directions, first.directions);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.flingVelocity, first.flingVelocity);
    expect(merged.resistance, first.resistance);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.snapPoints, first.snapPoints);
    expect(merged.isHandleShown, first.isHandleShown);
    expect(merged.thresholds, first.thresholds);
    expect(merged.startDelay, first.startDelay);
    expect(merged.sourceOpacity, first.sourceOpacity);
    expect(merged.autoScroll, first.autoScroll);
    expect(merged.handle, first.handle);
    expect(merged.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
  });

  test('copyWith of FiberDragFacet sets and clears sourceOpacity alone', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final changed = first.copyWith(sourceOpacity: () => 2);
    final cleared = first.copyWith(sourceOpacity: () => null);

    // Assert
    expect(changed.sourceOpacity, 2);
    expect(changed.directions, first.directions);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.flingVelocity, first.flingVelocity);
    expect(changed.resistance, first.resistance);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.snapPoints, first.snapPoints);
    expect(changed.isHandleShown, first.isHandleShown);
    expect(changed.thresholds, first.thresholds);
    expect(changed.startDelay, first.startDelay);
    expect(changed.lift, first.lift);
    expect(changed.autoScroll, first.autoScroll);
    expect(changed.handle, first.handle);
    expect(changed.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
    expect(cleared.sourceOpacity, isNull);
  });

  test('merge of FiberDragFacet takes sourceOpacity from the other when it sets it', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );
    final other = const FiberDragFacet().copyWith(sourceOpacity: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.sourceOpacity, 2);
    expect(merged.directions, first.directions);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.flingVelocity, first.flingVelocity);
    expect(merged.resistance, first.resistance);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.snapPoints, first.snapPoints);
    expect(merged.isHandleShown, first.isHandleShown);
    expect(merged.thresholds, first.thresholds);
    expect(merged.startDelay, first.startDelay);
    expect(merged.lift, first.lift);
    expect(merged.autoScroll, first.autoScroll);
    expect(merged.handle, first.handle);
    expect(merged.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
  });

  test('copyWith of FiberDragFacet sets and clears autoScroll alone', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final changed = first.copyWith(autoScroll: () => const FiberAutoScroll(speed: 2));
    final cleared = first.copyWith(autoScroll: () => null);

    // Assert
    expect(changed.autoScroll, const FiberAutoScroll(speed: 2));
    expect(changed.directions, first.directions);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.flingVelocity, first.flingVelocity);
    expect(changed.resistance, first.resistance);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.snapPoints, first.snapPoints);
    expect(changed.isHandleShown, first.isHandleShown);
    expect(changed.thresholds, first.thresholds);
    expect(changed.startDelay, first.startDelay);
    expect(changed.lift, first.lift);
    expect(changed.sourceOpacity, first.sourceOpacity);
    expect(changed.handle, first.handle);
    expect(changed.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
    expect(cleared.autoScroll, isNull);
  });

  test('merge of FiberDragFacet takes autoScroll from the other when it sets it', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );
    final other = const FiberDragFacet().copyWith(autoScroll: () => const FiberAutoScroll(speed: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.autoScroll, const FiberAutoScroll(speed: 2));
    expect(merged.directions, first.directions);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.flingVelocity, first.flingVelocity);
    expect(merged.resistance, first.resistance);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.snapPoints, first.snapPoints);
    expect(merged.isHandleShown, first.isHandleShown);
    expect(merged.thresholds, first.thresholds);
    expect(merged.startDelay, first.startDelay);
    expect(merged.lift, first.lift);
    expect(merged.sourceOpacity, first.sourceOpacity);
    expect(merged.handle, first.handle);
    expect(merged.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
  });

  test('copyWith of FiberDragFacet sets and clears handle alone', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final changed = first.copyWith(handle: () => const FiberDragHandle(size: Size(2, 2)));
    final cleared = first.copyWith(handle: () => null);

    // Assert
    expect(changed.handle, const FiberDragHandle(size: Size(2, 2)));
    expect(changed.directions, first.directions);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.flingVelocity, first.flingVelocity);
    expect(changed.resistance, first.resistance);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.snapPoints, first.snapPoints);
    expect(changed.isHandleShown, first.isHandleShown);
    expect(changed.thresholds, first.thresholds);
    expect(changed.startDelay, first.startDelay);
    expect(changed.lift, first.lift);
    expect(changed.sourceOpacity, first.sourceOpacity);
    expect(changed.autoScroll, first.autoScroll);
    expect(changed.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
    expect(cleared.handle, isNull);
  });

  test('merge of FiberDragFacet takes handle from the other when it sets it', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );
    final other = const FiberDragFacet().copyWith(handle: () => const FiberDragHandle(size: Size(2, 2)));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.handle, const FiberDragHandle(size: Size(2, 2)));
    expect(merged.directions, first.directions);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.flingVelocity, first.flingVelocity);
    expect(merged.resistance, first.resistance);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.snapPoints, first.snapPoints);
    expect(merged.isHandleShown, first.isHandleShown);
    expect(merged.thresholds, first.thresholds);
    expect(merged.startDelay, first.startDelay);
    expect(merged.lift, first.lift);
    expect(merged.sourceOpacity, first.sourceOpacity);
    expect(merged.autoScroll, first.autoScroll);
    expect(merged.isSystemGestureEdgeAvoided, first.isSystemGestureEdgeAvoided);
  });

  test('copyWith of FiberDragFacet sets and clears isSystemGestureEdgeAvoided alone', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isSystemGestureEdgeAvoided: () => false);
    final cleared = first.copyWith(isSystemGestureEdgeAvoided: () => null);

    // Assert
    expect(changed.isSystemGestureEdgeAvoided, false);
    expect(changed.directions, first.directions);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.flingVelocity, first.flingVelocity);
    expect(changed.resistance, first.resistance);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.snapPoints, first.snapPoints);
    expect(changed.isHandleShown, first.isHandleShown);
    expect(changed.thresholds, first.thresholds);
    expect(changed.startDelay, first.startDelay);
    expect(changed.lift, first.lift);
    expect(changed.sourceOpacity, first.sourceOpacity);
    expect(changed.autoScroll, first.autoScroll);
    expect(changed.handle, first.handle);
    expect(cleared.isSystemGestureEdgeAvoided, isNull);
  });

  test('merge of FiberDragFacet takes isSystemGestureEdgeAvoided from the other when it sets it', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );
    final other = const FiberDragFacet().copyWith(isSystemGestureEdgeAvoided: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isSystemGestureEdgeAvoided, false);
    expect(merged.directions, first.directions);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.flingVelocity, first.flingVelocity);
    expect(merged.resistance, first.resistance);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.snapPoints, first.snapPoints);
    expect(merged.isHandleShown, first.isHandleShown);
    expect(merged.thresholds, first.thresholds);
    expect(merged.startDelay, first.startDelay);
    expect(merged.lift, first.lift);
    expect(merged.sourceOpacity, first.sourceOpacity);
    expect(merged.autoScroll, first.autoScroll);
    expect(merged.handle, first.handle);
  });

  test('merge of FiberDragFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberDragFacet(
      directions: <FiberDragDirection>[FiberDragDirection.start],
      dismissThreshold: 1,
      flingVelocity: 1,
      resistance: 1,
      isEnabled: true,
      snapPoints: <double>[1],
      isHandleShown: true,
      thresholds: <FiberDragThreshold>[FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.1)],
      startDelay: Duration(milliseconds: 100),
      lift: FiberDragLift(scale: 1),
      sourceOpacity: 1,
      autoScroll: FiberAutoScroll(speed: 1),
      handle: FiberDragHandle(size: Size(1, 1)),
      isSystemGestureEdgeAvoided: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
