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
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberActivationFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    const second = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberActivationFacet(
        hitTestBehavior: HitTestBehavior.translucent,
        asyncPolicy: FiberAsyncPolicy.dropUntilDone,
        loadingDelay: Duration(milliseconds: 200),
        minLoadingDuration: Duration(milliseconds: 200),
        longPressDuration: Duration(milliseconds: 200),
        doubleTapTimeout: Duration(milliseconds: 200),
        isDoubleTapWaited: false,
        isPressCancelledOnDrag: false,
        dragStartBehavior: DragStartBehavior.down,
        isExcludedFromSemantics: false,
        pressDelay: Duration(milliseconds: 200),
        repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 2)),
        pointerPassThrough: FiberPointerPassThrough.absorb,
        triggerPhase: FiberTriggerPhase.down,
        minTapInterval: Duration(milliseconds: 200),
        allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.trackpad],
        touchSlop: 2,
        isExclusiveTouch: false,
        allowedInteraction: FiberAllowedInteraction.tapAndSlide,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberActivationFacet sets and clears hitTestBehavior alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(hitTestBehavior: () => HitTestBehavior.translucent);
    final cleared = first.copyWith(hitTestBehavior: () => null);

    // Assert
    expect(changed.hitTestBehavior, HitTestBehavior.translucent);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.hitTestBehavior, isNull);
  });

  test('merge of FiberActivationFacet takes hitTestBehavior from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(hitTestBehavior: () => HitTestBehavior.translucent);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.hitTestBehavior, HitTestBehavior.translucent);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears asyncPolicy alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(asyncPolicy: () => FiberAsyncPolicy.dropUntilDone);
    final cleared = first.copyWith(asyncPolicy: () => null);

    // Assert
    expect(changed.asyncPolicy, FiberAsyncPolicy.dropUntilDone);
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.asyncPolicy, isNull);
  });

  test('merge of FiberActivationFacet takes asyncPolicy from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(asyncPolicy: () => FiberAsyncPolicy.dropUntilDone);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.asyncPolicy, FiberAsyncPolicy.dropUntilDone);
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears loadingDelay alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(loadingDelay: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(loadingDelay: () => null);

    // Assert
    expect(changed.loadingDelay, const Duration(milliseconds: 200));
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.loadingDelay, isNull);
  });

  test('merge of FiberActivationFacet takes loadingDelay from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(loadingDelay: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.loadingDelay, const Duration(milliseconds: 200));
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears minLoadingDuration alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(minLoadingDuration: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(minLoadingDuration: () => null);

    // Assert
    expect(changed.minLoadingDuration, const Duration(milliseconds: 200));
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.minLoadingDuration, isNull);
  });

  test('merge of FiberActivationFacet takes minLoadingDuration from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(minLoadingDuration: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.minLoadingDuration, const Duration(milliseconds: 200));
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears longPressDuration alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(longPressDuration: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(longPressDuration: () => null);

    // Assert
    expect(changed.longPressDuration, const Duration(milliseconds: 200));
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.longPressDuration, isNull);
  });

  test('merge of FiberActivationFacet takes longPressDuration from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(longPressDuration: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.longPressDuration, const Duration(milliseconds: 200));
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears doubleTapTimeout alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(doubleTapTimeout: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(doubleTapTimeout: () => null);

    // Assert
    expect(changed.doubleTapTimeout, const Duration(milliseconds: 200));
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.doubleTapTimeout, isNull);
  });

  test('merge of FiberActivationFacet takes doubleTapTimeout from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(doubleTapTimeout: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.doubleTapTimeout, const Duration(milliseconds: 200));
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears isDoubleTapWaited alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(isDoubleTapWaited: () => false);
    final cleared = first.copyWith(isDoubleTapWaited: () => null);

    // Assert
    expect(changed.isDoubleTapWaited, false);
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.isDoubleTapWaited, isNull);
  });

  test('merge of FiberActivationFacet takes isDoubleTapWaited from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(isDoubleTapWaited: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isDoubleTapWaited, false);
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears isPressCancelledOnDrag alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(isPressCancelledOnDrag: () => false);
    final cleared = first.copyWith(isPressCancelledOnDrag: () => null);

    // Assert
    expect(changed.isPressCancelledOnDrag, false);
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.isPressCancelledOnDrag, isNull);
  });

  test('merge of FiberActivationFacet takes isPressCancelledOnDrag from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(isPressCancelledOnDrag: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isPressCancelledOnDrag, false);
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears dragStartBehavior alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(dragStartBehavior: () => DragStartBehavior.down);
    final cleared = first.copyWith(dragStartBehavior: () => null);

    // Assert
    expect(changed.dragStartBehavior, DragStartBehavior.down);
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.dragStartBehavior, isNull);
  });

  test('merge of FiberActivationFacet takes dragStartBehavior from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(dragStartBehavior: () => DragStartBehavior.down);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.dragStartBehavior, DragStartBehavior.down);
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears isExcludedFromSemantics alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(isExcludedFromSemantics: () => false);
    final cleared = first.copyWith(isExcludedFromSemantics: () => null);

    // Assert
    expect(changed.isExcludedFromSemantics, false);
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.isExcludedFromSemantics, isNull);
  });

  test('merge of FiberActivationFacet takes isExcludedFromSemantics from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(isExcludedFromSemantics: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isExcludedFromSemantics, false);
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears pressDelay alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(pressDelay: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(pressDelay: () => null);

    // Assert
    expect(changed.pressDelay, const Duration(milliseconds: 200));
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.pressDelay, isNull);
  });

  test('merge of FiberActivationFacet takes pressDelay from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(pressDelay: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.pressDelay, const Duration(milliseconds: 200));
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears repeatWhileHeld alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(repeatWhileHeld: () => const FiberRepeatWhileHeld(delay: Duration(milliseconds: 2)));
    final cleared = first.copyWith(repeatWhileHeld: () => null);

    // Assert
    expect(changed.repeatWhileHeld, const FiberRepeatWhileHeld(delay: Duration(milliseconds: 2)));
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.repeatWhileHeld, isNull);
  });

  test('merge of FiberActivationFacet takes repeatWhileHeld from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(
      repeatWhileHeld: () => const FiberRepeatWhileHeld(delay: Duration(milliseconds: 2)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.repeatWhileHeld, const FiberRepeatWhileHeld(delay: Duration(milliseconds: 2)));
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears pointerPassThrough alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(pointerPassThrough: () => FiberPointerPassThrough.absorb);
    final cleared = first.copyWith(pointerPassThrough: () => null);

    // Assert
    expect(changed.pointerPassThrough, FiberPointerPassThrough.absorb);
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.pointerPassThrough, isNull);
  });

  test('merge of FiberActivationFacet takes pointerPassThrough from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(pointerPassThrough: () => FiberPointerPassThrough.absorb);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.pointerPassThrough, FiberPointerPassThrough.absorb);
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears triggerPhase alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(triggerPhase: () => FiberTriggerPhase.down);
    final cleared = first.copyWith(triggerPhase: () => null);

    // Assert
    expect(changed.triggerPhase, FiberTriggerPhase.down);
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.triggerPhase, isNull);
  });

  test('merge of FiberActivationFacet takes triggerPhase from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(triggerPhase: () => FiberTriggerPhase.down);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.triggerPhase, FiberTriggerPhase.down);
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears minTapInterval alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(minTapInterval: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(minTapInterval: () => null);

    // Assert
    expect(changed.minTapInterval, const Duration(milliseconds: 200));
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.minTapInterval, isNull);
  });

  test('merge of FiberActivationFacet takes minTapInterval from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(minTapInterval: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.minTapInterval, const Duration(milliseconds: 200));
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears allowedPointerKinds alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(allowedPointerKinds: () => const <FiberPointerKind>[FiberPointerKind.trackpad]);
    final cleared = first.copyWith(allowedPointerKinds: () => null);

    // Assert
    expect(changed.allowedPointerKinds, const <FiberPointerKind>[FiberPointerKind.trackpad]);
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.allowedPointerKinds, isNull);
  });

  test('merge of FiberActivationFacet takes allowedPointerKinds from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(
      allowedPointerKinds: () => const <FiberPointerKind>[FiberPointerKind.trackpad],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.allowedPointerKinds, const <FiberPointerKind>[FiberPointerKind.trackpad]);
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears touchSlop alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(touchSlop: () => 2);
    final cleared = first.copyWith(touchSlop: () => null);

    // Assert
    expect(changed.touchSlop, 2);
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.touchSlop, isNull);
  });

  test('merge of FiberActivationFacet takes touchSlop from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(touchSlop: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.touchSlop, 2);
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears isExclusiveTouch alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(isExclusiveTouch: () => false);
    final cleared = first.copyWith(isExclusiveTouch: () => null);

    // Assert
    expect(changed.isExclusiveTouch, false);
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.allowedInteraction, first.allowedInteraction);
    expect(cleared.isExclusiveTouch, isNull);
  });

  test('merge of FiberActivationFacet takes isExclusiveTouch from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(isExclusiveTouch: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isExclusiveTouch, false);
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.allowedInteraction, first.allowedInteraction);
  });

  test('copyWith of FiberActivationFacet sets and clears allowedInteraction alone', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final changed = first.copyWith(allowedInteraction: () => FiberAllowedInteraction.tapAndSlide);
    final cleared = first.copyWith(allowedInteraction: () => null);

    // Assert
    expect(changed.allowedInteraction, FiberAllowedInteraction.tapAndSlide);
    expect(changed.hitTestBehavior, first.hitTestBehavior);
    expect(changed.asyncPolicy, first.asyncPolicy);
    expect(changed.loadingDelay, first.loadingDelay);
    expect(changed.minLoadingDuration, first.minLoadingDuration);
    expect(changed.longPressDuration, first.longPressDuration);
    expect(changed.doubleTapTimeout, first.doubleTapTimeout);
    expect(changed.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(changed.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(changed.dragStartBehavior, first.dragStartBehavior);
    expect(changed.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(changed.pressDelay, first.pressDelay);
    expect(changed.repeatWhileHeld, first.repeatWhileHeld);
    expect(changed.pointerPassThrough, first.pointerPassThrough);
    expect(changed.triggerPhase, first.triggerPhase);
    expect(changed.minTapInterval, first.minTapInterval);
    expect(changed.allowedPointerKinds, first.allowedPointerKinds);
    expect(changed.touchSlop, first.touchSlop);
    expect(changed.isExclusiveTouch, first.isExclusiveTouch);
    expect(cleared.allowedInteraction, isNull);
  });

  test('merge of FiberActivationFacet takes allowedInteraction from the other when it sets it', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );
    final other = const FiberActivationFacet().copyWith(allowedInteraction: () => FiberAllowedInteraction.tapAndSlide);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.allowedInteraction, FiberAllowedInteraction.tapAndSlide);
    expect(merged.hitTestBehavior, first.hitTestBehavior);
    expect(merged.asyncPolicy, first.asyncPolicy);
    expect(merged.loadingDelay, first.loadingDelay);
    expect(merged.minLoadingDuration, first.minLoadingDuration);
    expect(merged.longPressDuration, first.longPressDuration);
    expect(merged.doubleTapTimeout, first.doubleTapTimeout);
    expect(merged.isDoubleTapWaited, first.isDoubleTapWaited);
    expect(merged.isPressCancelledOnDrag, first.isPressCancelledOnDrag);
    expect(merged.dragStartBehavior, first.dragStartBehavior);
    expect(merged.isExcludedFromSemantics, first.isExcludedFromSemantics);
    expect(merged.pressDelay, first.pressDelay);
    expect(merged.repeatWhileHeld, first.repeatWhileHeld);
    expect(merged.pointerPassThrough, first.pointerPassThrough);
    expect(merged.triggerPhase, first.triggerPhase);
    expect(merged.minTapInterval, first.minTapInterval);
    expect(merged.allowedPointerKinds, first.allowedPointerKinds);
    expect(merged.touchSlop, first.touchSlop);
    expect(merged.isExclusiveTouch, first.isExclusiveTouch);
  });

  test('merge of FiberActivationFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberActivationFacet(
      hitTestBehavior: HitTestBehavior.opaque,
      asyncPolicy: FiberAsyncPolicy.blockWhileRunning,
      loadingDelay: Duration(milliseconds: 100),
      minLoadingDuration: Duration(milliseconds: 100),
      longPressDuration: Duration(milliseconds: 100),
      doubleTapTimeout: Duration(milliseconds: 100),
      isDoubleTapWaited: true,
      isPressCancelledOnDrag: true,
      dragStartBehavior: DragStartBehavior.start,
      isExcludedFromSemantics: true,
      pressDelay: Duration(milliseconds: 100),
      repeatWhileHeld: FiberRepeatWhileHeld(delay: Duration(milliseconds: 1)),
      pointerPassThrough: FiberPointerPassThrough.none,
      triggerPhase: FiberTriggerPhase.up,
      minTapInterval: Duration(milliseconds: 100),
      allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch],
      touchSlop: 1,
      isExclusiveTouch: true,
      allowedInteraction: FiberAllowedInteraction.tap,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
