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

part of '../content_filter.dart';

/// A blur.
final class BlurFilter extends ContentFilter {
  /// The blur across, in logical pixels.
  final double sigmaX;

  /// The blur down, in logical pixels.
  final double sigmaY;

  /// How the edges are filled, the edges stretched when null.
  final TileMode? tileMode;

  /// A blur of [sigmaX] across and [sigmaY] down.
  const BlurFilter({required this.sigmaX, required this.sigmaY, this.tileMode});

  @override
  ui.ImageFilter toImageFilter() => ui.ImageFilter.blur(sigmaX: sigmaX, sigmaY: sigmaY, tileMode: tileMode);

  /// This filter with the values given changed.
  BlurFilter copyWith({double? sigmaX, double? sigmaY, TileMode? Function()? tileMode}) => BlurFilter(
    sigmaX: sigmaX ?? this.sigmaX,
    sigmaY: sigmaY ?? this.sigmaY,
    tileMode: tileMode == null ? this.tileMode : tileMode(),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'sigmaX', value: sigmaX)
    ..value(name: 'sigmaY', value: sigmaY)
    ..value(name: 'tileMode', value: tileMode);
}
