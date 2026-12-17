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
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberScrollFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    const second = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberScrollFacet(
        physics: FiberScrollPhysics.paged,
        scrollbar: FiberScrollbarStyle(thickness: 2),
        overscroll: FiberOverscroll.none,
        overscrollColor: Color(0xFF000002),
        contentPadding: EdgeInsets.all(2),
        keyboardDismiss: FiberKeyboardDismiss.onDrag,
        clip: Clip.antiAlias,
        snap: FiberScrollSnap.page,
        viewportFraction: 2,
        isPaddedAtEnds: false,
        isTopTapScrolling: false,
        snapAlign: FiberSnapAlign.end,
        isSnapStopped: false,
        snapPadding: EdgeInsets.all(2),
        isChainingPrevented: false,
        isGutterReserved: false,
        edgeFade: FiberEdgeFade(size: 2),
        programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        dragDevices: <FiberPointerKind>[FiberPointerKind.trackpad],
        decelerationRate: FiberDecelerationRate.fast,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberScrollFacet sets and clears physics alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(physics: () => FiberScrollPhysics.paged);
    final cleared = first.copyWith(physics: () => null);

    // Assert
    expect(changed.physics, FiberScrollPhysics.paged);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.physics, isNull);
  });

  test('merge of FiberScrollFacet takes physics from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(physics: () => FiberScrollPhysics.paged);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.physics, FiberScrollPhysics.paged);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears scrollbar alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(scrollbar: () => const FiberScrollbarStyle(thickness: 2));
    final cleared = first.copyWith(scrollbar: () => null);

    // Assert
    expect(changed.scrollbar, const FiberScrollbarStyle(thickness: 2));
    expect(changed.physics, first.physics);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.scrollbar, isNull);
  });

  test('merge of FiberScrollFacet takes scrollbar from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(scrollbar: () => const FiberScrollbarStyle(thickness: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.scrollbar, const FiberScrollbarStyle(thickness: 2));
    expect(merged.physics, first.physics);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears overscroll alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(overscroll: () => FiberOverscroll.none);
    final cleared = first.copyWith(overscroll: () => null);

    // Assert
    expect(changed.overscroll, FiberOverscroll.none);
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.overscroll, isNull);
  });

  test('merge of FiberScrollFacet takes overscroll from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(overscroll: () => FiberOverscroll.none);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.overscroll, FiberOverscroll.none);
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears overscrollColor alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(overscrollColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(overscrollColor: () => null);

    // Assert
    expect(changed.overscrollColor, const Color(0xFF000002));
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.overscrollColor, isNull);
  });

  test('merge of FiberScrollFacet takes overscrollColor from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(overscrollColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.overscrollColor, const Color(0xFF000002));
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears contentPadding alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(contentPadding: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(contentPadding: () => null);

    // Assert
    expect(changed.contentPadding, const EdgeInsets.all(2));
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.contentPadding, isNull);
  });

  test('merge of FiberScrollFacet takes contentPadding from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(contentPadding: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.contentPadding, const EdgeInsets.all(2));
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears keyboardDismiss alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(keyboardDismiss: () => FiberKeyboardDismiss.onDrag);
    final cleared = first.copyWith(keyboardDismiss: () => null);

    // Assert
    expect(changed.keyboardDismiss, FiberKeyboardDismiss.onDrag);
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.keyboardDismiss, isNull);
  });

  test('merge of FiberScrollFacet takes keyboardDismiss from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(keyboardDismiss: () => FiberKeyboardDismiss.onDrag);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.keyboardDismiss, FiberKeyboardDismiss.onDrag);
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears clip alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(clip: () => Clip.antiAlias);
    final cleared = first.copyWith(clip: () => null);

    // Assert
    expect(changed.clip, Clip.antiAlias);
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.clip, isNull);
  });

  test('merge of FiberScrollFacet takes clip from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(clip: () => Clip.antiAlias);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.clip, Clip.antiAlias);
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears snap alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(snap: () => FiberScrollSnap.page);
    final cleared = first.copyWith(snap: () => null);

    // Assert
    expect(changed.snap, FiberScrollSnap.page);
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.snap, isNull);
  });

  test('merge of FiberScrollFacet takes snap from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(snap: () => FiberScrollSnap.page);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.snap, FiberScrollSnap.page);
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears viewportFraction alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(viewportFraction: () => 2);
    final cleared = first.copyWith(viewportFraction: () => null);

    // Assert
    expect(changed.viewportFraction, 2);
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.viewportFraction, isNull);
  });

  test('merge of FiberScrollFacet takes viewportFraction from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(viewportFraction: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.viewportFraction, 2);
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears isPaddedAtEnds alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(isPaddedAtEnds: () => false);
    final cleared = first.copyWith(isPaddedAtEnds: () => null);

    // Assert
    expect(changed.isPaddedAtEnds, false);
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.isPaddedAtEnds, isNull);
  });

  test('merge of FiberScrollFacet takes isPaddedAtEnds from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(isPaddedAtEnds: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isPaddedAtEnds, false);
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears isTopTapScrolling alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(isTopTapScrolling: () => false);
    final cleared = first.copyWith(isTopTapScrolling: () => null);

    // Assert
    expect(changed.isTopTapScrolling, false);
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.isTopTapScrolling, isNull);
  });

  test('merge of FiberScrollFacet takes isTopTapScrolling from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(isTopTapScrolling: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isTopTapScrolling, false);
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears snapAlign alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(snapAlign: () => FiberSnapAlign.end);
    final cleared = first.copyWith(snapAlign: () => null);

    // Assert
    expect(changed.snapAlign, FiberSnapAlign.end);
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.snapAlign, isNull);
  });

  test('merge of FiberScrollFacet takes snapAlign from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(snapAlign: () => FiberSnapAlign.end);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.snapAlign, FiberSnapAlign.end);
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears isSnapStopped alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(isSnapStopped: () => false);
    final cleared = first.copyWith(isSnapStopped: () => null);

    // Assert
    expect(changed.isSnapStopped, false);
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.isSnapStopped, isNull);
  });

  test('merge of FiberScrollFacet takes isSnapStopped from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(isSnapStopped: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isSnapStopped, false);
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears snapPadding alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(snapPadding: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(snapPadding: () => null);

    // Assert
    expect(changed.snapPadding, const EdgeInsets.all(2));
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.snapPadding, isNull);
  });

  test('merge of FiberScrollFacet takes snapPadding from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(snapPadding: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.snapPadding, const EdgeInsets.all(2));
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears isChainingPrevented alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(isChainingPrevented: () => false);
    final cleared = first.copyWith(isChainingPrevented: () => null);

    // Assert
    expect(changed.isChainingPrevented, false);
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.isChainingPrevented, isNull);
  });

  test('merge of FiberScrollFacet takes isChainingPrevented from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(isChainingPrevented: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isChainingPrevented, false);
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears isGutterReserved alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(isGutterReserved: () => false);
    final cleared = first.copyWith(isGutterReserved: () => null);

    // Assert
    expect(changed.isGutterReserved, false);
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.isGutterReserved, isNull);
  });

  test('merge of FiberScrollFacet takes isGutterReserved from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(isGutterReserved: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isGutterReserved, false);
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears edgeFade alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(edgeFade: () => const FiberEdgeFade(size: 2));
    final cleared = first.copyWith(edgeFade: () => null);

    // Assert
    expect(changed.edgeFade, const FiberEdgeFade(size: 2));
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.edgeFade, isNull);
  });

  test('merge of FiberScrollFacet takes edgeFade from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(edgeFade: () => const FiberEdgeFade(size: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.edgeFade, const FiberEdgeFade(size: 2));
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears programmaticMotion alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(
      programmaticMotion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );
    final cleared = first.copyWith(programmaticMotion: () => null);

    // Assert
    expect(changed.programmaticMotion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.dragDevices, first.dragDevices);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.programmaticMotion, isNull);
  });

  test('merge of FiberScrollFacet takes programmaticMotion from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(
      programmaticMotion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.programmaticMotion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.dragDevices, first.dragDevices);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears dragDevices alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(dragDevices: () => const <FiberPointerKind>[FiberPointerKind.trackpad]);
    final cleared = first.copyWith(dragDevices: () => null);

    // Assert
    expect(changed.dragDevices, const <FiberPointerKind>[FiberPointerKind.trackpad]);
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.decelerationRate, first.decelerationRate);
    expect(cleared.dragDevices, isNull);
  });

  test('merge of FiberScrollFacet takes dragDevices from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(
      dragDevices: () => const <FiberPointerKind>[FiberPointerKind.trackpad],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.dragDevices, const <FiberPointerKind>[FiberPointerKind.trackpad]);
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.decelerationRate, first.decelerationRate);
  });

  test('copyWith of FiberScrollFacet sets and clears decelerationRate alone', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final changed = first.copyWith(decelerationRate: () => FiberDecelerationRate.fast);
    final cleared = first.copyWith(decelerationRate: () => null);

    // Assert
    expect(changed.decelerationRate, FiberDecelerationRate.fast);
    expect(changed.physics, first.physics);
    expect(changed.scrollbar, first.scrollbar);
    expect(changed.overscroll, first.overscroll);
    expect(changed.overscrollColor, first.overscrollColor);
    expect(changed.contentPadding, first.contentPadding);
    expect(changed.keyboardDismiss, first.keyboardDismiss);
    expect(changed.clip, first.clip);
    expect(changed.snap, first.snap);
    expect(changed.viewportFraction, first.viewportFraction);
    expect(changed.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(changed.isTopTapScrolling, first.isTopTapScrolling);
    expect(changed.snapAlign, first.snapAlign);
    expect(changed.isSnapStopped, first.isSnapStopped);
    expect(changed.snapPadding, first.snapPadding);
    expect(changed.isChainingPrevented, first.isChainingPrevented);
    expect(changed.isGutterReserved, first.isGutterReserved);
    expect(changed.edgeFade, first.edgeFade);
    expect(changed.programmaticMotion, first.programmaticMotion);
    expect(changed.dragDevices, first.dragDevices);
    expect(cleared.decelerationRate, isNull);
  });

  test('merge of FiberScrollFacet takes decelerationRate from the other when it sets it', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );
    final other = const FiberScrollFacet().copyWith(decelerationRate: () => FiberDecelerationRate.fast);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.decelerationRate, FiberDecelerationRate.fast);
    expect(merged.physics, first.physics);
    expect(merged.scrollbar, first.scrollbar);
    expect(merged.overscroll, first.overscroll);
    expect(merged.overscrollColor, first.overscrollColor);
    expect(merged.contentPadding, first.contentPadding);
    expect(merged.keyboardDismiss, first.keyboardDismiss);
    expect(merged.clip, first.clip);
    expect(merged.snap, first.snap);
    expect(merged.viewportFraction, first.viewportFraction);
    expect(merged.isPaddedAtEnds, first.isPaddedAtEnds);
    expect(merged.isTopTapScrolling, first.isTopTapScrolling);
    expect(merged.snapAlign, first.snapAlign);
    expect(merged.isSnapStopped, first.isSnapStopped);
    expect(merged.snapPadding, first.snapPadding);
    expect(merged.isChainingPrevented, first.isChainingPrevented);
    expect(merged.isGutterReserved, first.isGutterReserved);
    expect(merged.edgeFade, first.edgeFade);
    expect(merged.programmaticMotion, first.programmaticMotion);
    expect(merged.dragDevices, first.dragDevices);
  });

  test('merge of FiberScrollFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberScrollFacet(
      physics: FiberScrollPhysics.platform,
      scrollbar: FiberScrollbarStyle(thickness: 1),
      overscroll: FiberOverscroll.platform,
      overscrollColor: Color(0xFF000001),
      contentPadding: EdgeInsets.all(1),
      keyboardDismiss: FiberKeyboardDismiss.manual,
      clip: Clip.none,
      snap: FiberScrollSnap.none,
      viewportFraction: 1,
      isPaddedAtEnds: true,
      isTopTapScrolling: true,
      snapAlign: FiberSnapAlign.start,
      isSnapStopped: true,
      snapPadding: EdgeInsets.all(1),
      isChainingPrevented: true,
      isGutterReserved: true,
      edgeFade: FiberEdgeFade(size: 1),
      programmaticMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      dragDevices: <FiberPointerKind>[FiberPointerKind.touch],
      decelerationRate: FiberDecelerationRate.normal,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
