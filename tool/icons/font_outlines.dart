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

/// Reads the outlines of a TrueType or OpenType font, so that a test knows
/// where the ink of a glyph lies from the font file itself, whatever the
/// system that draws it.
///
/// It reads what the size of an icon needs: the units per em, the vertical
/// metrics of `hhea` and `OS/2`, the glyph of a code point in `cmap`, its
/// advance in `hmtx`, and the box of its outline, from the quadratic curves
/// of `glyf` or the cubic curves of the Type 2 charstrings of `CFF `. The box
/// is the one of the curves, not of their control points.
library;

import 'dart:math' as math;
import 'dart:typed_data';

/// The box the outline of a glyph fills, in font units, y going up.
final class InkBox {
  /// The leftmost point of the outline.
  final double left;

  /// The lowest point of the outline.
  final double bottom;

  /// The rightmost point of the outline.
  final double right;

  /// The highest point of the outline.
  final double top;

  /// The box from [left] to [right] and from [bottom] to [top].
  const InkBox({required this.left, required this.bottom, required this.right, required this.top});

  @override
  String toString() => 'InkBox($left, $bottom, $right, $top)';
}

/// The ascent and the descent a system lays a line of a font out with, in
/// font units, the descent positive.
final class VerticalMetrics {
  /// How far the line goes above the baseline.
  final int ascent;

  /// How far the line goes below the baseline.
  final int descent;

  /// The metrics of [ascent] and [descent].
  const VerticalMetrics({required this.ascent, required this.descent});
}

/// A font file and the tables it holds.
final class FontOutlines {
  final ByteData _data;
  final Map<String, int> _tables;
  final Map<int, int> _glyphs;

  /// The size of the em square, in font units.
  final int unitsPerEm;

  FontOutlines._({required this._data, required this._tables, required this.unitsPerEm}) : _glyphs = <int, int>{};

  /// The font of [bytes], a `.ttf` or `.otf` file.
  factory FontOutlines.parse(Uint8List bytes) {
    final data = ByteData.sublistView(bytes);
    final count = data.getUint16(4);
    final tables = <String, int>{
      for (var index = 0; index < count; index++)
        String.fromCharCodes(bytes.sublist(12 + 16 * index, 16 + 16 * index)): data.getUint32(20 + 16 * index),
    };
    final font = FontOutlines._(data: data, tables: tables, unitsPerEm: data.getUint16(tables['head']! + 18));
    font._readCmap();
    return font;
  }

  /// Whether the font asks, by the bit 7 of `fsSelection`, to be laid out
  /// with the typographic metrics of `OS/2` rather than those of `hhea`.
  bool get isUsingTypoMetrics => _data.getUint16(_tables['OS/2']! + 62) & 0x80 != 0;

  /// The metrics of `hhea`, which Apple lays a line out with.
  VerticalMetrics get lineMetrics {
    final hhea = _tables['hhea']!;
    return VerticalMetrics(ascent: _data.getInt16(hhea + 4), descent: -_data.getInt16(hhea + 6));
  }

  /// The typographic metrics of `OS/2`.
  VerticalMetrics get typoMetrics {
    final os2 = _tables['OS/2']!;
    return VerticalMetrics(ascent: _data.getInt16(os2 + 68), descent: -_data.getInt16(os2 + 70));
  }

  /// The metrics a system lays a line of this font out with: those of
  /// `hhea` on Apple, as Core Text does; elsewhere, as FreeType and
  /// DirectWrite do, those of `OS/2` when [isUsingTypoMetrics], else those
  /// of `hhea`.
  VerticalMetrics metricsOn(bool isApple) => !isApple && isUsingTypoMetrics ? typoMetrics : lineMetrics;

  /// The glyph of [codePoint], or null when the font has none.
  int? glyphOf(int codePoint) => _glyphs[codePoint];

  /// The advance of [glyph], in font units.
  int advanceOf(int glyph) {
    final count = _data.getUint16(_tables['hhea']! + 34);
    return _data.getUint16(_tables['hmtx']! + 4 * math.min(glyph, count - 1));
  }

