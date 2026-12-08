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

import 'package:fiber_app/src/values/kit_common/arithmetic/rounding_mode.dart';
import 'package:fiber_app/src/values/measure/errors/measure_error.dart';
import 'package:fiber_app/src/values/measure/numbers/finite_value.dart';
import 'package:fiber_app/src/values/measure/numbers/shares.dart';
import 'package:fiber_app/src/values/measure/parsing/measure_reader.dart';
import 'package:fiber_app/src/values/measure/parsing/parse_outcome.dart';
import 'package:fiber_app/src/values/measure/units/data_size_unit.dart';
import 'package:meta/meta.dart';

/// An amount of data, such as the size of a file, a download or a disk,
/// counted in whole [bytes].
///
/// Use it for file sizes, quotas and download progress. Unlike the other
/// measures, a data size is exact: a value with decimals, such as 1.5
/// gigabytes, is brought to a whole byte by a [RoundingMode], half to even
/// by default, so sums never drift and
/// `DataSize.of(value: 1.1, unit: .gigabyte)` is 1100000000 bytes, not one
/// byte off.
///
/// ```dart
/// DataSize.of(value: 1.5, unit: .gibibyte).bytes;                // 1610612736
/// DataSize.megabytes(700).inUnit(.mebibyte);        // 667.572...
/// DataSize.parse('4 KiB') + DataSize.bytes(512);    // 4608 B
/// DataSize.bytes(10).split(3);                      // 4 B, 3 B, 3 B
/// ```
@immutable
final class DataSize implements Comparable<DataSize> {
  /// No byte at all.
  static const DataSize zero = DataSize.bytes(0);

  /// Reads a measure from a text that names one of the units.
  static final MeasureReader<DataSize, DataSizeUnit> _reader = MeasureReader(
    units: DataSizeUnit.values,
    build: (value, unit) => DataSize.of(value: value, unit: unit),
  );

  /// How many bytes the size counts, negative for a size taken away.
  final int bytes;

  /// The largest count of bytes, 2^52, whose sum with another as large stays
  /// exact in an `int`, on the VM and on the web.
  static const int _exactLimit = 4503599627370496;

  /// [bytes] bytes.
  const DataSize.bytes(this.bytes);

  /// [value] of [unit], brought to a whole byte by [rounding].
  ///
  /// Throws a [NonFiniteMeasureError] when [value] is `NaN` or infinite and
  /// a [DataSizeOverflowError] when the bytes do not fit in an `int`.
  factory DataSize.of({
    required num value,
    required DataSizeUnit unit,
    RoundingMode rounding = .halfEven,
  }) {
    final factor = BigInt.from(unit.bytes);
    if (value is int) return DataSize._ofBig(BigInt.from(value) * factor);
    final decimal = finiteDecimal(value);
    return DataSize._ofBig(
      rounding.divide(
        numerator: decimal.unscaled * factor,
        denominator: decimal.denominator,
      ),
    );
  }

  /// [value] kilobytes of 1000 bytes.
  factory DataSize.kilobytes(num value) =>
      DataSize.of(value: value, unit: .kilobyte);

  /// [value] megabytes of a million bytes.
  factory DataSize.megabytes(num value) =>
      DataSize.of(value: value, unit: .megabyte);

  /// [value] gigabytes of a billion bytes.
  factory DataSize.gigabytes(num value) =>
      DataSize.of(value: value, unit: .gigabyte);

  /// [value] kibibytes of 1024 bytes.
  factory DataSize.kibibytes(num value) =>
      DataSize.of(value: value, unit: .kibibyte);

  /// [value] mebibytes of 2^20 bytes.
  factory DataSize.mebibytes(num value) =>
      DataSize.of(value: value, unit: .mebibyte);

  /// [value] gibibytes of 2^30 bytes.
  factory DataSize.gibibytes(num value) =>
      DataSize.of(value: value, unit: .gibibyte);

  /// The sum of [sizes], zero when there is none.
  ///
  /// Throws a [DataSizeOverflowError] when it does not fit in an `int`.
  factory DataSize.sum(Iterable<DataSize> sizes) {
    var total = zero;
    for (final size in sizes) {
      total += size;
    }
    return total;
  }

