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

import 'package:fiber_app/src/widgets/style/context/fiber_pointer_kind.dart';
import 'package:fiber_app/src/widgets/style/interaction/activation/fiber_allowed_interaction.dart';
import 'package:fiber_app/src/widgets/style/interaction/activation/fiber_async_policy.dart';
import 'package:fiber_app/src/widgets/style/interaction/activation/fiber_pointer_pass_through.dart';
import 'package:fiber_app/src/widgets/style/interaction/activation/fiber_repeat_while_held.dart';
import 'package:fiber_app/src/widgets/style/interaction/activation/fiber_trigger_phase.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

/// How a widget turns touches into actions: what it answers, when, how often, and what it does while its
/// action runs.
///
/// ```dart
/// FiberActivationFacet(asyncPolicy: FiberAsyncPolicy.blockWhileRunning, loadingDelay: Theme.durations.fastest);
/// ```
final class FiberActivationFacet with Parity {
  /// Whether the empty parts of the widget answer touches.
  final HitTestBehavior? hitTestBehavior;

  /// What the widget does with a tap while its action runs.
  final FiberAsyncPolicy? asyncPolicy;

  /// How long the action runs before the loader shows, so that a quick action shows none.
  final Duration? loadingDelay;

  /// How long the loader shows at least, so that it does not flash.
  final Duration? minLoadingDuration;

  /// How long a press lasts before it is a long press.
  final Duration? longPressDuration;

  /// How soon the second tap of a double tap must come.
  final Duration? doubleTapTimeout;

  /// Whether a tap waits to see if a second one follows before it runs.
  final bool? isDoubleTapWaited;

  /// Whether a press is dropped when the finger drags away.
  final bool? isPressCancelledOnDrag;

  /// Whether a drag starts where the finger went down, or where it began to move.
  final DragStartBehavior? dragStartBehavior;

  /// Whether a screen reader leaves out the actions of the widget.
  final bool? isExcludedFromSemantics;

  /// How long a press waits before it shows, so that a scroll that starts on the widget shows nothing.
  final Duration? pressDelay;

  /// How the action runs again and again while the widget is held.
  final FiberRepeatWhileHeld? repeatWhileHeld;

  /// What the widget does with a touch it does not use.
  final FiberPointerPassThrough? pointerPassThrough;

  /// Whether the action runs as the finger goes down or as it lifts.
  final FiberTriggerPhase? triggerPhase;

  /// The least time between two runs of the action, so that a double tap does not send a form twice.
  final Duration? minTapInterval;

  /// What the widget answers: fingers, a mouse, a pen, a trackpad; all of them when null.
  final List<FiberPointerKind>? allowedPointerKinds;

  /// How far a finger moves before a press becomes a drag.
  final double? touchSlop;

  /// Whether the widget keeps other widgets from answering while it is pressed.
  final bool? isExclusiveTouch;

  /// How a slider may be moved.
  final FiberAllowedInteraction? allowedInteraction;