  /// The box of the outline of [glyph], or null when it draws nothing.
  InkBox? inkOf(int glyph) {
    final bounds = _Bounds();
    if (_tables.containsKey('glyf')) {
      _TrueTypeOutline(data: _data, tables: _tables).addGlyph(glyph: glyph, bounds: bounds);
    } else {
      _CffOutline(data: _data, start: _tables['CFF ']!).addGlyph(glyph: glyph, bounds: bounds);
    }
    return bounds.box;
  }

  void _readCmap() {
    final cmap = _tables['cmap']!;
    final count = _data.getUint16(cmap + 2);
    int? best;
    for (var index = 0; index < count; index++) {
      final subtable = cmap + _data.getUint32(cmap + 8 + 8 * index);
      final format = _data.getUint16(subtable);
      if (format == 12) {
        best = subtable;
        break;
      }
      if (format == 4) best ??= subtable;
    }
    final subtable = best!;
    if (_data.getUint16(subtable) == 12) {
      _readFormat12(subtable);
    } else {
      _readFormat4(subtable);
    }
  }

  void _readFormat12(int subtable) {
    final groups = _data.getUint32(subtable + 12);
    for (var index = 0; index < groups; index++) {
      final group = subtable + 16 + 12 * index;
      final first = _data.getUint32(group);
      final last = _data.getUint32(group + 4);
      final glyph = _data.getUint32(group + 8);
      for (var codePoint = first; codePoint <= last; codePoint++) {
        _glyphs[codePoint] = glyph + codePoint - first;
      }
    }
  }

  void _readFormat4(int subtable) {
    final segments = _data.getUint16(subtable + 6) ~/ 2;
    final ends = subtable + 14;
    final starts = ends + 2 * segments + 2;
    final deltas = starts + 2 * segments;
    final offsets = deltas + 2 * segments;
    for (var segment = 0; segment < segments; segment++) {
      final first = _data.getUint16(starts + 2 * segment);
      final last = _data.getUint16(ends + 2 * segment);
      final delta = _data.getInt16(deltas + 2 * segment);
      final offset = _data.getUint16(offsets + 2 * segment);
      for (var codePoint = first; codePoint <= last && codePoint != 0xFFFF; codePoint++) {
        var glyph = 0;
        if (offset == 0) {
          glyph = (codePoint + delta) & 0xFFFF;
        } else {
          glyph = _data.getUint16(offsets + 2 * segment + offset + 2 * (codePoint - first));
          if (glyph != 0) glyph = (glyph + delta) & 0xFFFF;
        }
        if (glyph != 0) _glyphs[codePoint] = glyph;
      }
    }
  }
}

/// The box of the points and curves added to it.
final class _Bounds {
  double _left = double.infinity;
  double _bottom = double.infinity;
  double _right = double.negativeInfinity;
  double _top = double.negativeInfinity;

  InkBox? get box => _left > _right ? null : InkBox(left: _left, bottom: _bottom, right: _right, top: _top);

  void addPoint({required double x, required double y}) {
    _left = math.min(_left, x);
    _right = math.max(_right, x);
    _bottom = math.min(_bottom, y);
    _top = math.max(_top, y);
  }

  /// A quadratic curve from the point it starts at, through the control
  /// point, to the point it ends at.
  void addQuadratic(List<double> points) {
    addPoint(x: points[4], y: points[5]);
    for (var axis = 0; axis < 2; axis++) {
      final start = points[axis];
      final control = points[2 + axis];
      final end = points[4 + axis];
      final denominator = start - 2 * control + end;
      if (denominator == 0) continue;
      final t = (start - control) / denominator;
      if (t <= 0 || t >= 1) continue;
      final at = (1 - t) * (1 - t) * start + 2 * (1 - t) * t * control + t * t * end;
      _addOnAxis(axis: axis, value: at);
    }
  }