  /// The size written [text], a number followed by a unit, such as `4 KiB`,
  /// `1.5 GB` or `512 B`, brought to a whole byte by half to even.
  ///
  /// A unit without an `i` is decimal and one with an `i` binary: `kB` is
  /// 1000 bytes and `KiB` 1024. The unit is matched as written first, then
  /// without regard to case, so `KB`, `kb` and `Kb` are 1000 bytes too and
  /// `kib` is 1024; `kb` is never a kilobit. A size that `Format.unit.fileSize`
  /// of `format` writes in English reads back to the same bytes, `1.5 MB`
  /// being 1500000 both ways. Throws a [MalformedMeasureError], an
  /// [UnknownUnitError], a [NonFiniteMeasureError] or a
  /// [DataSizeOverflowError] for any other text.
  ///
  /// ```dart
  /// DataSize.parse('1 KB').bytes;  // 1000
  /// DataSize.parse('1 kb').bytes;  // 1000
  /// DataSize.parse('1 KiB').bytes; // 1024
  /// ```
  factory DataSize.parse(String text) => _reader.parse(text);

  /// [bytes] bytes, or a [DataSizeOverflowError] when they do not fit in an
  /// `int`.
  factory DataSize._ofBig(BigInt bytes) {
    if (!bytes.isValidInt) {
      throw DataSizeOverflowError(bytes);
    }
    return DataSize.bytes(bytes.toInt());
  }

  /// The size written [text], as [DataSize.parse] reads it, or `null` when
  /// [text] holds none or one too large for an `int`.
  static DataSize? tryParse(String text) => switch (_reader.read(text)) {
    ParsedMeasure(:final value, :final unit) => _tryOf(
      value: value,
      unit: unit,
    ),
    ParseFailure() => null,
  };

  /// Whether the size is zero.
  bool get isZero => bytes == 0;

  /// Whether the size is below zero.
  bool get isNegative => bytes < 0;

  /// Whether the size is above zero.
  bool get isPositive => bytes > 0;

  /// The size counted in [unit], as a `double`: `DataSize.bytes(1536)` is 1.5
  /// in kibibytes.
  double inUnit(DataSizeUnit unit) => bytes / unit.bytes;

  /// This size plus [other].
  ///
  /// Throws a [DataSizeOverflowError] when the sum does not fit in an `int`.
  DataSize operator +(DataSize other) {
    if (_isExact(bytes) && _isExact(other.bytes)) {
      return DataSize.bytes(bytes + other.bytes);
    }
    return DataSize._ofBig(_big + other._big);
  }

  /// This size less [other].
  ///
  /// Throws a [DataSizeOverflowError] when the difference does not fit in an
  /// `int`.
  DataSize operator -(DataSize other) {
    if (_isExact(bytes) && _isExact(other.bytes)) {
      return DataSize.bytes(bytes - other.bytes);
    }
    return DataSize._ofBig(_big - other._big);
  }

  /// The opposite size.
  DataSize operator -() => DataSize._ofBig(-_big);

  /// This size times [factor], a half byte rounded to even. Use [multiply]
  /// to choose the rounding.
  DataSize operator *(num factor) => multiply(factor: factor);

  /// This size divided by [divisor], a half byte rounded to even. Use
  /// [divide] to choose the rounding, and [split] or [allocate] to share a
  /// size without losing a byte.
  DataSize operator /(num divisor) => divide(divisor: divisor);

  /// Whether this size is less than [other].
  bool operator <(DataSize other) => bytes < other.bytes;

  /// Whether this size is at most [other].
  bool operator <=(DataSize other) => bytes <= other.bytes;

  /// Whether this size is more than [other].
  bool operator >(DataSize other) => bytes > other.bytes;

  /// Whether this size is at least [other].
  bool operator >=(DataSize other) => bytes >= other.bytes;

  /// This size times [factor], computed exactly and brought to a whole byte
  /// by [rounding].
  ///
  /// Throws a [NonFiniteMeasureError] when [factor] is not finite and a
  /// [DataSizeOverflowError] when the product does not fit in an `int`.
  DataSize multiply({required num factor, RoundingMode rounding = .halfEven}) {
    final decimal = finiteDecimal(factor);
    return DataSize._ofBig(
      rounding.divide(
        numerator: _big * decimal.unscaled,
        denominator: decimal.denominator,
      ),
    );
  }

