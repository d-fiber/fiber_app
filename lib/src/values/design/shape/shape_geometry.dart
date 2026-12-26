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
import 'dart:ui';

/// The vertices of a regular polygon or of a star of [count] outer points,
/// centered in a square of side 2 around the origin, the first point at the
/// top, turned by [rotationTurns] clockwise.
///
/// With [innerRadiusRatio], a star: an inner vertex sits between every two
/// outer ones, at that share of the outer radius.
List<Offset> regularVertices({required int count, double rotationTurns = 0, double? innerRadiusRatio}) {
  final vertices = <Offset>[];
  final steps = innerRadiusRatio == null ? count : count * 2;
  for (var index = 0; index < steps; index++) {
    final angle = -math.pi / 2 + rotationTurns * 2 * math.pi + index * 2 * math.pi / steps;
    final radius = innerRadiusRatio != null && index.isOdd ? innerRadiusRatio : 1.0;
    vertices.add(Offset(math.cos(angle) * radius, math.sin(angle) * radius));
  }
  return vertices;
}

/// [vertices] placed in [rect]: centered and as large as fits a circle of
/// the rect, then stretched toward the edges of [rect] by [squash], from 0,
/// as drawn, to 1, touching every edge.
List<Offset> fitVertices({required List<Offset> vertices, required Rect rect, double squash = 0}) {
  final radius = math.min(rect.width, rect.height) / 2;
  final placed = vertices.map((vertex) => rect.center + vertex * radius).toList();
  if (squash <= 0 || placed.isEmpty) return placed;
  var left = placed.first.dx;
  var right = left;
  var top = placed.first.dy;
  var bottom = top;
  for (final point in placed) {
    left = math.min(left, point.dx);
    right = math.max(right, point.dx);
    top = math.min(top, point.dy);
    bottom = math.max(bottom, point.dy);
  }
  final width = right - left;
  final height = bottom - top;
  return placed
      .map(
        (point) => Offset(
          width <= 0 ? point.dx : _lerp(a: point.dx, b: rect.left + (point.dx - left) / width * rect.width, t: squash),
          height <= 0 ? point.dy : _lerp(a: point.dy, b: rect.top + (point.dy - top) / height * rect.height, t: squash),
        ),
      )
      .toList();
}

/// [points], each a share of [rect] from (0, 0) at the top left to (1, 1) at
/// the bottom right, placed in [rect].
List<Offset> unitVertices({required List<Offset> points, required Rect rect}) =>
    points.map((point) => Offset(rect.left + point.dx * rect.width, rect.top + point.dy * rect.height)).toList();

/// A closed outline through [vertices], each corner rounded.
///
/// The corner of each vertex reaches [roundings] of the way, from 0, sharp,
/// to 1, as far as half of its shorter side allows; [smoothing], from 0 to
/// 1, stretches each curve along its sides so that it flows into them.
Path roundedPolygon({required List<Offset> vertices, required List<double> roundings, double smoothing = 0}) {
  final path = Path();
  final count = vertices.length;
  if (count < 3) return path;
  for (var index = 0; index < count; index++) {
    final vertex = vertices[index];
    final previous = vertices[(index - 1 + count) % count];
    final next = vertices[(index + 1) % count];
    final toPrevious = previous - vertex;
    final toNext = next - vertex;
    final shortest = math.min(toPrevious.distance, toNext.distance) / 2;
    final rounding = (index < roundings.length ? roundings[index] : 0.0).clamp(0.0, 1.0);
    final reach = math.min(shortest * rounding * (1 + smoothing), shortest);
    final start = vertex + _unit(toPrevious) * reach;
    final end = vertex + _unit(toNext) * reach;
    if (index == 0) {
      path.moveTo(start.dx, start.dy);
    } else {
      path.lineTo(start.dx, start.dy);
    }
    if (reach <= 0) continue;
    final handle = 0.55 + 0.45 * smoothing.clamp(0.0, 1.0);
    final first = start + (vertex - start) * handle;
    final second = end + (vertex - end) * handle;
    path.cubicTo(first.dx, first.dy, second.dx, second.dy, end.dx, end.dy);
  }
  return path..close();
}

/// A rectangle whose corners, top left, top right, bottom right and bottom
/// left, are rounded by [radii] in logical pixels with [smoothing].
Path smoothRectangle({required Rect rect, required List<double> radii, required double smoothing}) {
  final corners = <Offset>[rect.topLeft, rect.topRight, rect.bottomRight, rect.bottomLeft];
  final half = math.min(rect.width, rect.height) / 2;
  final roundings = <double>[
    for (final radius in radii)
      if (half <= 0) 0 else (radius / half).clamp(0.0, 1.0),
  ];
  return roundedPolygon(vertices: corners, roundings: roundings, smoothing: smoothing);
}

/// A closed smooth curve through [points], with no corner.
Path smoothClosedCurve(List<Offset> points) {
  final path = Path();
  final count = points.length;
  if (count < 3) return path;
  path.moveTo(points.first.dx, points.first.dy);
  for (var index = 0; index < count; index++) {
    final before = points[(index - 1 + count) % count];
    final from = points[index];
    final to = points[(index + 1) % count];
    final after = points[(index + 2) % count];
    final first = from + (to - before) / 6;
    final second = to - (after - from) / 6;
    path.cubicTo(first.dx, first.dy, second.dx, second.dy, to.dx, to.dy);
  }
  return path..close();
}

/// [count] points spread evenly along the outline of [path], starting from
/// the point nearest to the top center of its bounds.
List<Offset> samplePath({required Path path, required int count}) {
  final metrics = path.computeMetrics().toList();
  final total = metrics.fold<double>(0, (sum, metric) => sum + metric.length);
  if (total <= 0) {
    final center = path.getBounds().center;
    return List<Offset>.filled(count, center);
  }
  final points = <Offset>[];
  for (var index = 0; index < count; index++) {
    var distance = total * index / count;
    for (final metric in metrics) {
      if (distance <= metric.length) {
        points.add(metric.getTangentForOffset(distance)?.position ?? Offset.zero);
        break;
      }
      distance -= metric.length;
    }
  }
  final bounds = path.getBounds();
  final topCenter = Offset(bounds.center.dx, bounds.top);
  var nearest = 0;
  for (var index = 1; index < points.length; index++) {
    if ((points[index] - topCenter).distance < (points[nearest] - topCenter).distance) nearest = index;
  }
  return <Offset>[...points.sublist(nearest), ...points.sublist(0, nearest)];
}

/// A closed outline through [points], as straight segments.
Path polygonPath(List<Offset> points) => Path()..addPolygon(points, true);

/// A pseudo-random number from 0 to 1, the same for the same [seed] and
/// [index].
double seededRandom({required int seed, required int index}) {
  var value = (seed * 1103515245 + index * 12345 + 0x9E3779B9) & 0x7fffffff;
  value = (value ^ (value >> 13)) * 1274126177 & 0x7fffffff;
  return (value % 10000) / 10000;
}

Offset _unit(Offset offset) => offset.distance == 0 ? Offset.zero : offset / offset.distance;

double _lerp({required double a, required double b, required double t}) => a + (b - a) * t;