  /// A cubic curve from the point it starts at, through two control
  /// points, to the point it ends at.
  void addCubic(List<double> points) {
    addPoint(x: points[6], y: points[7]);
    for (var axis = 0; axis < 2; axis++) {
      final p0 = points[axis];
      final p1 = points[2 + axis];
      final p2 = points[4 + axis];
      final p3 = points[6 + axis];
      final a = -p0 + 3 * p1 - 3 * p2 + p3;
      final b = 2 * (p0 - 2 * p1 + p2);
      final c = p1 - p0;
      for (final t in _roots(a: a, b: b, c: c)) {
        if (t <= 0 || t >= 1) continue;
        final u = 1 - t;
        _addOnAxis(axis: axis, value: u * u * u * p0 + 3 * u * u * t * p1 + 3 * u * t * t * p2 + t * t * t * p3);
      }
    }
  }

  void _addOnAxis({required int axis, required double value}) {
    if (axis == 0) {
      _left = math.min(_left, value);
      _right = math.max(_right, value);
    } else {
      _bottom = math.min(_bottom, value);
      _top = math.max(_top, value);
    }
  }

  /// The roots of `a t² + b t + c`.
  static List<double> _roots({required double a, required double b, required double c}) {
    if (a.abs() < 1e-12) return b.abs() < 1e-12 ? const <double>[] : <double>[-c / b];
    final discriminant = b * b - 4 * a * c;
    if (discriminant < 0) return const <double>[];
    final root = math.sqrt(discriminant);
    return <double>[(-b + root) / (2 * a), (-b - root) / (2 * a)];
  }
}

/// The quadratic outlines of the `glyf` table.
final class _TrueTypeOutline {
  final ByteData _data;
  final Map<String, int> _tables;

  _TrueTypeOutline({required this._data, required this._tables});

  /// Adds the outline of [glyph], placed by [matrix] as a composite glyph
  /// places it, to [bounds].
  void addGlyph({required int glyph, required _Bounds bounds, List<double> matrix = const <double>[1, 0, 0, 1, 0, 0]}) {
    final isLong = _data.getInt16(_tables['head']! + 50) == 1;
    final loca = _tables['loca']!;
    final start = isLong ? _data.getUint32(loca + 4 * glyph) : 2 * _data.getUint16(loca + 2 * glyph);
    final end = isLong ? _data.getUint32(loca + 4 * glyph + 4) : 2 * _data.getUint16(loca + 2 * glyph + 2);
    if (start == end) return;
    final offset = _tables['glyf']! + start;
    final contours = _data.getInt16(offset);
    if (contours < 0) {
      _addComposite(start: offset + 10, bounds: bounds, matrix: matrix);
    } else {
      _addSimple(start: offset, bounds: bounds, matrix: matrix);
    }
  }

  void _addComposite({required int start, required _Bounds bounds, required List<double> matrix}) {
    var offset = start;
    var flags = 0x20;
    while (flags & 0x20 != 0) {
      flags = _data.getUint16(offset);
      final glyph = _data.getUint16(offset + 2);
      offset += 4;
      final isWords = flags & 1 != 0;
      final dx = isWords ? _data.getInt16(offset).toDouble() : _data.getInt8(offset).toDouble();
      final dy = isWords ? _data.getInt16(offset + 2).toDouble() : _data.getInt8(offset + 1).toDouble();
      offset += isWords ? 4 : 2;
      final isOffset = flags & 2 != 0;
      var xx = 1.0;
      var xy = 0.0;
      var yx = 0.0;
      var yy = 1.0;
      if (flags & 0x8 != 0) {
        xx = yy = _data.getInt16(offset) / 16384;
        offset += 2;
      } else if (flags & 0x40 != 0) {
        xx = _data.getInt16(offset) / 16384;
        yy = _data.getInt16(offset + 2) / 16384;
        offset += 4;
      } else if (flags & 0x80 != 0) {
        xx = _data.getInt16(offset) / 16384;
        xy = _data.getInt16(offset + 2) / 16384;
        yx = _data.getInt16(offset + 4) / 16384;
        yy = _data.getInt16(offset + 6) / 16384;
        offset += 8;
      }
      final local = <double>[xx, xy, yx, yy, if (isOffset) dx else 0, if (isOffset) dy else 0];
      addGlyph(
        glyph: glyph,
        bounds: bounds,
        matrix: _compose(outer: matrix, inner: local),
      );
    }
  }

