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
import 'dart:ui' as ui;

import 'package:fiber_app/src/values/design/color/fill.dart';
import 'package:fiber_app/src/values/design/color/image_paint.dart';
import 'package:fiber_app/src/values/design/color/pattern_kind.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The images the fills of a surface paint, each loaded once and kept until the surface goes.
///
/// An image arrives after the first frame: [onChanged] asks the surface to paint again once it has.
///
/// ```dart
/// late final SurfaceImages _images = SurfaceImages(onChanged: () => setState(() {}));
/// ```
@internal
final class SurfaceImages {
  /// Called once an image is ready to paint.
  final VoidCallback onChanged;
  final Map<ImagePaint, DecorationImagePainter> _painters = <ImagePaint, DecorationImagePainter>{};

  /// No image loaded yet.
  SurfaceImages(this.onChanged);

  /// The painter of [image], loaded on the first call.
  DecorationImagePainter painterOf(ImagePaint image) => _painters.putIfAbsent(
    image,
    () => DecorationImage(
      image: image.image,
      fit: image.fit,
      alignment: image.alignment ?? Alignment.center,
      repeat: image.repeat ?? ImageRepeat.noRepeat,
      opacity: image.opacity ?? 1,
      colorFilter: image.colorFilter,
      centerSlice: image.centerSlice,
      scale: image.scale ?? 1,
      filterQuality: image.filterQuality ?? FilterQuality.medium,
      isAntiAlias: image.isAntiAliased ?? false,
      matchTextDirection: image.isTextDirectionMatched ?? false,
      invertColors: image.isColorInverted ?? false,
    ).createPainter(onChanged),
  );

  /// Lets go of every image.
  void dispose() {
    for (final painter in _painters.values) {
      painter.dispose();
    }
    _painters.clear();
  }
}

/// Paints [fill] inside [path], whose bounds are [rect], under the blend [blendMode] when given.
///
/// A mesh is drawn as triangles whose colors blend from point to point, and a shader as its fallback, until Fiber
/// draws them with shaders.
///
/// ```dart
/// paintFill(canvas, fill: look.fill!, path: path, rect: rect, textDirection: TextDirection.ltr, images: images);
/// ```
@internal
void paintFill({
  required Canvas canvas,
  required Fill fill,
  required Path path,
  required Rect rect,
  required TextDirection textDirection,
  required SurfaceImages images,
  BlendMode? blendMode,
}) {
  if (!fill.isVisible || rect.isEmpty) return;
  Paint paint() => Paint()..blendMode = blendMode ?? BlendMode.srcOver;
  switch (fill) {
    case NoFill():
      return;
    case ColorFill(:final color):
      canvas.drawPath(path, paint()..color = color);
    case GradientFill():
      canvas.drawPath(path, paint()..shader = fill.resolvedGradient.createShader(rect, textDirection: textDirection));
    case ImageFill(:final image):
      canvas
        ..save()
        ..clipPath(path);
      images
          .painterOf(image)
          .paint(canvas, rect, path, ImageConfiguration(size: rect.size, textDirection: textDirection));
      canvas.restore();
    case LayeredFill(:final layers):
      for (final layer in layers) {
        paintFill(
          canvas: canvas,
          fill: layer,
          path: path,
          rect: rect,
          textDirection: textDirection,
          images: images,
          blendMode: blendMode,
        );
      }
    case MeshFill(:final mesh):
      if (!mesh.isComplete) {
        canvas.drawPath(path, paint()..color = mesh.colors.isEmpty ? const Color(0x00000000) : mesh.colors.first);
        return;
      }
      canvas
        ..save()
        ..clipPath(path)
        ..drawVertices(_meshVertices(fill: fill, rect: rect), blendMode ?? BlendMode.srcOver, Paint())
        ..restore();
    case NoiseFill(:final base):
      if (base != null) {
        paintFill(
          canvas: canvas,
          fill: base,
          path: path,
          rect: rect,
          textDirection: textDirection,
          images: images,
          blendMode: blendMode,
        );
      }
      _paintNoise(canvas: canvas, fill: fill, path: path, rect: rect);
    case PatternFill():
      _paintPattern(canvas: canvas, fill: fill, path: path, rect: rect, blendMode: blendMode);
    case ShaderFill(:final fallback):
      paintFill(
        canvas: canvas,
        fill: fallback,
        path: path,
        rect: rect,
        textDirection: textDirection,
        images: images,
        blendMode: blendMode,
      );
    case BlendedFill(fill: final inner, blendMode: final mode, :final opacity):
      canvas.saveLayer(
        rect,
        Paint()
          ..blendMode = mode
          ..color = Color.fromRGBO(0, 0, 0, opacity ?? 1),
      );
      paintFill(canvas: canvas, fill: inner, path: path, rect: rect, textDirection: textDirection, images: images);
      canvas.restore();
  }
}