  /// This size divided by [divisor], computed exactly and brought to a whole
  /// byte by [rounding].
  ///
  /// Throws a [MeasureDivisionByZeroError] when [divisor] is zero and a
  /// [NonFiniteMeasureError] when it is not finite.
  DataSize divide({required num divisor, RoundingMode rounding = .halfEven}) {
    final decimal = finiteDecimal(divisor);
    if (decimal.isZero) {
      throw MeasureDivisionByZeroError('$this');
    }
    return DataSize._ofBig(
      rounding.divide(
        numerator: _big * decimal.denominator,
        denominator: decimal.unscaled,
      ),
    );
  }

  /// How many times [other] fits in this size:
  /// `DataSize.mebibytes(1).ratio(DataSize.kibibytes(256))` is 4.
  ///
  /// Throws a [MeasureDivisionByZeroError] when [other] is zero.
  double ratio(DataSize other) {
    if (other.isZero) {
      throw MeasureDivisionByZeroError('$this');
    }
    return bytes / other.bytes;
  }

  /// The size without its sign.
  DataSize abs() => isNegative ? -this : this;

  /// The smaller of this size and [other].
  DataSize min(DataSize other) => this <= other ? this : other;

  /// The larger of this size and [other].
  DataSize max(DataSize other) => this >= other ? this : other;

  /// [lower] when this size is below it, [upper] when it is above it, and
  /// this size otherwise; [upper] wins when [lower] is above it.
  DataSize clamp({required DataSize lower, required DataSize upper}) =>
      max(lower).min(upper);

  /// This size brought to a whole number of [step]s by [rounding], such as
  /// a size billed by the started block of 4 KiB with `rounding: .up`.
  ///
  /// Throws an [InvalidStepError] unless [step] is above zero.
  ///
  /// ```dart
  /// DataSize.bytes(5000).roundTo(step: DataSize.kibibytes(4), rounding: .up); // 8192 B
  /// ```
  DataSize roundTo({
    required DataSize step,
    RoundingMode rounding = .halfEven,
  }) {
    if (!step.isPositive) {
      throw InvalidStepError('$step');
    }
    return DataSize._ofBig(
      rounding.divide(numerator: _big, denominator: step._big) * step._big,
    );
  }

  /// This size shared in proportion to [ratios] in whole bytes, which add
  /// up to this size.
  ///
  /// Throws an [InvalidMeasureRatiosError] when [ratios] is empty, holds a
  /// negative ratio or adds up to zero.
  List<DataSize> allocate(List<int> ratios) => [
    for (final share in sharesOf(total: _big, ratios: ratios))
      DataSize.bytes(share.toInt()),
  ];

  /// This size shared in [parts] equal shares of whole bytes, the first
  /// shares taking the bytes an equal cut leaves over.
  ///
  /// Throws an [InvalidMeasurePartsError] when [parts] is less than 1.
  List<DataSize> split(int parts) => allocate(equalRatios(parts));

  /// A negative number when this size is less than [other], zero when they
  /// are equal, a positive number otherwise.
  @override
  int compareTo(DataSize other) => bytes.compareTo(other.bytes);

  @override
  bool operator ==(Object other) => other is DataSize && other.bytes == bytes;

  @override
  int get hashCode => bytes.hashCode;

  /// The count of bytes, such as `1536 B`, the same in every language and
  /// meant for logs and tests: a screen writes a size with
  /// `Format.unit.fileSize` of `format`.
  @override
  String toString() => '$bytes B';

  /// Whether [bytes] lies within [_exactLimit] of zero.
  static bool _isExact(int bytes) =>
      bytes >= -_exactLimit && bytes <= _exactLimit;

  /// The bytes, for the computations that may leave the range of an `int`.
  BigInt get _big => BigInt.from(bytes);

  /// [value] of [unit], or `null` when it does not fit in an `int`.
  static DataSize? _tryOf({required double value, required DataSizeUnit unit}) {
    final decimal = finiteDecimal(value);
    final bytes = RoundingMode.halfEven.divide(
      numerator: decimal.unscaled * BigInt.from(unit.bytes),
      denominator: decimal.denominator,
    );
    return bytes.isValidInt ? DataSize.bytes(bytes.toInt()) : null;
  }
}
