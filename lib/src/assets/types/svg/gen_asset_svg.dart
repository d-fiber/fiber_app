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
import 'package:flutter_svg/flutter_svg.dart';

/// A vector image of the app: a `.svg` file of `Assets`, which builds its
/// own widget.
///
/// Flutter does not draw SVG files by itself: this class draws them, so a
/// screen needs no other package, and an icon keeps sharp at any size.
///
/// ```dart
/// Assets.icons.cart.svg(width: 24, color: Colors.indigo);
/// ```
///
/// [precache] loads it before the screen that shows it. [path] still gives
/// the path, for an API that takes one.
final class GenAssetSvg with Parity {
  /// The image, from the root of the app (`assets/icons/cart.svg`).
  final String path;

  /// The SVG image at [path].
  const GenAssetSvg(this.path);

  /// The widget that draws this image.
  ///
  /// [color] paints the shapes of the image in one color, as an icon
  /// takes the color of its theme: [colorBlendMode] says how, and the
  /// default keeps the shapes and replaces their colors. [placeholderBuilder]
  /// shows something while the file loads, and [errorBuilder] when it
  /// cannot be drawn. [bundle] loads it from another bundle than the one of
  /// the app, as a test may.
  ///
  /// ```dart
  /// Assets.images.logo.svg(height: 48, fit: BoxFit.contain);
  /// ```
  Widget svg({
    Key? key,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    Color? color,
    BlendMode colorBlendMode = BlendMode.srcIn,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    bool matchTextDirection = false,
    bool allowDrawingOutsideViewBox = false,
    Clip clipBehavior = Clip.hardEdge,
    WidgetBuilder? placeholderBuilder,
    Widget Function(BuildContext context, Object error, StackTrace stackTrace)?
    errorBuilder,
    AssetBundle? bundle,
  }) => SvgPicture.asset(
    path,
    key: key,
    width: width,
    height: height,
    fit: fit,
    alignment: alignment,
    colorFilter: color == null ? null : ColorFilter.mode(color, colorBlendMode),
    semanticsLabel: semanticsLabel,
    excludeFromSemantics: excludeFromSemantics,
    matchTextDirection: matchTextDirection,
    allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
    clipBehavior: clipBehavior,
    placeholderBuilder: placeholderBuilder,
    errorBuilder: errorBuilder,
    bundle: bundle,
  );

  /// Loads and parses this image ahead, so that the screen that shows it
  /// draws it at once, without a blank frame.
  ///
  /// [bundle] is the one given to [svg], if any. Call it before the screen
  /// opens, from a widget above it:
  ///
  /// ```dart
  /// await Assets.icons.cart.precache(context);
  /// ```
  Future<void> precache(BuildContext context, {AssetBundle? bundle}) =>
      SvgAssetLoader(path, assetBundle: bundle).loadBytes(context);

  @override
  void props(ParityProps props) => props.value('path', path);
}
