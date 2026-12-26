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

import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// An image and how it covers an area: its fit, its place, its repeat and its tint.
///
/// ```dart
/// Fill.image(ImagePaint(image: Assets.images.paper.provider, fit: BoxFit.cover, opacity: 0.4));
/// ```
final class ImagePaint with Parity {
  /// The image.
  final ImageProvider image;

  /// How the image covers the area, as large as it is drawn when null.
  final BoxFit? fit;

  /// Where the image sits in the area, in its center when null.
  final AlignmentGeometry? alignment;

  /// Whether the image repeats to fill the area, once when null.
  final ImageRepeat? repeat;

  /// The opacity of the image, from 0, invisible, to 1, opaque.
  final double? opacity;

  /// A color filter laid over the image, such as a tint.
  final ColorFilter? colorFilter;

  /// The middle of the image that stretches while its edges keep their size, as a nine-patch.
  final Rect? centerSlice;

  /// The pixels of the image per logical pixel.
  final double? scale;

  /// How finely the image is sampled when it is resized.
  final FilterQuality? filterQuality;

  /// Whether the edges of the image are smoothed.
  final bool? isAntiAliased;

  /// Whether the image is mirrored in a language read from right to left.
  final bool? isTextDirectionMatched;

  /// Whether the colors of the image are inverted.
  final bool? isColorInverted;

  /// The values given, the others left unset.
  const ImagePaint({
    required this.image,
    this.fit,
    this.alignment,
    this.repeat,
    this.opacity,
    this.colorFilter,
    this.centerSlice,
    this.scale,
    this.filterQuality,
    this.isAntiAliased,
    this.isTextDirectionMatched,
    this.isColorInverted,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  ImagePaint copyWith({
    ImageProvider? image,
    BoxFit? Function()? fit,
    AlignmentGeometry? Function()? alignment,
    ImageRepeat? Function()? repeat,
    double? Function()? opacity,
    ColorFilter? Function()? colorFilter,
    Rect? Function()? centerSlice,
    double? Function()? scale,
    FilterQuality? Function()? filterQuality,
    bool? Function()? isAntiAliased,
    bool? Function()? isTextDirectionMatched,
    bool? Function()? isColorInverted,
  }) => ImagePaint(
    image: image ?? this.image,
    fit: fit == null ? this.fit : fit(),
    alignment: alignment == null ? this.alignment : alignment(),
    repeat: repeat == null ? this.repeat : repeat(),
    opacity: opacity == null ? this.opacity : opacity(),
    colorFilter: colorFilter == null ? this.colorFilter : colorFilter(),
    centerSlice: centerSlice == null ? this.centerSlice : centerSlice(),
    scale: scale == null ? this.scale : scale(),
    filterQuality: filterQuality == null ? this.filterQuality : filterQuality(),
    isAntiAliased: isAntiAliased == null ? this.isAntiAliased : isAntiAliased(),
    isTextDirectionMatched: isTextDirectionMatched == null ? this.isTextDirectionMatched : isTextDirectionMatched(),
    isColorInverted: isColorInverted == null ? this.isColorInverted : isColorInverted(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  ImagePaint merge(ImagePaint? other) => other == null
      ? this
      : ImagePaint(
          image: other.image,
          fit: other.fit ?? fit,
          alignment: other.alignment ?? alignment,
          repeat: other.repeat ?? repeat,
          opacity: other.opacity ?? opacity,
          colorFilter: other.colorFilter ?? colorFilter,
          centerSlice: other.centerSlice ?? centerSlice,
          scale: other.scale ?? scale,
          filterQuality: other.filterQuality ?? filterQuality,
          isAntiAliased: other.isAntiAliased ?? isAntiAliased,
          isTextDirectionMatched: other.isTextDirectionMatched ?? isTextDirectionMatched,
          isColorInverted: other.isColorInverted ?? isColorInverted,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'image', value: image)
    ..value(name: 'fit', value: fit)
    ..value(name: 'alignment', value: alignment)
    ..value(name: 'repeat', value: repeat)
    ..value(name: 'opacity', value: opacity)
    ..value(name: 'colorFilter', value: colorFilter)
    ..value(name: 'centerSlice', value: centerSlice)
    ..value(name: 'scale', value: scale)
    ..value(name: 'filterQuality', value: filterQuality)
    ..value(name: 'isAntiAliased', value: isAntiAliased)
    ..value(name: 'isTextDirectionMatched', value: isTextDirectionMatched)
    ..value(name: 'isColorInverted', value: isColorInverted);
}