  void _addSimple({required int start, required _Bounds bounds, required List<double> matrix}) {
    final contours = _data.getInt16(start);
    final ends = <int>[for (var index = 0; index < contours; index++) _data.getUint16(start + 10 + 2 * index)];
    var offset = start + 10 + 2 * contours;
    offset += 2 + _data.getUint16(offset);
    final count = ends.last + 1;
    final flags = <int>[];
    while (flags.length < count) {
      final flag = _data.getUint8(offset++);
      flags.add(flag);
      if (flag & 8 != 0) {
        final repeats = _data.getUint8(offset++);
        for (var index = 0; index < repeats; index++) {
          flags.add(flag);
        }
      }
    }
    final xs = <double>[];
    var value = 0;
    for (final flag in flags) {
      if (flag & 2 != 0) {
        final delta = _data.getUint8(offset++);
        value += flag & 16 != 0 ? delta : -delta;
      } else if (flag & 16 == 0) {
        value += _data.getInt16(offset);
        offset += 2;
      }
      xs.add(value.toDouble());
    }
    final ys = <double>[];
    value = 0;
    for (final flag in flags) {
      if (flag & 4 != 0) {
        final delta = _data.getUint8(offset++);
        value += flag & 32 != 0 ? delta : -delta;
      } else if (flag & 32 == 0) {
        value += _data.getInt16(offset);
        offset += 2;
      }
      ys.add(value.toDouble());
    }
    var first = 0;
    for (final last in ends) {
      final points = <_Point>[
        for (var index = first; index <= last; index++)
          _Point.of(x: xs[index], y: ys[index], isOnCurve: flags[index] & 1 != 0, matrix: matrix),
      ];
      _addContour(points: points, bounds: bounds);
      first = last + 1;
    }
  }

  /// A closed contour of on-curve and off-curve points, two off-curve
  /// points in a row meeting at their middle.
  static void _addContour({required List<_Point> points, required _Bounds bounds}) {
    if (points.isEmpty) return;
    final expanded = <_Point>[];
    for (var index = 0; index < points.length; index++) {
      final point = points[index];
      final previous = points[(index - 1 + points.length) % points.length];
      if (!point.isOnCurve && !previous.isOnCurve) {
        expanded.add(_Point(x: (point.x + previous.x) / 2, y: (point.y + previous.y) / 2, isOnCurve: true));
      }
      expanded.add(point);
    }
    final start = expanded.indexWhere((point) => point.isOnCurve);
    final ordered = <_Point>[...expanded.sublist(start), ...expanded.sublist(0, start), expanded[start]];
    bounds.addPoint(x: ordered.first.x, y: ordered.first.y);
    var index = 0;
    while (index < ordered.length - 1) {
      final from = ordered[index];
      final next = ordered[index + 1];
      if (next.isOnCurve) {
        bounds.addPoint(x: next.x, y: next.y);
        index++;
      } else {
        final to = ordered[index + 2];
        bounds.addQuadratic(<double>[from.x, from.y, next.x, next.y, to.x, to.y]);
        index += 2;
      }
    }
  }

  /// [inner], then [outer], as one matrix `[xx, xy, yx, yy, dx, dy]`.
  static List<double> _compose({required List<double> outer, required List<double> inner}) => <double>[
    inner[0] * outer[0] + inner[1] * outer[2],
    inner[0] * outer[1] + inner[1] * outer[3],
    inner[2] * outer[0] + inner[3] * outer[2],
    inner[2] * outer[1] + inner[3] * outer[3],
    inner[4] * outer[0] + inner[5] * outer[2] + outer[4],
    inner[4] * outer[1] + inner[5] * outer[3] + outer[5],
  ];
}

/// A point of a TrueType contour, placed by the matrix of its glyph.
final class _Point {
  final double x;
  final double y;
  final bool isOnCurve;

