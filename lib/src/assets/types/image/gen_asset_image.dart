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

/// An image of the app: a `.png`, `.jpg`, `.jpeg`, `.webp`, `.gif`, `.bmp`
/// or `.wbmp` file of `Assets`, which builds its own widget.
///
/// The generated getter gives one of these instead of a path, so a screen
/// writes what it means, and the editor completes the options of the
/// image:
///
/// ```dart
/// Assets.images.logo.image(height: 48, fit: BoxFit.contain);
/// ```
///
/// [provider] gives the image to a widget that takes an `ImageProvider`,
/// such as a `DecorationImage` or a `CircleAvatar`, and [precache] loads it
/// before the screen that shows it. [path] still gives the path, for an API
/// that takes one.
final class GenAssetImage with Parity {
  /// The image, from the root of the app (`assets/images/logo.png`).
  final String path;

  /// The image at [path].
  const GenAssetImage(this.path);

  /// The image as an `ImageProvider`, for a widget that takes one.
  ///
  /// ```dart
  /// CircleAvatar(backgroundImage: Assets.images.avatar.provider);
  /// ```
  AssetImage get provider => AssetImage(path);

  /// The widget that shows this image, with the options of `Image.asset`.
  ///
  /// The resolution variants next to it (`2.0x/logo.png`) are picked for
  /// the screen, as `Image.asset` does. [cacheWidth] and [cacheHeight]
  /// decode a large image at the size it is shown, to save memory, and
  /// [bundle] loads it from another bundle than the one of the app, as a
  /// test may.
  ///
  /// ```dart
  /// Assets.images.banner.image(width: 320, fit: BoxFit.cover);
  /// ```
  Image image({
    Key? key,
    double? width,
    double? height,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    Color? color,
    BlendMode? colorBlendMode,
    Animation<double>? opacity,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    bool isAntiAlias = false,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    AssetBundle? bundle,
  }) => Image.asset(
    path,
    key: key,
    width: width,
    height: height,
    fit: fit,
    alignment: alignment,
    color: color,
    colorBlendMode: colorBlendMode,
    opacity: opacity,
    semanticLabel: semanticLabel,
    excludeFromSemantics: excludeFromSemantics,
    repeat: repeat,
    centerSlice: centerSlice,
    matchTextDirection: matchTextDirection,
    gaplessPlayback: gaplessPlayback,
    isAntiAlias: isAntiAlias,
    filterQuality: filterQuality,
    cacheWidth: cacheWidth,
    cacheHeight: cacheHeight,
    frameBuilder: frameBuilder,
    errorBuilder: errorBuilder,
    bundle: bundle,
  );

  /// Loads this image into the image cache, so that the screen that shows
  /// it draws it at once, without a blank frame.
  ///
  /// Call it before the screen opens, from a widget above it:
  ///
  /// ```dart
  /// await Assets.images.onboarding.precache(context);
  /// ```
  Future<void> precache(BuildContext context) =>
      precacheImage(provider, context);

  @override
  void props(ParityProps props) => props.value('path', path);
}