  /// Each value left unset unless given.
  const FiberActivationFacet({
    this.hitTestBehavior,
    this.asyncPolicy,
    this.loadingDelay,
    this.minLoadingDuration,
    this.longPressDuration,
    this.doubleTapTimeout,
    this.isDoubleTapWaited,
    this.isPressCancelledOnDrag,
    this.dragStartBehavior,
    this.isExcludedFromSemantics,
    this.pressDelay,
    this.repeatWhileHeld,
    this.pointerPassThrough,
    this.triggerPhase,
    this.minTapInterval,
    this.allowedPointerKinds,
    this.touchSlop,
    this.isExclusiveTouch,
    this.allowedInteraction,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  FiberActivationFacet copyWith({
    HitTestBehavior? Function()? hitTestBehavior,
    FiberAsyncPolicy? Function()? asyncPolicy,
    Duration? Function()? loadingDelay,
    Duration? Function()? minLoadingDuration,
    Duration? Function()? longPressDuration,
    Duration? Function()? doubleTapTimeout,
    bool? Function()? isDoubleTapWaited,
    bool? Function()? isPressCancelledOnDrag,
    DragStartBehavior? Function()? dragStartBehavior,
    bool? Function()? isExcludedFromSemantics,
    Duration? Function()? pressDelay,
    FiberRepeatWhileHeld? Function()? repeatWhileHeld,
    FiberPointerPassThrough? Function()? pointerPassThrough,
    FiberTriggerPhase? Function()? triggerPhase,
    Duration? Function()? minTapInterval,
    List<FiberPointerKind>? Function()? allowedPointerKinds,
    double? Function()? touchSlop,
    bool? Function()? isExclusiveTouch,
    FiberAllowedInteraction? Function()? allowedInteraction,
  }) => FiberActivationFacet(
    hitTestBehavior: hitTestBehavior == null ? this.hitTestBehavior : hitTestBehavior(),
    asyncPolicy: asyncPolicy == null ? this.asyncPolicy : asyncPolicy(),
    loadingDelay: loadingDelay == null ? this.loadingDelay : loadingDelay(),
    minLoadingDuration: minLoadingDuration == null ? this.minLoadingDuration : minLoadingDuration(),
    longPressDuration: longPressDuration == null ? this.longPressDuration : longPressDuration(),
    doubleTapTimeout: doubleTapTimeout == null ? this.doubleTapTimeout : doubleTapTimeout(),
    isDoubleTapWaited: isDoubleTapWaited == null ? this.isDoubleTapWaited : isDoubleTapWaited(),
    isPressCancelledOnDrag: isPressCancelledOnDrag == null ? this.isPressCancelledOnDrag : isPressCancelledOnDrag(),
    dragStartBehavior: dragStartBehavior == null ? this.dragStartBehavior : dragStartBehavior(),
    isExcludedFromSemantics: isExcludedFromSemantics == null ? this.isExcludedFromSemantics : isExcludedFromSemantics(),
    pressDelay: pressDelay == null ? this.pressDelay : pressDelay(),
    repeatWhileHeld: repeatWhileHeld == null ? this.repeatWhileHeld : repeatWhileHeld(),
    pointerPassThrough: pointerPassThrough == null ? this.pointerPassThrough : pointerPassThrough(),
    triggerPhase: triggerPhase == null ? this.triggerPhase : triggerPhase(),
    minTapInterval: minTapInterval == null ? this.minTapInterval : minTapInterval(),
    allowedPointerKinds: allowedPointerKinds == null ? this.allowedPointerKinds : allowedPointerKinds(),
    touchSlop: touchSlop == null ? this.touchSlop : touchSlop(),
    isExclusiveTouch: isExclusiveTouch == null ? this.isExclusiveTouch : isExclusiveTouch(),
    allowedInteraction: allowedInteraction == null ? this.allowedInteraction : allowedInteraction(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberActivationFacet merge(FiberActivationFacet? other) => other == null
      ? this
      : FiberActivationFacet(
          hitTestBehavior: other.hitTestBehavior ?? hitTestBehavior,
          asyncPolicy: other.asyncPolicy ?? asyncPolicy,
          loadingDelay: other.loadingDelay ?? loadingDelay,
          minLoadingDuration: other.minLoadingDuration ?? minLoadingDuration,
          longPressDuration: other.longPressDuration ?? longPressDuration,
          doubleTapTimeout: other.doubleTapTimeout ?? doubleTapTimeout,
          isDoubleTapWaited: other.isDoubleTapWaited ?? isDoubleTapWaited,
          isPressCancelledOnDrag: other.isPressCancelledOnDrag ?? isPressCancelledOnDrag,
          dragStartBehavior: other.dragStartBehavior ?? dragStartBehavior,
          isExcludedFromSemantics: other.isExcludedFromSemantics ?? isExcludedFromSemantics,
          pressDelay: other.pressDelay ?? pressDelay,
          repeatWhileHeld: other.repeatWhileHeld ?? repeatWhileHeld,
          pointerPassThrough: other.pointerPassThrough ?? pointerPassThrough,
          triggerPhase: other.triggerPhase ?? triggerPhase,
          minTapInterval: other.minTapInterval ?? minTapInterval,
          allowedPointerKinds: other.allowedPointerKinds ?? allowedPointerKinds,
          touchSlop: other.touchSlop ?? touchSlop,
          isExclusiveTouch: other.isExclusiveTouch ?? isExclusiveTouch,
          allowedInteraction: other.allowedInteraction ?? allowedInteraction,
        );

  @override
  void props(ParityProps props) => props
    ..value('hitTestBehavior', hitTestBehavior)
    ..value('asyncPolicy', asyncPolicy)
    ..value('loadingDelay', loadingDelay)
    ..value('minLoadingDuration', minLoadingDuration)
    ..value('longPressDuration', longPressDuration)
    ..value('doubleTapTimeout', doubleTapTimeout)
    ..value('isDoubleTapWaited', isDoubleTapWaited)
    ..value('isPressCancelledOnDrag', isPressCancelledOnDrag)
    ..value('dragStartBehavior', dragStartBehavior)
    ..value('isExcludedFromSemantics', isExcludedFromSemantics)
    ..value('pressDelay', pressDelay)
    ..value('repeatWhileHeld', repeatWhileHeld)
    ..value('pointerPassThrough', pointerPassThrough)
    ..value('triggerPhase', triggerPhase)
    ..value('minTapInterval', minTapInterval)
    ..value('allowedPointerKinds', allowedPointerKinds)
    ..value('touchSlop', touchSlop)
    ..value('isExclusiveTouch', isExclusiveTouch)
    ..value('allowedInteraction', allowedInteraction);
}
