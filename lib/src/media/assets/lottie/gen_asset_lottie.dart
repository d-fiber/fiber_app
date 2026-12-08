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

import 'package:fiber_parity/parity.dart';
import 'package:flutter/widgets.dart';
import 'package:lottie/lottie.dart';

/// A Lottie animation of the app: a `.lottie` archive, or a `.json` file
/// exported by After Effects or LottieFiles, which plays itself.
///
/// The generator tells an animation from a JSON file of data by its
/// content, so the getter of an animation plays it instead of decoding
/// it:
///
/// ```dart
/// Assets.animations.confetti.lottie(height: 120);
/// Assets.animations.loader.lottie(repeat: false, onLoaded: print);
/// ```
///
/// It plays in a loop by default. To drive it, give an `AnimationController`
/// as [lottie]'s `controller`, and set its duration from `onLoaded`.
/// [path] still gives the path, for an API that takes one.
final class GenAssetLottie with Parity {
  /// The animation, from the root of the app
  /// (`assets/animations/confetti.json`).
  final String path;

  /// The animation at [path].
  const GenAssetLottie(this.path);

  /// The widget that plays this animation.
  ///
  /// Without [controller], it plays as soon as it loads, in a loop unless
  /// [repeat] is `false`, and [isAnimated] `false` shows its first frame.
  /// With [controller], the controller drives it: [onLoaded] gives the
  /// duration of the animation, to set on the controller. [errorBuilder]
  /// shows something when the file cannot be read, and [bundle] loads it
  /// from another bundle than the one of the app, as a test may.
  ///
  /// ```dart
  /// Assets.animations.success.lottie(
  ///   controller: controller,
  ///   onLoaded: (duration) => controller
  ///     ..duration = duration
  ///     ..forward(),
  /// );
  /// ```
  Widget lottie({
    Key? key,
    double? width,
    double? height,
    BoxFit? fit,
    AlignmentGeometry? alignment,
    Animation<double>? controller,
    bool? isAnimated,
    bool? repeat,
    bool? reverse,
    ValueChanged<Duration>? onLoaded,
    ImageErrorWidgetBuilder? errorBuilder,
    AssetBundle? bundle,
  }) => Lottie.asset(
    path,
    key: key,
    width: width,
    height: height,
    fit: fit,
    alignment: alignment,
    controller: controller,
    animate: isAnimated,
    repeat: repeat,
    reverse: reverse,
    onLoaded: onLoaded == null
        ? null
        : (composition) => onLoaded(composition.duration),
    errorBuilder: errorBuilder,
    bundle: bundle,
  );

  @override
  void props(ParityProps props) => props.value('path', path);
}
