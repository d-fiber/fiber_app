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

import 'package:fiber_app/src/values/design/color/fill.dart';
import 'package:fiber_app/src/values/design/shape/shape_path.dart';
import 'package:fiber_app/src/values/design/stroke/wave.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/loader_kind.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/mark.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/stop_indicator.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/threshold_fill.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/thumb_extent.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/tick_marks.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/value_indicator.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/states.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The track, the thumb and the marks of a switch, a checkbox, a slider, a progress bar or a loader.
///
/// The colors per value come from the selected and indeterminate layers of the states:
///
/// ```dart
/// IndicatorFacet(
///   trackFill: States<Fill>(normal: Fill.color(grey), selected: StateValues<Fill>.all(Fill.color(primary))),
///   strokeWidth: 4,
/// );
/// ```
final class IndicatorFacet with Parity {
  /// The size of the track.
  final Size? trackSize;

  /// The size of the thumb, per state.
  final States<Size>? thumbSize;

  /// The space between the thumb and the edge of the track.
  final double? thumbInset;

  /// The width of the line of a progress or a loader.
  final double? strokeWidth;

  /// The ends of the line.
  final StrokeCap? strokeCap;

  /// The mark of a checkbox or a radio.
  final Mark? mark;

  /// The color of the mark, per state.
  final States<Color>? markColor;

  /// The width of the line of the mark.
  final double? markStrokeWidth;

  /// What the track is painted with, per state.
  final States<Fill>? trackFill;

  /// What the thumb is painted with, per state.
  final States<Fill>? thumbFill;

  /// What the done part of a progress is painted with, per state.
  final States<Fill>? progressFill;

  /// How long one turn of a loader with no known end lasts.
  final Duration? period;

  /// The shortest the moving part of a loader gets.
  final double? minSegment;

  /// The kind of loader.
  final LoaderKind? loaderKind;

  /// The size of a loader.
  final double? size;

  /// The outline of a mark of its own.
  final ShapePath? markPath;

  /// The space between the done part and the rest of the track.
  final double? trackGap;

  /// The dot at the end of a progress bar.
  final StopIndicator? stopIndicator;

  /// The wave of a wavy progress.
  final Wave? wave;

  /// What the part already loaded is painted with, such as the buffer of a video.
  final States<Fill>? secondaryProgressFill;

  /// The marks of the steps of a slider.
  final TickMarks? tickMarks;

  /// The bubble with the value of a slider.
  final ValueIndicator? valueIndicator;

  /// How wide the thumb is, such as the line under the selected tab.
  final ThumbExtent? thumbExtent;

  /// Whether the thumb stretches as it moves to its next place.
  final bool? isElastic;

  /// The fills of the done part from a value on, such as red under 20 %.
  final List<ThresholdFill>? fillByValue;

  /// The number of ticks of a loader made of ticks.
  final int? tickCount;

  /// Whether a switch shows the marks of on and off on its track.
  final bool? isOnOffLabelsShown;

  /// The least space between the two thumbs of a range.
  final double? minThumbSeparation;

  /// The color of the line around a thumb that overlaps the other.
  final Color? overlappingStrokeColor;

