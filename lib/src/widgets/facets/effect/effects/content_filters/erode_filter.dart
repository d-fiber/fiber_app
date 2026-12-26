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

/// An erosion, which shrinks every shape.
final class ErodeFilter extends ContentFilter {
  /// How much a shape shrinks across, in logical pixels.
  final double radiusX;

  /// How much a shape shrinks down, in logical pixels.
  final double radiusY;

  /// An erosion of [radiusX] across and [radiusY] down.
  const ErodeFilter({required this.radiusX, required this.radiusY});

  @override
  ui.ImageFilter toImageFilter() => ui.ImageFilter.erode(radiusX: radiusX, radiusY: radiusY);

  /// This filter with the values given changed.
  ErodeFilter copyWith({double? radiusX, double? radiusY}) =>
      ErodeFilter(radiusX: radiusX ?? this.radiusX, radiusY: radiusY ?? this.radiusY);

  @override
  void props(ParityProps props) => props
    ..value(name: 'radiusX', value: radiusX)
    ..value(name: 'radiusY', value: radiusY);
}
