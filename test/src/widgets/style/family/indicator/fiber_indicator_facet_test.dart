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
  test('two FiberIndicatorFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    const second = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberIndicatorFacet(
        trackSize: Size(2, 2),
        thumbSize: FiberStates<Size>.all(Size(2, 2)),
        thumbInset: 2,
        strokeWidth: 2,
        strokeCap: StrokeCap.round,
        mark: FiberMark.none,
        markColor: FiberStates<Color>.all(Color(0xFF000002)),
        markStrokeWidth: 2,
        trackFill: FiberStates<FiberFill>.all(FiberFill.none()),
        thumbFill: FiberStates<FiberFill>.all(FiberFill.none()),
        progressFill: FiberStates<FiberFill>.all(FiberFill.none()),
        period: Duration(milliseconds: 200),
        minSegment: 2,
        loaderKind: FiberLoaderKind.ticks,
        size: 2,
        markPath: _Square(2),
        trackGap: 2,
        stopIndicator: FiberStopIndicator(radius: 2),
        wave: FiberWave(amplitude: 2, wavelength: 2),
        secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.none()),
        tickMarks: FiberTickMarks(size: 2),
        valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 2)),
        thumbExtent: FiberThumbExtent.fixed,
        isElastic: false,
        fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.2, fill: FiberFill.color(Color(0xFF000002)))],
        tickCount: 2,
        isOnOffLabelsShown: false,
        minThumbSeparation: 2,
        overlappingStrokeColor: Color(0xFF000002),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberIndicatorFacet sets and clears trackSize alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(trackSize: () => const Size(2, 2));
    final cleared = first.copyWith(trackSize: () => null);

    // Assert
    expect(changed.trackSize, const Size(2, 2));
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.trackSize, isNull);
  });

  test('merge of FiberIndicatorFacet takes trackSize from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(trackSize: () => const Size(2, 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.trackSize, const Size(2, 2));
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears thumbSize alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(thumbSize: () => const FiberStates<Size>.all(Size(2, 2)));
    final cleared = first.copyWith(thumbSize: () => null);

    // Assert
    expect(changed.thumbSize, const FiberStates<Size>.all(Size(2, 2)));
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.thumbSize, isNull);
  });

  test('merge of FiberIndicatorFacet takes thumbSize from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(thumbSize: () => const FiberStates<Size>.all(Size(2, 2)));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.thumbSize, const FiberStates<Size>.all(Size(2, 2)));
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears thumbInset alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(thumbInset: () => 2);
    final cleared = first.copyWith(thumbInset: () => null);

    // Assert
    expect(changed.thumbInset, 2);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.thumbInset, isNull);
  });

  test('merge of FiberIndicatorFacet takes thumbInset from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(thumbInset: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.thumbInset, 2);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears strokeWidth alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(strokeWidth: () => 2);
    final cleared = first.copyWith(strokeWidth: () => null);

    // Assert
    expect(changed.strokeWidth, 2);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.strokeWidth, isNull);
  });

  test('merge of FiberIndicatorFacet takes strokeWidth from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(strokeWidth: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.strokeWidth, 2);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears strokeCap alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(strokeCap: () => StrokeCap.round);
    final cleared = first.copyWith(strokeCap: () => null);

    // Assert
    expect(changed.strokeCap, StrokeCap.round);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.strokeCap, isNull);
  });

  test('merge of FiberIndicatorFacet takes strokeCap from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(strokeCap: () => StrokeCap.round);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.strokeCap, StrokeCap.round);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears mark alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(mark: () => FiberMark.none);
    final cleared = first.copyWith(mark: () => null);

    // Assert
    expect(changed.mark, FiberMark.none);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.mark, isNull);
  });

  test('merge of FiberIndicatorFacet takes mark from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(mark: () => FiberMark.none);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.mark, FiberMark.none);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears markColor alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(markColor: () => const FiberStates<Color>.all(Color(0xFF000002)));
    final cleared = first.copyWith(markColor: () => null);

    // Assert
    expect(changed.markColor, const FiberStates<Color>.all(Color(0xFF000002)));
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.markColor, isNull);
  });

  test('merge of FiberIndicatorFacet takes markColor from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(
      markColor: () => const FiberStates<Color>.all(Color(0xFF000002)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.markColor, const FiberStates<Color>.all(Color(0xFF000002)));
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears markStrokeWidth alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(markStrokeWidth: () => 2);
    final cleared = first.copyWith(markStrokeWidth: () => null);

    // Assert
    expect(changed.markStrokeWidth, 2);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.markStrokeWidth, isNull);
  });

  test('merge of FiberIndicatorFacet takes markStrokeWidth from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(markStrokeWidth: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.markStrokeWidth, 2);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears trackFill alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(trackFill: () => const FiberStates<FiberFill>.all(FiberFill.none()));
    final cleared = first.copyWith(trackFill: () => null);

    // Assert
    expect(changed.trackFill, const FiberStates<FiberFill>.all(FiberFill.none()));
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.trackFill, isNull);
  });

  test('merge of FiberIndicatorFacet takes trackFill from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(
      trackFill: () => const FiberStates<FiberFill>.all(FiberFill.none()),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.trackFill, const FiberStates<FiberFill>.all(FiberFill.none()));
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears thumbFill alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(thumbFill: () => const FiberStates<FiberFill>.all(FiberFill.none()));
    final cleared = first.copyWith(thumbFill: () => null);

    // Assert
    expect(changed.thumbFill, const FiberStates<FiberFill>.all(FiberFill.none()));
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.thumbFill, isNull);
  });

  test('merge of FiberIndicatorFacet takes thumbFill from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(
      thumbFill: () => const FiberStates<FiberFill>.all(FiberFill.none()),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.thumbFill, const FiberStates<FiberFill>.all(FiberFill.none()));
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears progressFill alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(progressFill: () => const FiberStates<FiberFill>.all(FiberFill.none()));
    final cleared = first.copyWith(progressFill: () => null);

    // Assert
    expect(changed.progressFill, const FiberStates<FiberFill>.all(FiberFill.none()));
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.progressFill, isNull);
  });

  test('merge of FiberIndicatorFacet takes progressFill from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(
      progressFill: () => const FiberStates<FiberFill>.all(FiberFill.none()),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.progressFill, const FiberStates<FiberFill>.all(FiberFill.none()));
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears period alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(period: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(period: () => null);

    // Assert
    expect(changed.period, const Duration(milliseconds: 200));
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.period, isNull);
  });

  test('merge of FiberIndicatorFacet takes period from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(period: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.period, const Duration(milliseconds: 200));
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears minSegment alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(minSegment: () => 2);
    final cleared = first.copyWith(minSegment: () => null);

    // Assert
    expect(changed.minSegment, 2);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.minSegment, isNull);
  });

  test('merge of FiberIndicatorFacet takes minSegment from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(minSegment: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.minSegment, 2);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears loaderKind alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(loaderKind: () => FiberLoaderKind.ticks);
    final cleared = first.copyWith(loaderKind: () => null);

    // Assert
    expect(changed.loaderKind, FiberLoaderKind.ticks);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.loaderKind, isNull);
  });

  test('merge of FiberIndicatorFacet takes loaderKind from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(loaderKind: () => FiberLoaderKind.ticks);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.loaderKind, FiberLoaderKind.ticks);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears size alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(size: () => 2);
    final cleared = first.copyWith(size: () => null);

    // Assert
    expect(changed.size, 2);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.size, isNull);
  });

  test('merge of FiberIndicatorFacet takes size from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(size: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.size, 2);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears markPath alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(markPath: () => const _Square(2));
    final cleared = first.copyWith(markPath: () => null);

    // Assert
    expect(changed.markPath, const _Square(2));
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.markPath, isNull);
  });

  test('merge of FiberIndicatorFacet takes markPath from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(markPath: () => const _Square(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.markPath, const _Square(2));
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears trackGap alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(trackGap: () => 2);
    final cleared = first.copyWith(trackGap: () => null);

    // Assert
    expect(changed.trackGap, 2);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.trackGap, isNull);
  });

  test('merge of FiberIndicatorFacet takes trackGap from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(trackGap: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.trackGap, 2);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears stopIndicator alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(stopIndicator: () => const FiberStopIndicator(radius: 2));
    final cleared = first.copyWith(stopIndicator: () => null);

    // Assert
    expect(changed.stopIndicator, const FiberStopIndicator(radius: 2));
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.stopIndicator, isNull);
  });

  test('merge of FiberIndicatorFacet takes stopIndicator from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(stopIndicator: () => const FiberStopIndicator(radius: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.stopIndicator, const FiberStopIndicator(radius: 2));
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears wave alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(wave: () => const FiberWave(amplitude: 2, wavelength: 2));
    final cleared = first.copyWith(wave: () => null);

    // Assert
    expect(changed.wave, const FiberWave(amplitude: 2, wavelength: 2));
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.wave, isNull);
  });

  test('merge of FiberIndicatorFacet takes wave from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(wave: () => const FiberWave(amplitude: 2, wavelength: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.wave, const FiberWave(amplitude: 2, wavelength: 2));
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears secondaryProgressFill alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(secondaryProgressFill: () => const FiberStates<FiberFill>.all(FiberFill.none()));
    final cleared = first.copyWith(secondaryProgressFill: () => null);

    // Assert
    expect(changed.secondaryProgressFill, const FiberStates<FiberFill>.all(FiberFill.none()));
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.secondaryProgressFill, isNull);
  });

  test('merge of FiberIndicatorFacet takes secondaryProgressFill from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(
      secondaryProgressFill: () => const FiberStates<FiberFill>.all(FiberFill.none()),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.secondaryProgressFill, const FiberStates<FiberFill>.all(FiberFill.none()));
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears tickMarks alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(tickMarks: () => const FiberTickMarks(size: 2));
    final cleared = first.copyWith(tickMarks: () => null);

    // Assert
    expect(changed.tickMarks, const FiberTickMarks(size: 2));
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.tickMarks, isNull);
  });

  test('merge of FiberIndicatorFacet takes tickMarks from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(tickMarks: () => const FiberTickMarks(size: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.tickMarks, const FiberTickMarks(size: 2));
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears valueIndicator alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(valueIndicator: () => const FiberValueIndicator(textStyle: TextStyle(fontSize: 2)));
    final cleared = first.copyWith(valueIndicator: () => null);

    // Assert
    expect(changed.valueIndicator, const FiberValueIndicator(textStyle: TextStyle(fontSize: 2)));
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.valueIndicator, isNull);
  });

  test('merge of FiberIndicatorFacet takes valueIndicator from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(
      valueIndicator: () => const FiberValueIndicator(textStyle: TextStyle(fontSize: 2)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.valueIndicator, const FiberValueIndicator(textStyle: TextStyle(fontSize: 2)));
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears thumbExtent alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(thumbExtent: () => FiberThumbExtent.fixed);
    final cleared = first.copyWith(thumbExtent: () => null);

    // Assert
    expect(changed.thumbExtent, FiberThumbExtent.fixed);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.thumbExtent, isNull);
  });

  test('merge of FiberIndicatorFacet takes thumbExtent from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(thumbExtent: () => FiberThumbExtent.fixed);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.thumbExtent, FiberThumbExtent.fixed);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears isElastic alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(isElastic: () => false);
    final cleared = first.copyWith(isElastic: () => null);

    // Assert
    expect(changed.isElastic, false);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.isElastic, isNull);
  });

  test('merge of FiberIndicatorFacet takes isElastic from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(isElastic: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isElastic, false);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears fillByValue alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(
      fillByValue: () => const <FiberThresholdFill>[
        FiberThresholdFill(threshold: 0.2, fill: FiberFill.color(Color(0xFF000002))),
      ],
    );
    final cleared = first.copyWith(fillByValue: () => null);

    // Assert
    expect(changed.fillByValue, const <FiberThresholdFill>[
      FiberThresholdFill(threshold: 0.2, fill: FiberFill.color(Color(0xFF000002))),
    ]);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.fillByValue, isNull);
  });

  test('merge of FiberIndicatorFacet takes fillByValue from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(
      fillByValue: () => const <FiberThresholdFill>[
        FiberThresholdFill(threshold: 0.2, fill: FiberFill.color(Color(0xFF000002))),
      ],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fillByValue, const <FiberThresholdFill>[
      FiberThresholdFill(threshold: 0.2, fill: FiberFill.color(Color(0xFF000002))),
    ]);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears tickCount alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(tickCount: () => 2);
    final cleared = first.copyWith(tickCount: () => null);

    // Assert
    expect(changed.tickCount, 2);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.tickCount, isNull);
  });

  test('merge of FiberIndicatorFacet takes tickCount from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(tickCount: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.tickCount, 2);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears isOnOffLabelsShown alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(isOnOffLabelsShown: () => false);
    final cleared = first.copyWith(isOnOffLabelsShown: () => null);

    // Assert
    expect(changed.isOnOffLabelsShown, false);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.isOnOffLabelsShown, isNull);
  });

  test('merge of FiberIndicatorFacet takes isOnOffLabelsShown from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(isOnOffLabelsShown: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isOnOffLabelsShown, false);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears minThumbSeparation alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(minThumbSeparation: () => 2);
    final cleared = first.copyWith(minThumbSeparation: () => null);

    // Assert
    expect(changed.minThumbSeparation, 2);
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.overlappingStrokeColor, first.overlappingStrokeColor);
    expect(cleared.minThumbSeparation, isNull);
  });

  test('merge of FiberIndicatorFacet takes minThumbSeparation from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(minThumbSeparation: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.minThumbSeparation, 2);
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.overlappingStrokeColor, first.overlappingStrokeColor);
  });

  test('copyWith of FiberIndicatorFacet sets and clears overlappingStrokeColor alone', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(overlappingStrokeColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(overlappingStrokeColor: () => null);

    // Assert
    expect(changed.overlappingStrokeColor, const Color(0xFF000002));
    expect(changed.trackSize, first.trackSize);
    expect(changed.thumbSize, first.thumbSize);
    expect(changed.thumbInset, first.thumbInset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.strokeCap, first.strokeCap);
    expect(changed.mark, first.mark);
    expect(changed.markColor, first.markColor);
    expect(changed.markStrokeWidth, first.markStrokeWidth);
    expect(changed.trackFill, first.trackFill);
    expect(changed.thumbFill, first.thumbFill);
    expect(changed.progressFill, first.progressFill);
    expect(changed.period, first.period);
    expect(changed.minSegment, first.minSegment);
    expect(changed.loaderKind, first.loaderKind);
    expect(changed.size, first.size);
    expect(changed.markPath, first.markPath);
    expect(changed.trackGap, first.trackGap);
    expect(changed.stopIndicator, first.stopIndicator);
    expect(changed.wave, first.wave);
    expect(changed.secondaryProgressFill, first.secondaryProgressFill);
    expect(changed.tickMarks, first.tickMarks);
    expect(changed.valueIndicator, first.valueIndicator);
    expect(changed.thumbExtent, first.thumbExtent);
    expect(changed.isElastic, first.isElastic);
    expect(changed.fillByValue, first.fillByValue);
    expect(changed.tickCount, first.tickCount);
    expect(changed.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(changed.minThumbSeparation, first.minThumbSeparation);
    expect(cleared.overlappingStrokeColor, isNull);
  });

  test('merge of FiberIndicatorFacet takes overlappingStrokeColor from the other when it sets it', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );
    final other = const FiberIndicatorFacet().copyWith(overlappingStrokeColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.overlappingStrokeColor, const Color(0xFF000002));
    expect(merged.trackSize, first.trackSize);
    expect(merged.thumbSize, first.thumbSize);
    expect(merged.thumbInset, first.thumbInset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.strokeCap, first.strokeCap);
    expect(merged.mark, first.mark);
    expect(merged.markColor, first.markColor);
    expect(merged.markStrokeWidth, first.markStrokeWidth);
    expect(merged.trackFill, first.trackFill);
    expect(merged.thumbFill, first.thumbFill);
    expect(merged.progressFill, first.progressFill);
    expect(merged.period, first.period);
    expect(merged.minSegment, first.minSegment);
    expect(merged.loaderKind, first.loaderKind);
    expect(merged.size, first.size);
    expect(merged.markPath, first.markPath);
    expect(merged.trackGap, first.trackGap);
    expect(merged.stopIndicator, first.stopIndicator);
    expect(merged.wave, first.wave);
    expect(merged.secondaryProgressFill, first.secondaryProgressFill);
    expect(merged.tickMarks, first.tickMarks);
    expect(merged.valueIndicator, first.valueIndicator);
    expect(merged.thumbExtent, first.thumbExtent);
    expect(merged.isElastic, first.isElastic);
    expect(merged.fillByValue, first.fillByValue);
    expect(merged.tickCount, first.tickCount);
    expect(merged.isOnOffLabelsShown, first.isOnOffLabelsShown);
    expect(merged.minThumbSeparation, first.minThumbSeparation);
  });

  test('merge of FiberIndicatorFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberIndicatorFacet(
      trackSize: Size(1, 1),
      thumbSize: FiberStates<Size>.all(Size(1, 1)),
      thumbInset: 1,
      strokeWidth: 1,
      strokeCap: StrokeCap.butt,
      mark: FiberMark.check,
      markColor: FiberStates<Color>.all(Color(0xFF000001)),
      markStrokeWidth: 1,
      trackFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      thumbFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      progressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      period: Duration(milliseconds: 100),
      minSegment: 1,
      loaderKind: FiberLoaderKind.circular,
      size: 1,
      markPath: _Square(1),
      trackGap: 1,
      stopIndicator: FiberStopIndicator(radius: 1),
      wave: FiberWave(amplitude: 1, wavelength: 1),
      secondaryProgressFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      tickMarks: FiberTickMarks(size: 1),
      valueIndicator: FiberValueIndicator(textStyle: TextStyle(fontSize: 1)),
      thumbExtent: FiberThumbExtent.content,
      isElastic: true,
      fillByValue: <FiberThresholdFill>[FiberThresholdFill(threshold: 0.1, fill: FiberFill.color(Color(0xFF000001)))],
      tickCount: 1,
      isOnOffLabelsShown: true,
      minThumbSeparation: 1,
      overlappingStrokeColor: Color(0xFF000001),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}

final class _Square extends FiberShapePath {
  final double inset;

  const _Square(this.inset);

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) => Path()..addRect(rect.deflate(inset));

  @override
  void props(ParityProps props) => props.value('inset', inset);
}