  /// Each value left unset unless given.
  const IndicatorFacet({
    this.trackSize,
    this.thumbSize,
    this.thumbInset,
    this.strokeWidth,
    this.strokeCap,
    this.mark,
    this.markColor,
    this.markStrokeWidth,
    this.trackFill,
    this.thumbFill,
    this.progressFill,
    this.period,
    this.minSegment,
    this.loaderKind,
    this.size,
    this.markPath,
    this.trackGap,
    this.stopIndicator,
    this.wave,
    this.secondaryProgressFill,
    this.tickMarks,
    this.valueIndicator,
    this.thumbExtent,
    this.isElastic,
    this.fillByValue,
    this.tickCount,
    this.isOnOffLabelsShown,
    this.minThumbSeparation,
    this.overlappingStrokeColor,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  IndicatorFacet copyWith({
    Size? Function()? trackSize,
    States<Size>? Function()? thumbSize,
    double? Function()? thumbInset,
    double? Function()? strokeWidth,
    StrokeCap? Function()? strokeCap,
    Mark? Function()? mark,
    States<Color>? Function()? markColor,
    double? Function()? markStrokeWidth,
    States<Fill>? Function()? trackFill,
    States<Fill>? Function()? thumbFill,
    States<Fill>? Function()? progressFill,
    Duration? Function()? period,
    double? Function()? minSegment,
    LoaderKind? Function()? loaderKind,
    double? Function()? size,
    ShapePath? Function()? markPath,
    double? Function()? trackGap,
    StopIndicator? Function()? stopIndicator,
    Wave? Function()? wave,
    States<Fill>? Function()? secondaryProgressFill,
    TickMarks? Function()? tickMarks,
    ValueIndicator? Function()? valueIndicator,
    ThumbExtent? Function()? thumbExtent,
    bool? Function()? isElastic,
    List<ThresholdFill>? Function()? fillByValue,
    int? Function()? tickCount,
    bool? Function()? isOnOffLabelsShown,
    double? Function()? minThumbSeparation,
    Color? Function()? overlappingStrokeColor,
  }) => IndicatorFacet(
    trackSize: trackSize == null ? this.trackSize : trackSize(),
    thumbSize: thumbSize == null ? this.thumbSize : thumbSize(),
    thumbInset: thumbInset == null ? this.thumbInset : thumbInset(),
    strokeWidth: strokeWidth == null ? this.strokeWidth : strokeWidth(),
    strokeCap: strokeCap == null ? this.strokeCap : strokeCap(),
    mark: mark == null ? this.mark : mark(),
    markColor: markColor == null ? this.markColor : markColor(),
    markStrokeWidth: markStrokeWidth == null ? this.markStrokeWidth : markStrokeWidth(),
    trackFill: trackFill == null ? this.trackFill : trackFill(),
    thumbFill: thumbFill == null ? this.thumbFill : thumbFill(),
    progressFill: progressFill == null ? this.progressFill : progressFill(),
    period: period == null ? this.period : period(),
    minSegment: minSegment == null ? this.minSegment : minSegment(),
    loaderKind: loaderKind == null ? this.loaderKind : loaderKind(),
    size: size == null ? this.size : size(),
    markPath: markPath == null ? this.markPath : markPath(),
    trackGap: trackGap == null ? this.trackGap : trackGap(),
    stopIndicator: stopIndicator == null ? this.stopIndicator : stopIndicator(),
    wave: wave == null ? this.wave : wave(),
    secondaryProgressFill: secondaryProgressFill == null ? this.secondaryProgressFill : secondaryProgressFill(),
    tickMarks: tickMarks == null ? this.tickMarks : tickMarks(),
    valueIndicator: valueIndicator == null ? this.valueIndicator : valueIndicator(),
    thumbExtent: thumbExtent == null ? this.thumbExtent : thumbExtent(),
    isElastic: isElastic == null ? this.isElastic : isElastic(),
    fillByValue: fillByValue == null ? this.fillByValue : fillByValue(),
    tickCount: tickCount == null ? this.tickCount : tickCount(),
    isOnOffLabelsShown: isOnOffLabelsShown == null ? this.isOnOffLabelsShown : isOnOffLabelsShown(),
    minThumbSeparation: minThumbSeparation == null ? this.minThumbSeparation : minThumbSeparation(),
    overlappingStrokeColor: overlappingStrokeColor == null ? this.overlappingStrokeColor : overlappingStrokeColor(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  IndicatorFacet merge(IndicatorFacet? other) => other == null
      ? this
      : IndicatorFacet(
          trackSize: other.trackSize ?? trackSize,
          thumbSize: other.thumbSize ?? thumbSize,
          thumbInset: other.thumbInset ?? thumbInset,
          strokeWidth: other.strokeWidth ?? strokeWidth,
          strokeCap: other.strokeCap ?? strokeCap,
          mark: other.mark ?? mark,
          markColor: other.markColor ?? markColor,
          markStrokeWidth: other.markStrokeWidth ?? markStrokeWidth,
          trackFill: other.trackFill ?? trackFill,
          thumbFill: other.thumbFill ?? thumbFill,
          progressFill: other.progressFill ?? progressFill,
          period: other.period ?? period,
          minSegment: other.minSegment ?? minSegment,
          loaderKind: other.loaderKind ?? loaderKind,
          size: other.size ?? size,
          markPath: other.markPath ?? markPath,
          trackGap: other.trackGap ?? trackGap,
          stopIndicator: other.stopIndicator ?? stopIndicator,
          wave: other.wave ?? wave,
          secondaryProgressFill: other.secondaryProgressFill ?? secondaryProgressFill,
          tickMarks: other.tickMarks ?? tickMarks,
          valueIndicator: other.valueIndicator ?? valueIndicator,
          thumbExtent: other.thumbExtent ?? thumbExtent,
          isElastic: other.isElastic ?? isElastic,
          fillByValue: other.fillByValue ?? fillByValue,
          tickCount: other.tickCount ?? tickCount,
          isOnOffLabelsShown: other.isOnOffLabelsShown ?? isOnOffLabelsShown,
          minThumbSeparation: other.minThumbSeparation ?? minThumbSeparation,
          overlappingStrokeColor: other.overlappingStrokeColor ?? overlappingStrokeColor,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'trackSize', value: trackSize)
    ..value(name: 'thumbSize', value: thumbSize)
    ..value(name: 'thumbInset', value: thumbInset)
    ..value(name: 'strokeWidth', value: strokeWidth)
    ..value(name: 'strokeCap', value: strokeCap)
    ..value(name: 'mark', value: mark)
    ..value(name: 'markColor', value: markColor)
    ..value(name: 'markStrokeWidth', value: markStrokeWidth)
    ..value(name: 'trackFill', value: trackFill)
    ..value(name: 'thumbFill', value: thumbFill)
    ..value(name: 'progressFill', value: progressFill)
    ..value(name: 'period', value: period)
    ..value(name: 'minSegment', value: minSegment)
    ..value(name: 'loaderKind', value: loaderKind)
    ..value(name: 'size', value: size)
    ..value(name: 'markPath', value: markPath)
    ..value(name: 'trackGap', value: trackGap)
    ..value(name: 'stopIndicator', value: stopIndicator)
    ..value(name: 'wave', value: wave)
    ..value(name: 'secondaryProgressFill', value: secondaryProgressFill)
    ..value(name: 'tickMarks', value: tickMarks)
    ..value(name: 'valueIndicator', value: valueIndicator)
    ..value(name: 'thumbExtent', value: thumbExtent)
    ..value(name: 'isElastic', value: isElastic)
    ..value(name: 'fillByValue', value: fillByValue)
    ..value(name: 'tickCount', value: tickCount)
    ..value(name: 'isOnOffLabelsShown', value: isOnOffLabelsShown)
    ..value(name: 'minThumbSeparation', value: minThumbSeparation)
    ..value(name: 'overlappingStrokeColor', value: overlappingStrokeColor);
}
