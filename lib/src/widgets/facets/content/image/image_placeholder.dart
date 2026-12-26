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
import 'package:fiber_app/src/values/design/color/shimmer.dart';
import 'package:fiber_app/src/values/design/motion/motion_spec.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// What shows in place of an image while it loads, or when it fails.
///
/// ```dart
/// ImageFacet(placeholder: ShimmerPlaceholder(shimmer: Shimmer(period: Duration(seconds: 1))));
/// ```
///
/// The list of placeholders is closed: an app switches on them.
sealed class ImagePlaceholder with Parity {
  /// A imageplaceholder of its own kind.
  const ImagePlaceholder();
}

/// Nothing: the room of the image stays empty.
final class NoPlaceholder extends ImagePlaceholder {
  /// The one value of its kind.
  const NoPlaceholder();

  @override
  void props(ParityProps props) {}
}

/// A fill in the room of the image.
final class FillPlaceholder extends ImagePlaceholder {
  /// What the room is painted with.
  final Fill? fill;

  /// The values given, the others left unset.
  const FillPlaceholder({this.fill});

  /// These values with those given changed; a function given sets its value, to null too.
  FillPlaceholder copyWith({Fill? Function()? fill}) => FillPlaceholder(fill: fill == null ? this.fill : fill());

  @override
  void props(ParityProps props) => props..value('fill', fill);
}

/// A shimmer in the room of the image.
final class ShimmerPlaceholder extends ImagePlaceholder {
  /// The shimmer.
  final Shimmer? shimmer;

  /// The values given, the others left unset.
  const ShimmerPlaceholder({this.shimmer});

  /// These values with those given changed; a function given sets its value, to null too.
  ShimmerPlaceholder copyWith({Shimmer? Function()? shimmer}) =>
      ShimmerPlaceholder(shimmer: shimmer == null ? this.shimmer : shimmer());

  @override
  void props(ParityProps props) => props..value('shimmer', shimmer);
}

/// A blurred preview of the image, read from the hash the image is given.
final class BlurredPlaceholder extends ImagePlaceholder {
  /// How the preview fades into the image.
  final MotionSpec? fadeMotion;

  /// The values given, the others left unset.
  const BlurredPlaceholder({this.fadeMotion});

  /// These values with those given changed; a function given sets its value, to null too.
  BlurredPlaceholder copyWith({MotionSpec? Function()? fadeMotion}) =>
      BlurredPlaceholder(fadeMotion: fadeMotion == null ? this.fadeMotion : fadeMotion());

  @override
  void props(ParityProps props) => props..value('fadeMotion', fadeMotion);
}

/// An icon in the room of the image, such as for an image that failed.
final class IconPlaceholder extends ImagePlaceholder {
  /// The color of the icon.
  final Color? color;

  /// The size of the icon.
  final double? size;

  /// What the room is painted with under the icon.
  final Fill? fill;

  /// The values given, the others left unset.
  const IconPlaceholder({this.color, this.size, this.fill});

  /// These values with those given changed; a function given sets its value, to null too.
  IconPlaceholder copyWith({Color? Function()? color, double? Function()? size, Fill? Function()? fill}) =>
      IconPlaceholder(
        color: color == null ? this.color : color(),
        size: size == null ? this.size : size(),
        fill: fill == null ? this.fill : fill(),
      );

  @override
  void props(ParityProps props) => props
    ..value('color', color)
    ..value('size', size)
    ..value('fill', fill);
}

/// The initials of a name in the room of the image, as an avatar.
final class InitialsPlaceholder extends ImagePlaceholder {
  /// The style of the initials.
  final TextStyle? textStyle;

  /// What the room is painted with under the initials.
  final Fill? fill;

  /// The values given, the others left unset.
  const InitialsPlaceholder({this.textStyle, this.fill});

  /// These values with those given changed; a function given sets its value, to null too.
  InitialsPlaceholder copyWith({TextStyle? Function()? textStyle, Fill? Function()? fill}) => InitialsPlaceholder(
    textStyle: textStyle == null ? this.textStyle : textStyle(),
    fill: fill == null ? this.fill : fill(),
  );

  @override
  void props(ParityProps props) => props
    ..value('textStyle', textStyle)
    ..value('fill', fill);
}
