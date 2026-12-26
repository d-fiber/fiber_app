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

/// A matrix applied to what is drawn.
final class MatrixFilter extends ContentFilter {
  /// The sixteen values of the 4 by 4 matrix, in column order.
  final List<double> matrix4;

  /// How finely the result is sampled, low when null.
  final FilterQuality? filterQuality;

  /// The matrix [matrix4].
  const MatrixFilter({required this.matrix4, this.filterQuality});

  @override
  ui.ImageFilter toImageFilter() =>
      ui.ImageFilter.matrix(Float64List.fromList(matrix4), filterQuality: filterQuality ?? FilterQuality.low);

  /// This filter with the values given changed.
  MatrixFilter copyWith({List<double>? matrix4, FilterQuality? Function()? filterQuality}) => MatrixFilter(
    matrix4: matrix4 ?? this.matrix4,
    filterQuality: filterQuality == null ? this.filterQuality : filterQuality(),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'matrix4', value: matrix4)
    ..value(name: 'filterQuality', value: filterQuality);
}