/// A paint that strokes or fills with [fill]: its color, or a shader over [rect] for a gradient; the first color of
/// any other fill, so that a line drawn with a pattern or an image still shows.
@internal
Paint paintOf({required Fill fill, required Rect rect, required TextDirection textDirection}) => switch (fill) {
  ColorFill(:final color) => Paint()..color = color,
  GradientFill() => Paint()..shader = fill.resolvedGradient.createShader(rect, textDirection: textDirection),
  LayeredFill(:final layers) when layers.isNotEmpty => paintOf(
    fill: layers.last,
    rect: rect,
    textDirection: textDirection,
  ),
  ShaderFill(:final fallback) => paintOf(fill: fallback, rect: rect, textDirection: textDirection),
  BlendedFill(fill: final inner) => paintOf(fill: inner, rect: rect, textDirection: textDirection),
  PatternFill(:final color) => Paint()..color = color,
  MeshFill(:final mesh) when mesh.colors.isNotEmpty => Paint()..color = mesh.colors.first,
  NoiseFill(:final base?) => paintOf(fill: base, rect: rect, textDirection: textDirection),
  _ => Paint()..color = const Color(0x00000000),
};

ui.Vertices _meshVertices({required MeshFill fill, required Rect rect}) {
  final mesh = fill.mesh;
  final positions = <Offset>[];
  final colors = <Color>[];
  Offset at(int index) =>
      Offset(rect.left + mesh.points[index].dx * rect.width, rect.top + mesh.points[index].dy * rect.height);
  void add(int index) {
    positions.add(at(index));
    colors.add(mesh.colors[index]);
  }

  for (var row = 0; row < mesh.rows - 1; row++) {
    for (var column = 0; column < mesh.columns - 1; column++) {
      final topLeft = row * mesh.columns + column;
      final topRight = topLeft + 1;
      final bottomLeft = topLeft + mesh.columns;
      final bottomRight = bottomLeft + 1;
      add(topLeft);
      add(topRight);
      add(bottomRight);
      add(topLeft);
      add(bottomRight);
      add(bottomLeft);
    }
  }
  return ui.Vertices(ui.VertexMode.triangles, positions, colors: colors);
}

void _paintNoise({required Canvas canvas, required NoiseFill fill, required Path path, required Rect rect}) {
  final opacity = fill.opacity ?? 0;
  if (opacity <= 0) return;
  final grain = math.max<double>(fill.scale ?? 1, 0.5);
  final count = math.min((rect.width * rect.height / (grain * grain * 4)).round(), 20000);
  final random = math.Random(fill.seed ?? 0);
  final isMonochrome = fill.isMonochrome ?? true;
  final points = Float32List(count * 2);
  for (var index = 0; index < count; index++) {
    points[index * 2] = rect.left + random.nextDouble() * rect.width;
    points[index * 2 + 1] = rect.top + random.nextDouble() * rect.height;
  }
  final tone = random.nextDouble();
  final color = isMonochrome
      ? Color.fromRGBO(0, 0, 0, opacity)
      : HSVColor.fromAHSV(opacity, tone * 360, 0.6, 0.6).toColor();
  canvas
    ..save()
    ..clipPath(path)
    ..drawRawPoints(
      ui.PointMode.points,
      points,
      Paint()
        ..color = color
        ..strokeWidth = grain
        ..strokeCap = StrokeCap.round,
    )
    ..restore();
}

void _paintPattern({
  required Canvas canvas,
  required PatternFill fill,
  required Path path,
  required Rect rect,
  required BlendMode? blendMode,
}) {
  final spacing = math.max<double>(fill.spacing ?? 8, 1);
  final thickness = fill.thickness ?? 1;
  canvas
    ..save()
    ..clipPath(path);
  final background = fill.background;
  if (background != null) canvas.drawRect(rect, Paint()..color = background);
  final paint = Paint()
    ..color = fill.color
    ..strokeWidth = thickness
    ..blendMode = blendMode ?? BlendMode.srcOver;
  final angle = (fill.angleTurns ?? 0) * 2 * math.pi;
  final center = rect.center;
  final reach = rect.longestSide;
  canvas
    ..translate(center.dx, center.dy)
    ..rotate(angle)
    ..translate(-center.dx, -center.dy);
  final area = Rect.fromCenter(center: center, width: reach * 2, height: reach * 2);
  void lines(double turn) {
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..rotate(turn * 2 * math.pi)
      ..translate(-center.dx, -center.dy);
    for (var x = area.left; x <= area.right; x += spacing) {
      canvas.drawLine(Offset(x, area.top), Offset(x, area.bottom), paint);
    }
    canvas.restore();
  }

  switch (fill.kind) {
    case PatternKind.stripes:
      lines(0);
    case PatternKind.grid:
      lines(0);
      lines(0.25);
    case PatternKind.hatch:
      lines(0.125);
    case PatternKind.crossHatch:
      lines(0.125);
      lines(-0.125);
    case PatternKind.dots:
      for (var y = area.top; y <= area.bottom; y += spacing) {
        for (var x = area.left; x <= area.right; x += spacing) {
          canvas.drawCircle(Offset(x, y), thickness / 2, paint);
        }
      }
    case PatternKind.checkerboard:
      var row = 0;
      for (var y = area.top; y <= area.bottom; y += spacing, row++) {
        var column = 0;
        for (var x = area.left; x <= area.right; x += spacing, column++) {
          if ((row + column).isEven) canvas.drawRect(Rect.fromLTWH(x, y, spacing, spacing), paint);
        }
      }
  }
  canvas.restore();
}
