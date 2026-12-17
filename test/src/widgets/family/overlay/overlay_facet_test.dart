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
  test('two OverlayFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    const second = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const OverlayFacet(
        barrier: Barrier(blurSigma: 2),
        alignment: Alignment.topLeft,
        margin: EdgeInsets.all(2),
        isSafeAreaKept: false,
        isKeyboardAvoided: false,
        maxWidth: 2,
        maxHeight: 2,
        transition: OverlayTransition.none,
        motion: MotionSpec.timing(duration: Duration(milliseconds: 200)),
        autoDismissAfter: Duration(milliseconds: 200),
        isFocusTrapped: false,
        isFocusRestored: false,
        isDragDismissible: false,
        dismissThreshold: 2,
        isModal: false,
        backgroundInteractionUpTo: 2,
        backgroundEffect: BackgroundEffect.blur,
        compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.fullScreen),
        isPredictiveBack: false,
        maxVisible: 2,
        stackGap: 2,
        stackMode: ToastStack.expanded,
        dismissDirections: <DragDirection>[DragDirection.down],
        isTimerPausedOnHover: false,
        isTimerPausedOnFocus: false,
        isTimerOffWithScreenReader: false,
        isDismissedOnOutsideTap: false,
        isDismissedOnScroll: false,
        isClosedOnSelect: false,
        isHingeAvoided: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of OverlayFacet sets and clears barrier alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(barrier: () => const Barrier(blurSigma: 2));
    final cleared = first.copyWith(barrier: () => null);

    // Assert
    expect(changed.barrier, const Barrier(blurSigma: 2));
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.barrier, isNull);
  });

  test('merge of OverlayFacet takes barrier from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(barrier: () => const Barrier(blurSigma: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.barrier, const Barrier(blurSigma: 2));
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears alignment alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(alignment: () => Alignment.topLeft);
    final cleared = first.copyWith(alignment: () => null);

    // Assert
    expect(changed.alignment, Alignment.topLeft);
    expect(changed.barrier, first.barrier);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.alignment, isNull);
  });

  test('merge of OverlayFacet takes alignment from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(alignment: () => Alignment.topLeft);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.alignment, Alignment.topLeft);
    expect(merged.barrier, first.barrier);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears margin alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(margin: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(margin: () => null);

    // Assert
    expect(changed.margin, const EdgeInsets.all(2));
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.margin, isNull);
  });

  test('merge of OverlayFacet takes margin from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(margin: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.margin, const EdgeInsets.all(2));
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears isSafeAreaKept alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isSafeAreaKept: () => false);
    final cleared = first.copyWith(isSafeAreaKept: () => null);

    // Assert
    expect(changed.isSafeAreaKept, false);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.isSafeAreaKept, isNull);
  });

  test('merge of OverlayFacet takes isSafeAreaKept from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(isSafeAreaKept: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isSafeAreaKept, false);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears isKeyboardAvoided alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isKeyboardAvoided: () => false);
    final cleared = first.copyWith(isKeyboardAvoided: () => null);

    // Assert
    expect(changed.isKeyboardAvoided, false);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.isKeyboardAvoided, isNull);
  });

  test('merge of OverlayFacet takes isKeyboardAvoided from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(isKeyboardAvoided: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isKeyboardAvoided, false);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears maxWidth alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(maxWidth: () => 2);
    final cleared = first.copyWith(maxWidth: () => null);

    // Assert
    expect(changed.maxWidth, 2);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.maxWidth, isNull);
  });

  test('merge of OverlayFacet takes maxWidth from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(maxWidth: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.maxWidth, 2);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears maxHeight alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(maxHeight: () => 2);
    final cleared = first.copyWith(maxHeight: () => null);

    // Assert
    expect(changed.maxHeight, 2);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.maxHeight, isNull);
  });

  test('merge of OverlayFacet takes maxHeight from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(maxHeight: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.maxHeight, 2);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears transition alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(transition: () => OverlayTransition.none);
    final cleared = first.copyWith(transition: () => null);

    // Assert
    expect(changed.transition, OverlayTransition.none);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.transition, isNull);
  });

  test('merge of OverlayFacet takes transition from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(transition: () => OverlayTransition.none);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.transition, OverlayTransition.none);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears motion alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(motion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.motion, isNull);
  });

  test('merge of OverlayFacet takes motion from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(
      motion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.motion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears autoDismissAfter alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(autoDismissAfter: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(autoDismissAfter: () => null);

    // Assert
    expect(changed.autoDismissAfter, const Duration(milliseconds: 200));
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.autoDismissAfter, isNull);
  });

  test('merge of OverlayFacet takes autoDismissAfter from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(autoDismissAfter: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.autoDismissAfter, const Duration(milliseconds: 200));
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears isFocusTrapped alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isFocusTrapped: () => false);
    final cleared = first.copyWith(isFocusTrapped: () => null);

    // Assert
    expect(changed.isFocusTrapped, false);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.isFocusTrapped, isNull);
  });

  test('merge of OverlayFacet takes isFocusTrapped from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(isFocusTrapped: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isFocusTrapped, false);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears isFocusRestored alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isFocusRestored: () => false);
    final cleared = first.copyWith(isFocusRestored: () => null);

    // Assert
    expect(changed.isFocusRestored, false);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.isFocusRestored, isNull);
  });

  test('merge of OverlayFacet takes isFocusRestored from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(isFocusRestored: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isFocusRestored, false);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears isDragDismissible alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isDragDismissible: () => false);
    final cleared = first.copyWith(isDragDismissible: () => null);

    // Assert
    expect(changed.isDragDismissible, false);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.isDragDismissible, isNull);
  });

  test('merge of OverlayFacet takes isDragDismissible from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(isDragDismissible: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isDragDismissible, false);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears dismissThreshold alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(dismissThreshold: () => 2);
    final cleared = first.copyWith(dismissThreshold: () => null);

    // Assert
    expect(changed.dismissThreshold, 2);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.dismissThreshold, isNull);
  });

  test('merge of OverlayFacet takes dismissThreshold from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(dismissThreshold: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.dismissThreshold, 2);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears isModal alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isModal: () => false);
    final cleared = first.copyWith(isModal: () => null);

    // Assert
    expect(changed.isModal, false);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.isModal, isNull);
  });

  test('merge of OverlayFacet takes isModal from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(isModal: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isModal, false);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears backgroundInteractionUpTo alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(backgroundInteractionUpTo: () => 2);
    final cleared = first.copyWith(backgroundInteractionUpTo: () => null);

    // Assert
    expect(changed.backgroundInteractionUpTo, 2);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.backgroundInteractionUpTo, isNull);
  });

  test('merge of OverlayFacet takes backgroundInteractionUpTo from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(backgroundInteractionUpTo: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.backgroundInteractionUpTo, 2);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears backgroundEffect alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(backgroundEffect: () => BackgroundEffect.blur);
    final cleared = first.copyWith(backgroundEffect: () => null);

    // Assert
    expect(changed.backgroundEffect, BackgroundEffect.blur);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.backgroundEffect, isNull);
  });

  test('merge of OverlayFacet takes backgroundEffect from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(backgroundEffect: () => BackgroundEffect.blur);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.backgroundEffect, BackgroundEffect.blur);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears compactAdaptation alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(
      compactAdaptation: () => const Responsive<OverlayPresentation>.all(OverlayPresentation.fullScreen),
    );
    final cleared = first.copyWith(compactAdaptation: () => null);

    // Assert
    expect(changed.compactAdaptation, const Responsive<OverlayPresentation>.all(OverlayPresentation.fullScreen));
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.compactAdaptation, isNull);
  });

  test('merge of OverlayFacet takes compactAdaptation from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(
      compactAdaptation: () => const Responsive<OverlayPresentation>.all(OverlayPresentation.fullScreen),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.compactAdaptation, const Responsive<OverlayPresentation>.all(OverlayPresentation.fullScreen));
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears isPredictiveBack alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isPredictiveBack: () => false);
    final cleared = first.copyWith(isPredictiveBack: () => null);

    // Assert
    expect(changed.isPredictiveBack, false);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.isPredictiveBack, isNull);
  });

  test('merge of OverlayFacet takes isPredictiveBack from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(isPredictiveBack: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isPredictiveBack, false);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears maxVisible alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(maxVisible: () => 2);
    final cleared = first.copyWith(maxVisible: () => null);

    // Assert
    expect(changed.maxVisible, 2);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.maxVisible, isNull);
  });

  test('merge of OverlayFacet takes maxVisible from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(maxVisible: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.maxVisible, 2);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears stackGap alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(stackGap: () => 2);
    final cleared = first.copyWith(stackGap: () => null);

    // Assert
    expect(changed.stackGap, 2);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.stackGap, isNull);
  });

  test('merge of OverlayFacet takes stackGap from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(stackGap: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.stackGap, 2);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears stackMode alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(stackMode: () => ToastStack.expanded);
    final cleared = first.copyWith(stackMode: () => null);

    // Assert
    expect(changed.stackMode, ToastStack.expanded);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.stackMode, isNull);
  });

  test('merge of OverlayFacet takes stackMode from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(stackMode: () => ToastStack.expanded);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.stackMode, ToastStack.expanded);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears dismissDirections alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(dismissDirections: () => const <DragDirection>[DragDirection.down]);
    final cleared = first.copyWith(dismissDirections: () => null);

    // Assert
    expect(changed.dismissDirections, const <DragDirection>[DragDirection.down]);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.dismissDirections, isNull);
  });

  test('merge of OverlayFacet takes dismissDirections from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(dismissDirections: () => const <DragDirection>[DragDirection.down]);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.dismissDirections, const <DragDirection>[DragDirection.down]);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears isTimerPausedOnHover alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isTimerPausedOnHover: () => false);
    final cleared = first.copyWith(isTimerPausedOnHover: () => null);

    // Assert
    expect(changed.isTimerPausedOnHover, false);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.isTimerPausedOnHover, isNull);
  });

  test('merge of OverlayFacet takes isTimerPausedOnHover from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(isTimerPausedOnHover: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isTimerPausedOnHover, false);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears isTimerPausedOnFocus alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isTimerPausedOnFocus: () => false);
    final cleared = first.copyWith(isTimerPausedOnFocus: () => null);

    // Assert
    expect(changed.isTimerPausedOnFocus, false);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.isTimerPausedOnFocus, isNull);
  });

  test('merge of OverlayFacet takes isTimerPausedOnFocus from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(isTimerPausedOnFocus: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isTimerPausedOnFocus, false);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears isTimerOffWithScreenReader alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isTimerOffWithScreenReader: () => false);
    final cleared = first.copyWith(isTimerOffWithScreenReader: () => null);

    // Assert
    expect(changed.isTimerOffWithScreenReader, false);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.isTimerOffWithScreenReader, isNull);
  });

  test('merge of OverlayFacet takes isTimerOffWithScreenReader from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(isTimerOffWithScreenReader: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isTimerOffWithScreenReader, false);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears isDismissedOnOutsideTap alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isDismissedOnOutsideTap: () => false);
    final cleared = first.copyWith(isDismissedOnOutsideTap: () => null);

    // Assert
    expect(changed.isDismissedOnOutsideTap, false);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.isDismissedOnOutsideTap, isNull);
  });

  test('merge of OverlayFacet takes isDismissedOnOutsideTap from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(isDismissedOnOutsideTap: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isDismissedOnOutsideTap, false);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears isDismissedOnScroll alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isDismissedOnScroll: () => false);
    final cleared = first.copyWith(isDismissedOnScroll: () => null);

    // Assert
    expect(changed.isDismissedOnScroll, false);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.isDismissedOnScroll, isNull);
  });

  test('merge of OverlayFacet takes isDismissedOnScroll from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(isDismissedOnScroll: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isDismissedOnScroll, false);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears isClosedOnSelect alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isClosedOnSelect: () => false);
    final cleared = first.copyWith(isClosedOnSelect: () => null);

    // Assert
    expect(changed.isClosedOnSelect, false);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isHingeAvoided, first.isHingeAvoided);
    expect(cleared.isClosedOnSelect, isNull);
  });

  test('merge of OverlayFacet takes isClosedOnSelect from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(isClosedOnSelect: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isClosedOnSelect, false);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isHingeAvoided, first.isHingeAvoided);
  });

  test('copyWith of OverlayFacet sets and clears isHingeAvoided alone', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final changed = first.copyWith(isHingeAvoided: () => false);
    final cleared = first.copyWith(isHingeAvoided: () => null);

    // Assert
    expect(changed.isHingeAvoided, false);
    expect(changed.barrier, first.barrier);
    expect(changed.alignment, first.alignment);
    expect(changed.margin, first.margin);
    expect(changed.isSafeAreaKept, first.isSafeAreaKept);
    expect(changed.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(changed.maxWidth, first.maxWidth);
    expect(changed.maxHeight, first.maxHeight);
    expect(changed.transition, first.transition);
    expect(changed.motion, first.motion);
    expect(changed.autoDismissAfter, first.autoDismissAfter);
    expect(changed.isFocusTrapped, first.isFocusTrapped);
    expect(changed.isFocusRestored, first.isFocusRestored);
    expect(changed.isDragDismissible, first.isDragDismissible);
    expect(changed.dismissThreshold, first.dismissThreshold);
    expect(changed.isModal, first.isModal);
    expect(changed.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(changed.backgroundEffect, first.backgroundEffect);
    expect(changed.compactAdaptation, first.compactAdaptation);
    expect(changed.isPredictiveBack, first.isPredictiveBack);
    expect(changed.maxVisible, first.maxVisible);
    expect(changed.stackGap, first.stackGap);
    expect(changed.stackMode, first.stackMode);
    expect(changed.dismissDirections, first.dismissDirections);
    expect(changed.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(changed.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(changed.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(changed.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(changed.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(changed.isClosedOnSelect, first.isClosedOnSelect);
    expect(cleared.isHingeAvoided, isNull);
  });

  test('merge of OverlayFacet takes isHingeAvoided from the other when it sets it', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );
    final other = const OverlayFacet().copyWith(isHingeAvoided: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isHingeAvoided, false);
    expect(merged.barrier, first.barrier);
    expect(merged.alignment, first.alignment);
    expect(merged.margin, first.margin);
    expect(merged.isSafeAreaKept, first.isSafeAreaKept);
    expect(merged.isKeyboardAvoided, first.isKeyboardAvoided);
    expect(merged.maxWidth, first.maxWidth);
    expect(merged.maxHeight, first.maxHeight);
    expect(merged.transition, first.transition);
    expect(merged.motion, first.motion);
    expect(merged.autoDismissAfter, first.autoDismissAfter);
    expect(merged.isFocusTrapped, first.isFocusTrapped);
    expect(merged.isFocusRestored, first.isFocusRestored);
    expect(merged.isDragDismissible, first.isDragDismissible);
    expect(merged.dismissThreshold, first.dismissThreshold);
    expect(merged.isModal, first.isModal);
    expect(merged.backgroundInteractionUpTo, first.backgroundInteractionUpTo);
    expect(merged.backgroundEffect, first.backgroundEffect);
    expect(merged.compactAdaptation, first.compactAdaptation);
    expect(merged.isPredictiveBack, first.isPredictiveBack);
    expect(merged.maxVisible, first.maxVisible);
    expect(merged.stackGap, first.stackGap);
    expect(merged.stackMode, first.stackMode);
    expect(merged.dismissDirections, first.dismissDirections);
    expect(merged.isTimerPausedOnHover, first.isTimerPausedOnHover);
    expect(merged.isTimerPausedOnFocus, first.isTimerPausedOnFocus);
    expect(merged.isTimerOffWithScreenReader, first.isTimerOffWithScreenReader);
    expect(merged.isDismissedOnOutsideTap, first.isDismissedOnOutsideTap);
    expect(merged.isDismissedOnScroll, first.isDismissedOnScroll);
    expect(merged.isClosedOnSelect, first.isClosedOnSelect);
  });

  test('merge of OverlayFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = OverlayFacet(
      barrier: Barrier(blurSigma: 1),
      alignment: Alignment.center,
      margin: EdgeInsets.all(1),
      isSafeAreaKept: true,
      isKeyboardAvoided: true,
      maxWidth: 1,
      maxHeight: 1,
      transition: OverlayTransition.fade,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      autoDismissAfter: Duration(milliseconds: 100),
      isFocusTrapped: true,
      isFocusRestored: true,
      isDragDismissible: true,
      dismissThreshold: 1,
      isModal: true,
      backgroundInteractionUpTo: 1,
      backgroundEffect: BackgroundEffect.none,
      compactAdaptation: Responsive<OverlayPresentation>.all(OverlayPresentation.popover),
      isPredictiveBack: true,
      maxVisible: 1,
      stackGap: 1,
      stackMode: ToastStack.stacked,
      dismissDirections: <DragDirection>[DragDirection.start],
      isTimerPausedOnHover: true,
      isTimerPausedOnFocus: true,
      isTimerOffWithScreenReader: true,
      isDismissedOnOutsideTap: true,
      isDismissedOnScroll: true,
      isClosedOnSelect: true,
      isHingeAvoided: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
