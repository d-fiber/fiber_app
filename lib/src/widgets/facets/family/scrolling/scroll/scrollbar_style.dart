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

import 'package:fiber_app/src/values/design/motion/motion_spec.dart';
import 'package:fiber_app/src/values/design/shape/shape.dart';
import 'package:fiber_app/src/widgets/facets/family/scrolling/scroll/scrollbar_visibility.dart';
import 'package:fiber_app/src/widgets/style/state/state_values.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The look of the scrollbar of a scrolling area.
///
/// ```dart
/// ScrollbarStyle(thickness: 6, thumbColor: StateValues<Color>(normal: grey, hovered: darkGrey), visibility: ScrollbarVisibility.auto);
/// ```
final class ScrollbarStyle with Parity {
  /// The width of the scrollbar.
  final double? thickness;

  /// The width of the scrollbar under the mouse.
  final double? hoverThickness;

  /// The corners of the thumb.
  final Radius? radius;

  /// The color of the thumb, per state.
  final StateValues<Color>? thumbColor;

  /// The color of the track.
  final Color? trackColor;

  /// The color of the line along the track.
  final Color? trackBorderColor;

  /// When the scrollbar shows.
  final ScrollbarVisibility? visibility;

  /// Whether the thumb can be dragged.
  final bool? isInteractive;

  /// The shortest the thumb gets.
  final double? minThumbLength;

  /// The space at each end of the scrollbar.
  final double? mainAxisMargin;

  /// The space between the scrollbar and the edge.
  final double? crossAxisMargin;

  /// The outline of the thumb.
  final Shape? shape;

  /// Whether the scrollbar sits on the start side, rather than the end.
  final bool? isOnStart;

  /// The space kept around the scrollbar, such as under the status bar.
  final EdgeInsetsGeometry? padding;

  /// Whether the track shows with the thumb.
  final bool? isTrackShown;

  /// How long the scrollbar stays after the content stops.
  final Duration? timeToFade;

  /// How the scrollbar fades.
  final MotionSpec? fadeMotion;

  /// Each value left unset unless given.
  const ScrollbarStyle({
    this.thickness,
    this.hoverThickness,
    this.radius,
    this.thumbColor,
    this.trackColor,
    this.trackBorderColor,
    this.visibility,
    this.isInteractive,
    this.minThumbLength,
    this.mainAxisMargin,
    this.crossAxisMargin,
    this.shape,
    this.isOnStart,
    this.padding,
    this.isTrackShown,
    this.timeToFade,
    this.fadeMotion,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  ScrollbarStyle copyWith({
    double? Function()? thickness,
    double? Function()? hoverThickness,
    Radius? Function()? radius,
    StateValues<Color>? Function()? thumbColor,
    Color? Function()? trackColor,
    Color? Function()? trackBorderColor,
    ScrollbarVisibility? Function()? visibility,
    bool? Function()? isInteractive,
    double? Function()? minThumbLength,
    double? Function()? mainAxisMargin,
    double? Function()? crossAxisMargin,
    Shape? Function()? shape,
    bool? Function()? isOnStart,
    EdgeInsetsGeometry? Function()? padding,
    bool? Function()? isTrackShown,
    Duration? Function()? timeToFade,
    MotionSpec? Function()? fadeMotion,
  }) => ScrollbarStyle(
    thickness: thickness == null ? this.thickness : thickness(),
    hoverThickness: hoverThickness == null ? this.hoverThickness : hoverThickness(),
    radius: radius == null ? this.radius : radius(),
    thumbColor: thumbColor == null ? this.thumbColor : thumbColor(),
    trackColor: trackColor == null ? this.trackColor : trackColor(),
    trackBorderColor: trackBorderColor == null ? this.trackBorderColor : trackBorderColor(),
    visibility: visibility == null ? this.visibility : visibility(),
    isInteractive: isInteractive == null ? this.isInteractive : isInteractive(),
    minThumbLength: minThumbLength == null ? this.minThumbLength : minThumbLength(),
    mainAxisMargin: mainAxisMargin == null ? this.mainAxisMargin : mainAxisMargin(),
    crossAxisMargin: crossAxisMargin == null ? this.crossAxisMargin : crossAxisMargin(),
    shape: shape == null ? this.shape : shape(),
    isOnStart: isOnStart == null ? this.isOnStart : isOnStart(),
    padding: padding == null ? this.padding : padding(),
    isTrackShown: isTrackShown == null ? this.isTrackShown : isTrackShown(),
    timeToFade: timeToFade == null ? this.timeToFade : timeToFade(),
    fadeMotion: fadeMotion == null ? this.fadeMotion : fadeMotion(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  ScrollbarStyle merge(ScrollbarStyle? other) => other == null
      ? this
      : ScrollbarStyle(
          thickness: other.thickness ?? thickness,
          hoverThickness: other.hoverThickness ?? hoverThickness,
          radius: other.radius ?? radius,
          thumbColor: other.thumbColor ?? thumbColor,
          trackColor: other.trackColor ?? trackColor,
          trackBorderColor: other.trackBorderColor ?? trackBorderColor,
          visibility: other.visibility ?? visibility,
          isInteractive: other.isInteractive ?? isInteractive,
          minThumbLength: other.minThumbLength ?? minThumbLength,
          mainAxisMargin: other.mainAxisMargin ?? mainAxisMargin,
          crossAxisMargin: other.crossAxisMargin ?? crossAxisMargin,
          shape: other.shape ?? shape,
          isOnStart: other.isOnStart ?? isOnStart,
          padding: other.padding ?? padding,
          isTrackShown: other.isTrackShown ?? isTrackShown,
          timeToFade: other.timeToFade ?? timeToFade,
          fadeMotion: other.fadeMotion ?? fadeMotion,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'thickness', value: thickness)
    ..value(name: 'hoverThickness', value: hoverThickness)
    ..value(name: 'radius', value: radius)
    ..value(name: 'thumbColor', value: thumbColor)
    ..value(name: 'trackColor', value: trackColor)
    ..value(name: 'trackBorderColor', value: trackBorderColor)
    ..value(name: 'visibility', value: visibility)
    ..value(name: 'isInteractive', value: isInteractive)
    ..value(name: 'minThumbLength', value: minThumbLength)
    ..value(name: 'mainAxisMargin', value: mainAxisMargin)
    ..value(name: 'crossAxisMargin', value: crossAxisMargin)
    ..value(name: 'shape', value: shape)
    ..value(name: 'isOnStart', value: isOnStart)
    ..value(name: 'padding', value: padding)
    ..value(name: 'isTrackShown', value: isTrackShown)
    ..value(name: 'timeToFade', value: timeToFade)
    ..value(name: 'fadeMotion', value: fadeMotion);
}