  const _Point({required this.x, required this.y, required this.isOnCurve});

  factory _Point.of({required double x, required double y, required bool isOnCurve, required List<double> matrix}) =>
      _Point(
        x: x * matrix[0] + y * matrix[2] + matrix[4],
        y: x * matrix[1] + y * matrix[3] + matrix[5],
        isOnCurve: isOnCurve,
      );
}

/// The cubic outlines of the Type 2 charstrings of a `CFF ` table.
final class _CffOutline {
  final ByteData _data;
  final int _start;
  late final List<int> _charStrings;
  late final List<int> _globalSubroutines;
  late final List<int> _localSubroutines;

  _CffOutline({required this._data, required this._start}) {
    var offset = _start + _data.getUint8(_start + 2);
    offset = _index(offset: offset, into: <int>[]);
    final topDicts = <int>[];
    offset = _index(offset: offset, into: topDicts);
    offset = _index(offset: offset, into: <int>[]);
    final global = <int>[];
    _index(offset: offset, into: global);
    _globalSubroutines = global;
    final top = _dict(start: topDicts[0], end: topDicts[1]);
    if (top.containsKey(1230)) throw UnsupportedError('A CID-keyed CFF font is not read.');
    final charStrings = <int>[];
    _index(offset: _start + top[17]!.single.toInt(), into: charStrings);
    _charStrings = charStrings;
    final private = top[18]!;
    final privateStart = _start + private[1].toInt();
    final privateDict = _dict(start: privateStart, end: privateStart + private[0].toInt());
    final local = <int>[];
    final subroutines = privateDict[19];
    if (subroutines != null) _index(offset: privateStart + subroutines.single.toInt(), into: local);
    _localSubroutines = local;
  }

  /// Adds the outline of [glyph] to [bounds].
  void addGlyph({required int glyph, required _Bounds bounds}) =>
      _Charstring(font: this, bounds: bounds).run(start: _charStrings[glyph], end: _charStrings[glyph + 1]);

  /// Reads the INDEX at [offset]: the offsets of its items, and the end,
  /// into [into]. Returns the offset after it.
  int _index({required int offset, required List<int> into}) {
    final count = _data.getUint16(offset);
    if (count == 0) return offset + 2;
    final size = _data.getUint8(offset + 2);
    final base = offset + 3 + (count + 1) * size - 1;
    for (var index = 0; index <= count; index++) {
      var value = 0;
      for (var byte = 0; byte < size; byte++) {
        value = value << 8 | _data.getUint8(offset + 3 + index * size + byte);
      }
      into.add(base + value);
    }
    return into.last;
  }

  /// The operands of each operator of the DICT from [start] to [end], an
  /// escaped operator `12 n` under `1200 + n`.
  Map<int, List<double>> _dict({required int start, required int end}) {
    final entries = <int, List<double>>{};
    var operands = <double>[];
    var offset = start;
    while (offset < end) {
      final byte = _data.getUint8(offset);
      if (byte <= 21) {
        final operator = byte == 12 ? 1200 + _data.getUint8(offset + 1) : byte;
        offset += byte == 12 ? 2 : 1;
        entries[operator] = operands;
        operands = <double>[];
      } else if (byte == 28) {
        operands.add(_data.getInt16(offset + 1).toDouble());
        offset += 3;
      } else if (byte == 29) {
        operands.add(_data.getInt32(offset + 1).toDouble());
        offset += 5;
      } else if (byte == 30) {
        offset++;
        while (_data.getUint8(offset++) & 0x0F != 0x0F && _data.getUint8(offset - 1) >> 4 != 0x0F) {}
        operands.add(0);
      } else if (byte <= 246) {
        operands.add(byte - 139.0);
        offset++;
      } else if (byte <= 250) {
        operands.add((byte - 247) * 256 + _data.getUint8(offset + 1) + 108.0);
        offset += 2;
      } else {
        operands.add(-(byte - 251) * 256 - _data.getUint8(offset + 1) - 108.0);
        offset += 2;
      }
    }
    return entries;
  }

