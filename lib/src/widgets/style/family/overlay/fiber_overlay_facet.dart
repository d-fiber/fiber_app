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

import 'package:fiber_app/src/widgets/style/context/fiber_responsive.dart';
import 'package:fiber_app/src/widgets/style/family/overlay/fiber_background_effect.dart';
import 'package:fiber_app/src/widgets/style/family/overlay/fiber_overlay_presentation.dart';
import 'package:fiber_app/src/widgets/style/family/overlay/fiber_overlay_transition.dart';
import 'package:fiber_app/src/widgets/style/family/overlay/fiber_toast_stack.dart';
import 'package:fiber_app/src/widgets/style/values/geometry/fiber_drag_direction.dart';
import 'package:fiber_app/src/widgets/style/values/motion/fiber_motion_spec.dart';
import 'package:fiber_app/src/widgets/style/values/presentation/fiber_barrier.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// How an overlay shows: a dialog, a menu, a toast or a sheet, its veil, its place, its motion and how it
/// closes.
///
/// ```dart
/// FiberOverlayFacet(barrier: FiberBarrier(fill: FiberFill.color(scrim), isDismissible: true), transition: FiberOverlayTransition.fadeScale);
/// ```
final class FiberOverlayFacet with Parity {
  /// The veil laid over the page.
  final FiberBarrier? barrier;

  /// Where the overlay sits on the screen.
  final AlignmentGeometry? alignment;

  /// The space the overlay keeps from the edges of the screen.
  final EdgeInsetsGeometry? margin;

  /// Whether the overlay keeps clear of the notch and the bars.
  final bool? isSafeAreaKept;

  /// Whether the overlay rises above the keyboard.
  final bool? isKeyboardAvoided;

  /// The widest the overlay gets.
  final double? maxWidth;

  /// The highest the overlay gets.
  final double? maxHeight;

  /// How the overlay comes and goes.
  final FiberOverlayTransition? transition;

  /// The timing of the transition.
  final FiberMotionSpec? motion;

  /// How long the overlay stays before it closes by itself, as a toast.
  final Duration? autoDismissAfter;

  /// Whether the keyboard focus stays inside the overlay.
  final bool? isFocusTrapped;

  /// Whether the focus goes back where it was once the overlay closes.
  final bool? isFocusRestored;

  /// Whether a drag closes the overlay.
  final bool? isDragDismissible;

  /// How far the overlay is dragged before it closes, from 0 to 1.
  final double? dismissThreshold;

  /// Whether the page behind stops answering while the overlay shows.
  final bool? isModal;

  /// The height of a sheet, from 0 to 1, up to which the page behind keeps answering.
  final double? backgroundInteractionUpTo;

  /// What happens to the page behind.
  final FiberBackgroundEffect? backgroundEffect;

  /// How the overlay shows, per width, such as a popover that becomes a sheet on a phone.
  final FiberResponsive<FiberOverlayPresentation>? compactAdaptation;

  /// Whether the overlay follows the back gesture of Android as it is made.
  final bool? isPredictiveBack;

  /// The most toasts shown at once.
  final int? maxVisible;

  /// The space between two toasts.
  final double? stackGap;

  /// How several toasts are laid out.
  final FiberToastStack? stackMode;

  /// The directions a drag closes the overlay in.
  final List<FiberDragDirection>? dismissDirections;

  /// Whether the time before the overlay closes stops while the mouse is over it.
  final bool? isTimerPausedOnHover;

  /// Whether the time before the overlay closes stops while it has the focus.
  final bool? isTimerPausedOnFocus;

  /// Whether the overlay stays until it is closed while a screen reader runs.
  final bool? isTimerOffWithScreenReader;

  /// Whether a tap outside the overlay closes it, even with no veil.
  final bool? isDismissedOnOutsideTap;

  /// Whether a scroll of the page closes the overlay.
  final bool? isDismissedOnScroll;

  /// Whether picking an item of a menu closes it.
  final bool? isClosedOnSelect;

  /// Whether the overlay keeps clear of the hinge of a foldable.
  final bool? isHingeAvoided;

