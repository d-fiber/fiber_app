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

part of '../fill.dart';

/// A fill blended with what lies under it.
final class BlendedFill extends Fill {
  /// The fill.
  final Fill fill;

  /// How the fill blends with what lies under it, such as multiply or screen.
  final BlendMode blendMode;

  /// The opacity of the fill, from 0 to 1; opaque when null.
  final double? opacity;

  /// [fill] blended by [blendMode].
  const BlendedFill({required this.fill, required this.blendMode, this.opacity});

  @override
  bool get isVisible => fill.isVisible && (opacity ?? 1) > 0;

  /// These values with those given changed; a function given sets its
  /// value, to null too.
  BlendedFill copyWith({Fill? fill, BlendMode? blendMode, double? Function()? opacity}) => BlendedFill(
    fill: fill ?? this.fill,
    blendMode: blendMode ?? this.blendMode,
    opacity: opacity == null ? this.opacity : opacity(),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'fill', value: fill)
    ..value(name: 'blendMode', value: blendMode)
    ..value(name: 'opacity', value: opacity);
}