  static int _bias(List<int> subroutines) {
    final count = subroutines.isEmpty ? 0 : subroutines.length - 1;
    if (count < 1240) return 107;
    if (count < 33900) return 1131;
    return 32768;
  }
}

/// The run of one Type 2 charstring, with the subroutines it calls.
final class _Charstring {
  final _CffOutline _font;
  final _Bounds _bounds;
  final List<double> _stack = <double>[];
  double _x = 0;
  double _y = 0;
  int _stems = 0;
  bool _isWidthRead = false;
  bool _isEnded = false;

  _Charstring({required this._font, required this._bounds});

  void run({required int start, required int end}) {
    final data = _font._data;
    var offset = start;
    while (offset < end && !_isEnded) {
      final byte = data.getUint8(offset);
      if (byte >= 32 || byte == 28) {
        if (byte == 28) {
          _stack.add(data.getInt16(offset + 1).toDouble());
          offset += 3;
        } else if (byte <= 246) {
          _stack.add(byte - 139.0);
          offset++;
        } else if (byte <= 250) {
          _stack.add((byte - 247) * 256 + data.getUint8(offset + 1) + 108.0);
          offset += 2;
        } else if (byte <= 254) {
          _stack.add(-(byte - 251) * 256 - data.getUint8(offset + 1) - 108.0);
          offset += 2;
        } else {
          _stack.add(data.getInt32(offset + 1) / 65536);
          offset += 5;
        }
        continue;
      }
      offset++;
      switch (byte) {
        case 1 || 3 || 18 || 23:
          _readWidth(_stack.length.isOdd);
          _stems += _stack.length ~/ 2;
          _stack.clear();
        case 19 || 20:
          _readWidth(_stack.length.isOdd);
          _stems += _stack.length ~/ 2;
          _stack.clear();
          offset += (_stems + 7) ~/ 8;
        case 21:
          _readWidth(_stack.length > 2);
          _moveTo(dx: _stack[0], dy: _stack[1]);
        case 22:
          _readWidth(_stack.length > 1);
          _moveTo(dx: _stack[0], dy: 0);
        case 4:
          _readWidth(_stack.length > 1);
          _moveTo(dx: 0, dy: _stack[0]);
        case 5:
          for (var index = 0; index + 1 < _stack.length; index += 2) {
            _lineTo(dx: _stack[index], dy: _stack[index + 1]);
          }
          _stack.clear();
        case 6 || 7:
          var isHorizontal = byte == 6;
          for (final delta in _stack) {
            _lineTo(dx: isHorizontal ? delta : 0, dy: isHorizontal ? 0 : delta);
            isHorizontal = !isHorizontal;
          }
          _stack.clear();
        case 8:
          for (var index = 0; index + 5 < _stack.length; index += 6) {
            _curve(_stack.sublist(index, index + 6));
          }
          _stack.clear();
        case 24:
          var index = 0;
          for (; index + 5 < _stack.length - 2; index += 6) {
            _curve(_stack.sublist(index, index + 6));
          }
          _lineTo(dx: _stack[index], dy: _stack[index + 1]);
          _stack.clear();
        case 25:
          var index = 0;
          for (; index + 1 < _stack.length - 6; index += 2) {
            _lineTo(dx: _stack[index], dy: _stack[index + 1]);
          }
          _curve(_stack.sublist(index, index + 6));
          _stack.clear();
        case 26:
          var index = 0;
          var dx1 = 0.0;
          if (_stack.length.isOdd) dx1 = _stack[index++];
          for (; index + 3 < _stack.length; index += 4) {
            _curve(<double>[dx1, _stack[index], _stack[index + 1], _stack[index + 2], 0, _stack[index + 3]]);
            dx1 = 0;
          }
          _stack.clear();
        case 27:
          var index = 0;
          var dy1 = 0.0;
          if (_stack.length.isOdd) dy1 = _stack[index++];
          for (; index + 3 < _stack.length; index += 4) {
            _curve(<double>[_stack[index], dy1, _stack[index + 1], _stack[index + 2], _stack[index + 3], 0]);
            dy1 = 0;
          }
          _stack.clear();
        case 30 || 31:
          _alternatingCurves(byte == 31);
        case 10 || 29:
          final subroutines = byte == 10 ? _font._localSubroutines : _font._globalSubroutines;
          final index = _stack.removeLast().toInt() + _CffOutline._bias(subroutines);
          run(start: subroutines[index], end: subroutines[index + 1]);
        case 11:
          return;
        case 14:
          _readWidth(_stack.length.isOdd);
          _isEnded = true;
        case 12:
          final escaped = data.getUint8(offset++);
          _flex(escaped);
        default:
          throw UnsupportedError('The charstring operator $byte is not read.');
      }
    }
  }

