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

/// A shadow of the silhouette of what is drawn.
///
/// Until Fiber draws it, the filter leaves the content as it is, with no
/// shadow.
final class DropShadowFilter extends ContentFilter {
  /// The color of the shadow.
  final Color color;

  /// How far the shadow falls, in logical pixels; right under the content
  /// when null.
  final Offset? offset;

  /// How soft the shadow is, in logical pixels; sharp when null.
  final double? blurSigma;

  /// A shadow of [color].
  const DropShadowFilter({required this.color, this.offset, this.blurSigma});

  @override
  ui.ImageFilter toImageFilter() => ui.ImageFilter.matrix(Matrix4.identity().storage);

  /// This filter with the values given changed; a function given sets its
  /// value, to null too.
  DropShadowFilter copyWith({Color? color, Offset? Function()? offset, double? Function()? blurSigma}) =>
      DropShadowFilter(
        color: color ?? this.color,
        offset: offset == null ? this.offset : offset(),
        blurSigma: blurSigma == null ? this.blurSigma : blurSigma(),
      );

  @override
  void props(ParityProps props) => props
    ..value(name: 'color', value: color)
    ..value(name: 'offset', value: offset)
    ..value(name: 'blurSigma', value: blurSigma);
}