  /// Each value left unset unless given.
  const FiberOverlayFacet({
    this.barrier,
    this.alignment,
    this.margin,
    this.isSafeAreaKept,
    this.isKeyboardAvoided,
    this.maxWidth,
    this.maxHeight,
    this.transition,
    this.motion,
    this.autoDismissAfter,
    this.isFocusTrapped,
    this.isFocusRestored,
    this.isDragDismissible,
    this.dismissThreshold,
    this.isModal,
    this.backgroundInteractionUpTo,
    this.backgroundEffect,
    this.compactAdaptation,
    this.isPredictiveBack,
    this.maxVisible,
    this.stackGap,
    this.stackMode,
    this.dismissDirections,
    this.isTimerPausedOnHover,
    this.isTimerPausedOnFocus,
    this.isTimerOffWithScreenReader,
    this.isDismissedOnOutsideTap,
    this.isDismissedOnScroll,
    this.isClosedOnSelect,
    this.isHingeAvoided,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  FiberOverlayFacet copyWith({
    FiberBarrier? Function()? barrier,
    AlignmentGeometry? Function()? alignment,
    EdgeInsetsGeometry? Function()? margin,
    bool? Function()? isSafeAreaKept,
    bool? Function()? isKeyboardAvoided,
    double? Function()? maxWidth,
    double? Function()? maxHeight,
    FiberOverlayTransition? Function()? transition,
    FiberMotionSpec? Function()? motion,
    Duration? Function()? autoDismissAfter,
    bool? Function()? isFocusTrapped,
    bool? Function()? isFocusRestored,
    bool? Function()? isDragDismissible,
    double? Function()? dismissThreshold,
    bool? Function()? isModal,
    double? Function()? backgroundInteractionUpTo,
    FiberBackgroundEffect? Function()? backgroundEffect,
    FiberResponsive<FiberOverlayPresentation>? Function()? compactAdaptation,
    bool? Function()? isPredictiveBack,
    int? Function()? maxVisible,
    double? Function()? stackGap,
    FiberToastStack? Function()? stackMode,
    List<FiberDragDirection>? Function()? dismissDirections,
    bool? Function()? isTimerPausedOnHover,
    bool? Function()? isTimerPausedOnFocus,
    bool? Function()? isTimerOffWithScreenReader,
    bool? Function()? isDismissedOnOutsideTap,
    bool? Function()? isDismissedOnScroll,
    bool? Function()? isClosedOnSelect,
    bool? Function()? isHingeAvoided,
  }) => FiberOverlayFacet(
    barrier: barrier == null ? this.barrier : barrier(),
    alignment: alignment == null ? this.alignment : alignment(),
    margin: margin == null ? this.margin : margin(),
    isSafeAreaKept: isSafeAreaKept == null ? this.isSafeAreaKept : isSafeAreaKept(),
    isKeyboardAvoided: isKeyboardAvoided == null ? this.isKeyboardAvoided : isKeyboardAvoided(),
    maxWidth: maxWidth == null ? this.maxWidth : maxWidth(),
    maxHeight: maxHeight == null ? this.maxHeight : maxHeight(),
    transition: transition == null ? this.transition : transition(),
    motion: motion == null ? this.motion : motion(),
    autoDismissAfter: autoDismissAfter == null ? this.autoDismissAfter : autoDismissAfter(),
    isFocusTrapped: isFocusTrapped == null ? this.isFocusTrapped : isFocusTrapped(),
    isFocusRestored: isFocusRestored == null ? this.isFocusRestored : isFocusRestored(),
    isDragDismissible: isDragDismissible == null ? this.isDragDismissible : isDragDismissible(),
    dismissThreshold: dismissThreshold == null ? this.dismissThreshold : dismissThreshold(),
    isModal: isModal == null ? this.isModal : isModal(),
    backgroundInteractionUpTo: backgroundInteractionUpTo == null
        ? this.backgroundInteractionUpTo
        : backgroundInteractionUpTo(),
    backgroundEffect: backgroundEffect == null ? this.backgroundEffect : backgroundEffect(),
    compactAdaptation: compactAdaptation == null ? this.compactAdaptation : compactAdaptation(),
    isPredictiveBack: isPredictiveBack == null ? this.isPredictiveBack : isPredictiveBack(),
    maxVisible: maxVisible == null ? this.maxVisible : maxVisible(),
    stackGap: stackGap == null ? this.stackGap : stackGap(),
    stackMode: stackMode == null ? this.stackMode : stackMode(),
    dismissDirections: dismissDirections == null ? this.dismissDirections : dismissDirections(),
    isTimerPausedOnHover: isTimerPausedOnHover == null ? this.isTimerPausedOnHover : isTimerPausedOnHover(),
    isTimerPausedOnFocus: isTimerPausedOnFocus == null ? this.isTimerPausedOnFocus : isTimerPausedOnFocus(),
    isTimerOffWithScreenReader: isTimerOffWithScreenReader == null
        ? this.isTimerOffWithScreenReader
        : isTimerOffWithScreenReader(),
    isDismissedOnOutsideTap: isDismissedOnOutsideTap == null ? this.isDismissedOnOutsideTap : isDismissedOnOutsideTap(),
    isDismissedOnScroll: isDismissedOnScroll == null ? this.isDismissedOnScroll : isDismissedOnScroll(),
    isClosedOnSelect: isClosedOnSelect == null ? this.isClosedOnSelect : isClosedOnSelect(),
    isHingeAvoided: isHingeAvoided == null ? this.isHingeAvoided : isHingeAvoided(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberOverlayFacet merge(FiberOverlayFacet? other) => other == null
      ? this
      : FiberOverlayFacet(
          barrier: other.barrier ?? barrier,
          alignment: other.alignment ?? alignment,
          margin: other.margin ?? margin,
          isSafeAreaKept: other.isSafeAreaKept ?? isSafeAreaKept,
          isKeyboardAvoided: other.isKeyboardAvoided ?? isKeyboardAvoided,
          maxWidth: other.maxWidth ?? maxWidth,
          maxHeight: other.maxHeight ?? maxHeight,
          transition: other.transition ?? transition,
          motion: other.motion ?? motion,
          autoDismissAfter: other.autoDismissAfter ?? autoDismissAfter,
          isFocusTrapped: other.isFocusTrapped ?? isFocusTrapped,
          isFocusRestored: other.isFocusRestored ?? isFocusRestored,
          isDragDismissible: other.isDragDismissible ?? isDragDismissible,
          dismissThreshold: other.dismissThreshold ?? dismissThreshold,
          isModal: other.isModal ?? isModal,
          backgroundInteractionUpTo: other.backgroundInteractionUpTo ?? backgroundInteractionUpTo,
          backgroundEffect: other.backgroundEffect ?? backgroundEffect,
          compactAdaptation: other.compactAdaptation ?? compactAdaptation,
          isPredictiveBack: other.isPredictiveBack ?? isPredictiveBack,
          maxVisible: other.maxVisible ?? maxVisible,
          stackGap: other.stackGap ?? stackGap,
          stackMode: other.stackMode ?? stackMode,
          dismissDirections: other.dismissDirections ?? dismissDirections,
          isTimerPausedOnHover: other.isTimerPausedOnHover ?? isTimerPausedOnHover,
          isTimerPausedOnFocus: other.isTimerPausedOnFocus ?? isTimerPausedOnFocus,
          isTimerOffWithScreenReader: other.isTimerOffWithScreenReader ?? isTimerOffWithScreenReader,
          isDismissedOnOutsideTap: other.isDismissedOnOutsideTap ?? isDismissedOnOutsideTap,
          isDismissedOnScroll: other.isDismissedOnScroll ?? isDismissedOnScroll,
          isClosedOnSelect: other.isClosedOnSelect ?? isClosedOnSelect,
          isHingeAvoided: other.isHingeAvoided ?? isHingeAvoided,
        );

  @override
  void props(ParityProps props) => props
    ..value('barrier', barrier)
    ..value('alignment', alignment)
    ..value('margin', margin)
    ..value('isSafeAreaKept', isSafeAreaKept)
    ..value('isKeyboardAvoided', isKeyboardAvoided)
    ..value('maxWidth', maxWidth)
    ..value('maxHeight', maxHeight)
    ..value('transition', transition)
    ..value('motion', motion)
    ..value('autoDismissAfter', autoDismissAfter)
    ..value('isFocusTrapped', isFocusTrapped)
    ..value('isFocusRestored', isFocusRestored)
    ..value('isDragDismissible', isDragDismissible)
    ..value('dismissThreshold', dismissThreshold)
    ..value('isModal', isModal)
    ..value('backgroundInteractionUpTo', backgroundInteractionUpTo)
    ..value('backgroundEffect', backgroundEffect)
    ..value('compactAdaptation', compactAdaptation)
    ..value('isPredictiveBack', isPredictiveBack)
    ..value('maxVisible', maxVisible)
    ..value('stackGap', stackGap)
    ..value('stackMode', stackMode)
    ..value('dismissDirections', dismissDirections)
    ..value('isTimerPausedOnHover', isTimerPausedOnHover)
    ..value('isTimerPausedOnFocus', isTimerPausedOnFocus)
    ..value('isTimerOffWithScreenReader', isTimerOffWithScreenReader)
    ..value('isDismissedOnOutsideTap', isDismissedOnOutsideTap)
    ..value('isDismissedOnScroll', isDismissedOnScroll)
    ..value('isClosedOnSelect', isClosedOnSelect)
    ..value('isHingeAvoided', isHingeAvoided);
}