  /// Drops the advance width a charstring may give before its first stem
  /// or move, when [isPresent].
  void _readWidth(bool isPresent) {
    if (_isWidthRead) return;
    _isWidthRead = true;
    if (isPresent) _stack.removeAt(0);
  }

  void _moveTo({required double dx, required double dy}) {
    _x += dx;
    _y += dy;
    _stack.clear();
  }

  void _lineTo({required double dx, required double dy}) {
    final fromX = _x;
    final fromY = _y;
    _x += dx;
    _y += dy;
    _bounds
      ..addPoint(x: fromX, y: fromY)
      ..addPoint(x: _x, y: _y);
  }

  /// A curve of the deltas `dx1 dy1 dx2 dy2 dx3 dy3` from the current point.
  void _curve(List<double> deltas) {
    final x1 = _x + deltas[0];
    final y1 = _y + deltas[1];
    final x2 = x1 + deltas[2];
    final y2 = y1 + deltas[3];
    final x3 = x2 + deltas[4];
    final y3 = y2 + deltas[5];
    _bounds
      ..addPoint(x: _x, y: _y)
      ..addCubic(<double>[_x, _y, x1, y1, x2, y2, x3, y3]);
    _x = x3;
    _y = y3;
  }

  /// `hvcurveto` and `vhcurveto`: curves that start and end along the axes
  /// in turn.
  void _alternatingCurves(bool isHorizontalFirst) {
    var isHorizontal = isHorizontalFirst;
    var index = 0;
    while (index + 3 < _stack.length) {
      final isLast = _stack.length - index == 5;
      final last = isLast ? _stack[index + 4] : 0.0;
      if (isHorizontal) {
        _curve(<double>[_stack[index], 0, _stack[index + 1], _stack[index + 2], last, _stack[index + 3]]);
      } else {
        _curve(<double>[0, _stack[index], _stack[index + 1], _stack[index + 2], _stack[index + 3], last]);
      }
      index += isLast ? 5 : 4;
      isHorizontal = !isHorizontal;
    }
    _stack.clear();
  }

  void _flex(int escaped) {
    final s = _stack;
    switch (escaped) {
      case 35:
        _curve(s.sublist(0, 6));
        _curve(s.sublist(6, 12));
      case 34:
        final y = _y;
        _curve(<double>[s[0], 0, s[1], s[2], s[3], 0]);
        _curve(<double>[s[4], 0, s[5], y - _y, s[6], 0]);
      case 36:
        final y = _y;
        _curve(<double>[s[0], s[1], s[2], s[3], s[4], 0]);
        _curve(<double>[s[5], 0, s[6], s[7], s[8], y - _y - s[7]]);
      case 37:
        final x = _x;
        final y = _y;
        final dx = s[0] + s[2] + s[4] + s[6] + s[8];
        final dy = s[1] + s[3] + s[5] + s[7] + s[9];
        _curve(s.sublist(0, 6));
        final isHorizontal = dx.abs() > dy.abs();
        final lastX = isHorizontal ? s[10] : x - _x - s[6] - s[8];
        final lastY = isHorizontal ? y - _y - s[7] - s[9] : s[10];
        _curve(<double>[s[6], s[7], s[8], s[9], lastX, lastY]);
      default:
        throw UnsupportedError('The charstring operator 12 $escaped is not read.');
    }
    _stack.clear();
  }
}
