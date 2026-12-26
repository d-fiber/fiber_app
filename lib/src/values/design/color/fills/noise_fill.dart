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

/// A grain laid over a fill.
///
/// Until Fiber draws the grain, the fill shows [base] alone.
final class NoiseFill extends Fill {
  /// How strong the grain is, from 0, none, to 1, full.
  final double? opacity;

  /// How large a grain is, in logical pixels.
  final double? scale;

  /// Whether the grain is grey rather than colored.
  final bool? isMonochrome;

  /// The seed of the grain: two fills with the same seed draw the same grain.
  final int? seed;

  /// The fill under the grain, nothing when null.
  final Fill? base;

  /// Each value left unset unless given.
  const NoiseFill({this.opacity, this.scale, this.isMonochrome, this.seed, this.base});

  @override
  bool get isVisible => (opacity ?? 0) > 0 || (base?.isVisible ?? false);

  /// These values with those given changed; a function given sets its
  /// value, to null too.
  NoiseFill copyWith({
    double? Function()? opacity,
    double? Function()? scale,
    bool? Function()? isMonochrome,
    int? Function()? seed,
    Fill? Function()? base,
  }) => NoiseFill(
    opacity: opacity == null ? this.opacity : opacity(),
    scale: scale == null ? this.scale : scale(),
    isMonochrome: isMonochrome == null ? this.isMonochrome : isMonochrome(),
    seed: seed == null ? this.seed : seed(),
    base: base == null ? this.base : base(),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'opacity', value: opacity)
    ..value(name: 'scale', value: scale)
    ..value(name: 'isMonochrome', value: isMonochrome)
    ..value(name: 'seed', value: seed)
    ..value(name: 'base', value: base);
}
