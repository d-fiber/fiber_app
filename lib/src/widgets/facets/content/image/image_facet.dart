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
import 'package:fiber_app/src/widgets/facets/content/image/image_placeholder.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// How an image covers its room, what shows while it loads or when it fails, and how it comes in.
///
/// ```dart
/// ImageFacet(fit: BoxFit.cover, fadeIn: MotionSpec.timing(duration: Theme.durations.normal));
/// ```
final class ImageFacet with Parity {
  /// How the image covers its room.
  final BoxFit? fit;

  /// Where the image sits in its room.
  final AlignmentGeometry? alignment;

  /// Whether the image repeats to fill its room.
  final ImageRepeat? repeat;

  /// How finely the image is sampled when it is resized.
  final FilterQuality? filterQuality;

  /// Whether the edges of the image are smoothed.
  final bool? isAntiAliased;

  /// The middle of the image that stretches while its edges keep their size.
  final Rect? centerSlice;

  /// Whether the image is mirrored in a language read from right to left.
  final bool? isTextDirectionMatched;

  /// What shows while the image loads.
  final ImagePlaceholder? placeholder;

  /// How the image fades in once loaded.
  final MotionSpec? fadeIn;

  /// Whether the old image stays while the new one loads.
  final bool? isGaplessPlayback;

  /// What shows when the image fails.
  final ImagePlaceholder? errorPlaceholder;

  /// Whether an animated image stays still when the system asks for less motion.
  final bool? isAnimationPausedWhenReducedMotion;

  /// How many times an animated image plays, without end when null.
  final int? loopCount;

  /// Each value left unset unless given.
  const ImageFacet({
    this.fit,
    this.alignment,
    this.repeat,
    this.filterQuality,
    this.isAntiAliased,
    this.centerSlice,
    this.isTextDirectionMatched,
    this.placeholder,
    this.fadeIn,
    this.isGaplessPlayback,
    this.errorPlaceholder,
    this.isAnimationPausedWhenReducedMotion,
    this.loopCount,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  ImageFacet copyWith({
    BoxFit? Function()? fit,
    AlignmentGeometry? Function()? alignment,
    ImageRepeat? Function()? repeat,
    FilterQuality? Function()? filterQuality,
    bool? Function()? isAntiAliased,
    Rect? Function()? centerSlice,
    bool? Function()? isTextDirectionMatched,
    ImagePlaceholder? Function()? placeholder,
    MotionSpec? Function()? fadeIn,
    bool? Function()? isGaplessPlayback,
    ImagePlaceholder? Function()? errorPlaceholder,
    bool? Function()? isAnimationPausedWhenReducedMotion,
    int? Function()? loopCount,
  }) => ImageFacet(
    fit: fit == null ? this.fit : fit(),
    alignment: alignment == null ? this.alignment : alignment(),
    repeat: repeat == null ? this.repeat : repeat(),
    filterQuality: filterQuality == null ? this.filterQuality : filterQuality(),
    isAntiAliased: isAntiAliased == null ? this.isAntiAliased : isAntiAliased(),
    centerSlice: centerSlice == null ? this.centerSlice : centerSlice(),
    isTextDirectionMatched: isTextDirectionMatched == null ? this.isTextDirectionMatched : isTextDirectionMatched(),
    placeholder: placeholder == null ? this.placeholder : placeholder(),
    fadeIn: fadeIn == null ? this.fadeIn : fadeIn(),
    isGaplessPlayback: isGaplessPlayback == null ? this.isGaplessPlayback : isGaplessPlayback(),
    errorPlaceholder: errorPlaceholder == null ? this.errorPlaceholder : errorPlaceholder(),
    isAnimationPausedWhenReducedMotion: isAnimationPausedWhenReducedMotion == null
        ? this.isAnimationPausedWhenReducedMotion
        : isAnimationPausedWhenReducedMotion(),
    loopCount: loopCount == null ? this.loopCount : loopCount(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  ImageFacet merge(ImageFacet? other) => other == null
      ? this
      : ImageFacet(
          fit: other.fit ?? fit,
          alignment: other.alignment ?? alignment,
          repeat: other.repeat ?? repeat,
          filterQuality: other.filterQuality ?? filterQuality,
          isAntiAliased: other.isAntiAliased ?? isAntiAliased,
          centerSlice: other.centerSlice ?? centerSlice,
          isTextDirectionMatched: other.isTextDirectionMatched ?? isTextDirectionMatched,
          placeholder: other.placeholder ?? placeholder,
          fadeIn: other.fadeIn ?? fadeIn,
          isGaplessPlayback: other.isGaplessPlayback ?? isGaplessPlayback,
          errorPlaceholder: other.errorPlaceholder ?? errorPlaceholder,
          isAnimationPausedWhenReducedMotion:
              other.isAnimationPausedWhenReducedMotion ?? isAnimationPausedWhenReducedMotion,
          loopCount: other.loopCount ?? loopCount,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'fit', value: fit)
    ..value(name: 'alignment', value: alignment)
    ..value(name: 'repeat', value: repeat)
    ..value(name: 'filterQuality', value: filterQuality)
    ..value(name: 'isAntiAliased', value: isAntiAliased)
    ..value(name: 'centerSlice', value: centerSlice)
    ..value(name: 'isTextDirectionMatched', value: isTextDirectionMatched)
    ..value(name: 'placeholder', value: placeholder)
    ..value(name: 'fadeIn', value: fadeIn)
    ..value(name: 'isGaplessPlayback', value: isGaplessPlayback)
    ..value(name: 'errorPlaceholder', value: errorPlaceholder)
    ..value(name: 'isAnimationPausedWhenReducedMotion', value: isAnimationPausedWhenReducedMotion)
    ..value(name: 'loopCount', value: loopCount);
}
