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

import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Paints the burst of an icon that plays `IconAnimation.particles`: a ring
/// that grows out of the icon and thins out, and two rings of seven dots
/// that fly out to twice the size of the icon, shrink and fade.
///
/// ```text
///      .   o   .
///   o    (   )    o     the ring reaches 75 % of the icon past its center,
///      .  <3   .        the dots its whole size
///   o    (   )    o
///      .   o   .
/// ```
///
/// It paints around the center of its box, past its edges, so that the
/// icon keeps its own size while the burst plays. Nothing is painted at
/// [progress] 0 and 1.
final class IconParticlesPainter extends CustomPainter {
  /// The number of dots on each ring.
  static const int _dotsPerRing = 7;

  /// The angle between two dots of a ring, in radians.
  static const double _step = 2 * math.pi / _dotsPerRing;

  /// How far the burst has gone, from 0 to 1.
  final double progress;

  /// The color of the ring and of one dot in two, the other dots in a
  /// lighter shade of it.
  final Color color;

  /// The burst at [progress], in [color].
  const IconParticlesPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0 || progress >= 1) return;
    final center = size.center(Offset.zero);
    final reach = size.shortestSide;
    _paintRing(canvas: canvas, center: center, radius: reach * 0.75);
    _paintDots(canvas: canvas, center: center, reach: reach);
  }

  @override
  bool shouldRepaint(IconParticlesPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;

  /// The ring: its outer edge grows over the first 30 % while its inner
  /// edge catches up from 20 to 50 %, leaving a stroke that thins out and
  /// pales.
  void _paintRing({required Canvas canvas, required Offset center, required double radius}) {
    final outer = 0.1 + 0.9 * Curves.ease.transform(_within(begin: 0, end: 0.3));
    final inner = 0.2 + 0.8 * Curves.ease.transform(_within(begin: 0.2, end: 0.5));
    final width = (outer - inner) * radius;
    if (width <= 0) return;
    final paleness = _within(begin: 0.15, end: 0.3) * 0.8;
    canvas.drawCircle(
      center,
      (outer + inner) / 2 * radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..color = Color.lerp(color, const Color(0xFFFFFFFF), paleness)!,
    );
  }

  /// The two rings of dots, the inner one half a step behind the outer one.
  void _paintDots({required Canvas canvas, required Offset center, required double reach}) {
    final flight = Curves.decelerate.transform(_within(begin: 0.1, end: 1));
    final dot = reach * 0.1;
    final outerRadius = (reach - dot * 2) * flight;
    final innerRadius = outerRadius * 0.8;
    final outerDot = dot * (1 - _within(begin: 0.7, end: 1));
    final innerDot = dot * (1 - _within(begin: 0.2, end: 1));
    final alpha = 1 - _within(begin: 0.6, end: 1);
    final paints = <Paint>[
      Paint()..color = color.withValues(alpha: alpha),
      Paint()..color = Color.lerp(color, const Color(0xFFFFFFFF), 0.5)!.withValues(alpha: alpha),
    ];
    for (var index = 0; index < _dotsPerRing; index++) {
      final angle = _step * index - math.pi / 2;
      canvas
        ..drawCircle(center + Offset.fromDirection(angle, outerRadius), outerDot, paints[index % 2])
        ..drawCircle(center + Offset.fromDirection(angle + _step / 2, innerRadius), innerDot, paints[(index + 1) % 2]);
    }
  }

  /// How far [progress] is between [begin] and [end], from 0 before [begin]
  /// to 1 after [end].
  double _within({required double begin, required double end}) =>
      ((progress - begin) / (end - begin)).clamp(0, 1).toDouble();
}
