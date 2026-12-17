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
  test('two ScrollbarStyle with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    const second = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const ScrollbarStyle(
        thickness: 2,
        hoverThickness: 2,
        radius: Radius.circular(2),
        thumbColor: StateValues<Color>.all(Color(0xFF000002)),
        trackColor: Color(0xFF000002),
        trackBorderColor: Color(0xFF000002),
        visibility: ScrollbarVisibility.whileScrolling,
        isInteractive: false,
        minThumbLength: 2,
        mainAxisMargin: 2,
        crossAxisMargin: 2,
        shape: PillShape(),
        isOnStart: false,
        padding: EdgeInsets.all(2),
        isTrackShown: false,
        timeToFade: Duration(milliseconds: 200),
        fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 200)),
      ),
      isNot(first),
    );
  });

  test('copyWith of ScrollbarStyle sets and clears thickness alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(thickness: () => 2);
    final cleared = first.copyWith(thickness: () => null);

    // Assert
    expect(changed.thickness, 2);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.thickness, isNull);
  });

  test('merge of ScrollbarStyle takes thickness from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(thickness: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.thickness, 2);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears hoverThickness alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(hoverThickness: () => 2);
    final cleared = first.copyWith(hoverThickness: () => null);

    // Assert
    expect(changed.hoverThickness, 2);
    expect(changed.thickness, first.thickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.hoverThickness, isNull);
  });

  test('merge of ScrollbarStyle takes hoverThickness from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(hoverThickness: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.hoverThickness, 2);
    expect(merged.thickness, first.thickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears radius alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(radius: () => const Radius.circular(2));
    final cleared = first.copyWith(radius: () => null);

    // Assert
    expect(changed.radius, const Radius.circular(2));
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.radius, isNull);
  });

  test('merge of ScrollbarStyle takes radius from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(radius: () => const Radius.circular(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.radius, const Radius.circular(2));
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears thumbColor alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(thumbColor: () => const StateValues<Color>.all(Color(0xFF000002)));
    final cleared = first.copyWith(thumbColor: () => null);

    // Assert
    expect(changed.thumbColor, const StateValues<Color>.all(Color(0xFF000002)));
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.thumbColor, isNull);
  });

  test('merge of ScrollbarStyle takes thumbColor from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(thumbColor: () => const StateValues<Color>.all(Color(0xFF000002)));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.thumbColor, const StateValues<Color>.all(Color(0xFF000002)));
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears trackColor alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(trackColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(trackColor: () => null);

    // Assert
    expect(changed.trackColor, const Color(0xFF000002));
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.trackColor, isNull);
  });

  test('merge of ScrollbarStyle takes trackColor from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(trackColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.trackColor, const Color(0xFF000002));
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears trackBorderColor alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(trackBorderColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(trackBorderColor: () => null);

    // Assert
    expect(changed.trackBorderColor, const Color(0xFF000002));
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.trackBorderColor, isNull);
  });

  test('merge of ScrollbarStyle takes trackBorderColor from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(trackBorderColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.trackBorderColor, const Color(0xFF000002));
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears visibility alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(visibility: () => ScrollbarVisibility.whileScrolling);
    final cleared = first.copyWith(visibility: () => null);

    // Assert
    expect(changed.visibility, ScrollbarVisibility.whileScrolling);
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.visibility, isNull);
  });

  test('merge of ScrollbarStyle takes visibility from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(visibility: () => ScrollbarVisibility.whileScrolling);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.visibility, ScrollbarVisibility.whileScrolling);
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears isInteractive alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(isInteractive: () => false);
    final cleared = first.copyWith(isInteractive: () => null);

    // Assert
    expect(changed.isInteractive, false);
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.isInteractive, isNull);
  });

  test('merge of ScrollbarStyle takes isInteractive from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(isInteractive: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isInteractive, false);
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears minThumbLength alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(minThumbLength: () => 2);
    final cleared = first.copyWith(minThumbLength: () => null);

    // Assert
    expect(changed.minThumbLength, 2);
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.minThumbLength, isNull);
  });

  test('merge of ScrollbarStyle takes minThumbLength from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(minThumbLength: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.minThumbLength, 2);
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears mainAxisMargin alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(mainAxisMargin: () => 2);
    final cleared = first.copyWith(mainAxisMargin: () => null);

    // Assert
    expect(changed.mainAxisMargin, 2);
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.mainAxisMargin, isNull);
  });

  test('merge of ScrollbarStyle takes mainAxisMargin from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(mainAxisMargin: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.mainAxisMargin, 2);
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears crossAxisMargin alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(crossAxisMargin: () => 2);
    final cleared = first.copyWith(crossAxisMargin: () => null);

    // Assert
    expect(changed.crossAxisMargin, 2);
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.crossAxisMargin, isNull);
  });

  test('merge of ScrollbarStyle takes crossAxisMargin from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(crossAxisMargin: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.crossAxisMargin, 2);
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears shape alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(shape: () => const PillShape());
    final cleared = first.copyWith(shape: () => null);

    // Assert
    expect(changed.shape, const PillShape());
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.shape, isNull);
  });

  test('merge of ScrollbarStyle takes shape from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(shape: () => const PillShape());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shape, const PillShape());
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears isOnStart alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(isOnStart: () => false);
    final cleared = first.copyWith(isOnStart: () => null);

    // Assert
    expect(changed.isOnStart, false);
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.isOnStart, isNull);
  });

  test('merge of ScrollbarStyle takes isOnStart from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(isOnStart: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isOnStart, false);
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears padding alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(padding: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(padding: () => null);

    // Assert
    expect(changed.padding, const EdgeInsets.all(2));
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.padding, isNull);
  });

  test('merge of ScrollbarStyle takes padding from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(padding: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.padding, const EdgeInsets.all(2));
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears isTrackShown alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(isTrackShown: () => false);
    final cleared = first.copyWith(isTrackShown: () => null);

    // Assert
    expect(changed.isTrackShown, false);
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.timeToFade, first.timeToFade);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.isTrackShown, isNull);
  });

  test('merge of ScrollbarStyle takes isTrackShown from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(isTrackShown: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isTrackShown, false);
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.timeToFade, first.timeToFade);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears timeToFade alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(timeToFade: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(timeToFade: () => null);

    // Assert
    expect(changed.timeToFade, const Duration(milliseconds: 200));
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.timeToFade, isNull);
  });

  test('merge of ScrollbarStyle takes timeToFade from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(timeToFade: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.timeToFade, const Duration(milliseconds: 200));
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.fadeMotion, first.fadeMotion);
  });

  test('copyWith of ScrollbarStyle sets and clears fadeMotion alone', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(fadeMotion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(fadeMotion: () => null);

    // Assert
    expect(changed.fadeMotion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.thickness, first.thickness);
    expect(changed.hoverThickness, first.hoverThickness);
    expect(changed.radius, first.radius);
    expect(changed.thumbColor, first.thumbColor);
    expect(changed.trackColor, first.trackColor);
    expect(changed.trackBorderColor, first.trackBorderColor);
    expect(changed.visibility, first.visibility);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.minThumbLength, first.minThumbLength);
    expect(changed.mainAxisMargin, first.mainAxisMargin);
    expect(changed.crossAxisMargin, first.crossAxisMargin);
    expect(changed.shape, first.shape);
    expect(changed.isOnStart, first.isOnStart);
    expect(changed.padding, first.padding);
    expect(changed.isTrackShown, first.isTrackShown);
    expect(changed.timeToFade, first.timeToFade);
    expect(cleared.fadeMotion, isNull);
  });

  test('merge of ScrollbarStyle takes fadeMotion from the other when it sets it', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );
    final other = const ScrollbarStyle().copyWith(
      fadeMotion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fadeMotion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.thickness, first.thickness);
    expect(merged.hoverThickness, first.hoverThickness);
    expect(merged.radius, first.radius);
    expect(merged.thumbColor, first.thumbColor);
    expect(merged.trackColor, first.trackColor);
    expect(merged.trackBorderColor, first.trackBorderColor);
    expect(merged.visibility, first.visibility);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.minThumbLength, first.minThumbLength);
    expect(merged.mainAxisMargin, first.mainAxisMargin);
    expect(merged.crossAxisMargin, first.crossAxisMargin);
    expect(merged.shape, first.shape);
    expect(merged.isOnStart, first.isOnStart);
    expect(merged.padding, first.padding);
    expect(merged.isTrackShown, first.isTrackShown);
    expect(merged.timeToFade, first.timeToFade);
  });

  test('merge of ScrollbarStyle keeps every value when the other is null or sets none', () {
    // Arrange
    const first = ScrollbarStyle(
      thickness: 1,
      hoverThickness: 1,
      radius: Radius.circular(1),
      thumbColor: StateValues<Color>.all(Color(0xFF000001)),
      trackColor: Color(0xFF000001),
      trackBorderColor: Color(0xFF000001),
      visibility: ScrollbarVisibility.auto,
      isInteractive: true,
      minThumbLength: 1,
      mainAxisMargin: 1,
      crossAxisMargin: 1,
      shape: RectangleShape(),
      isOnStart: true,
      padding: EdgeInsets.all(1),
      isTrackShown: true,
      timeToFade: Duration(milliseconds: 100),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
