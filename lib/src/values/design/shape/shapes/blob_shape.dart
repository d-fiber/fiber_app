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

part of '../shape.dart';

/// A round organic shape, different for each seed, such as a blob behind an
/// illustration.
final class BlobShape extends Shape {
  /// The seed of the shape: two blobs with the same seed are the same.
  final int seed;

  /// The number of bumps, 3 or more; 8 when null.
  final int? points;

  /// How uneven the bumps are, from 0, a circle, to 1; 0.3 when null.
  final double? irregularity;

  /// A blob of [seed].
  const BlobShape({required this.seed, this.points, this.irregularity});

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) {
    final count = math.max(3, points ?? 8);
    final irregularity = (this.irregularity ?? 0.3).clamp(0.0, 1.0);
    final unit = <Offset>[
      for (var index = 0; index < count; index++)
        Offset.fromDirection(
          -math.pi / 2 + index * 2 * math.pi / count,
          1 - irregularity * seededRandom(seed: seed, index: index),
        ),
    ];
    return fitPath(path: smoothClosedCurve(unit), rect: rect);
  }

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  BlobShape copyWith({int? seed, int? Function()? points, double? Function()? irregularity}) => BlobShape(
    seed: seed ?? this.seed,
    points: points == null ? this.points : points(),
    irregularity: irregularity == null ? this.irregularity : irregularity(),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'seed', value: seed)
    ..value(name: 'points', value: points)
    ..value(name: 'irregularity', value: irregularity);
}
