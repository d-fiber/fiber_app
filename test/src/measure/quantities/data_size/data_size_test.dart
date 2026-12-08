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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every unit is its exact count of bytes', () {
    // Arrange
    const units = DataSizeUnit.values;

    // Act
    final sizes = [
      for (final unit in units) DataSize.of(value: 1, unit: unit).bytes,
    ];

    // Assert
    expect(sizes, [
      1,
      1000,
      1000000,
      1000000000,
      1000000000000,
      1000000000000000,
      1000000000000000000,
      1024,
      1 << 20,
      1 << 30,
      1 << 40,
      1 << 50,
      1 << 60,
    ]);
  });

  test('a decimal value is read exactly, not one byte off', () {
    // Arrange
    const value = 2.01;

    // Act
    final size = DataSize.gigabytes(value);

    // Assert
    expect(size.bytes, 2010000000);
    expect((value * 1e9).toInt(), isNot(2010000000));
  });

  test('a half byte rounds by the mode', () {
    // Arrange
    const value = 0.0025;

    // Act
    final even = DataSize.kilobytes(value);
    final up = DataSize.of(value: value, unit: .kilobyte, rounding: .up);

    // Assert
    expect(even.bytes, 2);
    expect(up.bytes, 3);
  });

  test('inUnit converts to binary and decimal units', () {
    // Arrange
    const size = DataSize.bytes(1536);

    // Act
    final kibibytes = size.inUnit(.kibibyte);

    // Assert
    expect(kibibytes, 1.5);
    expect(size.inUnit(.kilobyte), 1.536);
    expect(DataSize.gibibytes(1.5).bytes, 1610612736);
    expect(DataSize.mebibytes(1).bytes, 1048576);
    expect(DataSize.megabytes(1).bytes, 1000000);
    expect(DataSize.kibibytes(1).bytes, 1024);
  });

  test('sums, differences and opposites are exact', () {
    // Arrange
    final sizes = [
      DataSize.kibibytes(4),
      const DataSize.bytes(512),
      const DataSize.bytes(-100),
    ];

    // Act
    final total = DataSize.sum(sizes);

    // Assert
    expect(total, const DataSize.bytes(4508));
    expect(total - const DataSize.bytes(4508), DataSize.zero);
    expect(-total, const DataSize.bytes(-4508));
    expect((-total).abs(), total);
    expect(DataSize.sum(const []), DataSize.zero);
  });

  test('a sum past the largest int throws DataSizeOverflowError', () {
    // Arrange
    final huge = DataSize.of(value: 4, unit: .exbibyte);

    // Act
    DataSize add() => huge + huge;

    // Assert
    expect(add, throwsA(isA<DataSizeOverflowError>()));
  });

  test('a size past the largest int throws DataSizeOverflowError', () {
    // Arrange
    const value = 9;

    // Act
    DataSize build() => DataSize.of(value: value, unit: .exabyte) * 2;

    // Assert
    expect(build, throwsA(isA<DataSizeOverflowError>()));
  });

  test('multiply and divide round to a whole byte', () {
    // Arrange
    const size = DataSize.bytes(10);

    // Act
    final third = size / 3;
    final up = size.divide(divisor: 3, rounding: .up);

    // Assert
    expect(third, const DataSize.bytes(3));
    expect(up, const DataSize.bytes(4));
    expect(size * 1.25, const DataSize.bytes(12));
    expect(
      size.multiply(factor: 1.25, rounding: .halfUp),
      const DataSize.bytes(13),
    );
  });

  test('dividing by zero throws a MeasureDivisionByZeroError', () {
    // Arrange
    const size = DataSize.bytes(10);

    // Act
    final calls = [() => size / 0, () => size.ratio(DataSize.zero)];

    // Assert
    for (final call in calls) {
      expect(call, throwsA(isA<MeasureDivisionByZeroError>()));
    }
  });

  test('a factor that is not finite throws a NonFiniteMeasureError', () {
    // Arrange
    const size = DataSize.bytes(10);

    // Act
    DataSize multiply() => size * double.infinity;

    // Assert
    expect(multiply, throwsA(isA<NonFiniteMeasureError>()));
  });

  test('roundTo bills by the started block', () {
    // Arrange
    const size = DataSize.bytes(5000);

    // Act
    final blocks = size.roundTo(step: DataSize.kibibytes(4), rounding: .up);

    // Assert
    expect(blocks, const DataSize.bytes(8192));
    expect(
      size.roundTo(step: DataSize.kibibytes(4)),
      const DataSize.bytes(4096),
    );
    expect(
      () => size.roundTo(step: DataSize.zero),
      throwsA(isA<InvalidStepError>()),
    );
  });

  test('split and allocate keep every byte', () {
    // Arrange
    const size = DataSize.bytes(10);

    // Act
    final shares = size.split(3);

    // Assert
    expect(shares, [
      const DataSize.bytes(4),
      const DataSize.bytes(3),
      const DataSize.bytes(3),
    ]);
    expect(DataSize.sum(size.allocate([1, 2, 3, 4])), size);
    expect(() => size.split(0), throwsA(isA<InvalidMeasurePartsError>()));
    expect(() => size.allocate([]), throwsA(isA<InvalidMeasureRatiosError>()));
  });

  test('sizes compare, sort and hash by their bytes', () {
    // Arrange
    final sizes = [
      DataSize.megabytes(1),
      DataSize.mebibytes(1),
      const DataSize.bytes(1),
    ];

    // Act
    final sorted = [...sizes]..sort();

    // Assert
    expect(sorted, [sizes[2], sizes[0], sizes[1]]);
    expect(DataSize.kilobytes(1) == const DataSize.bytes(1000), isTrue);
    expect(DataSize.kilobytes(1).hashCode, const DataSize.bytes(1000).hashCode);
    expect(sizes[0].min(sizes[1]), same(sizes[0]));
    expect(sizes[0].max(sizes[1]), same(sizes[1]));
    expect(sizes[2].clamp(lower: sizes[0], upper: sizes[1]), same(sizes[0]));
    expect(sizes[0] < sizes[1] && sizes[1] > sizes[0], isTrue);
    expect(sizes[0] <= sizes[0] && sizes[0] >= sizes[0], isTrue);
    expect(DataSize.mebibytes(1).ratio(DataSize.kibibytes(256)), 4);
  });

  test('parse reads decimal and binary units', () {
    // Arrange
    const texts = ['4 KiB', '1.5 GB', '512 B', '2 MiB', '1 kB', '3 bytes'];

    // Act
    final sizes = [for (final text in texts) DataSize.parse(text).bytes];

    // Assert
    expect(sizes, [4096, 1500000000, 512, 2097152, 1000, 3]);
  });

  test('parse reads 1 KB as 1000 bytes and 1 KiB as 1024', () {
    // Arrange
    const decimal = '1 KB';
    const binary = '1 KiB';

    // Act
    final kilobyte = DataSize.parse(decimal);
    final kibibyte = DataSize.parse(binary);

    // Assert
    expect(kilobyte.bytes, 1000);
    expect(kibibyte.bytes, 1024);
  });

  test('parse reads a symbol in any case by its i, never as bits', () {
    // Arrange
    const texts = ['1 kb', '1 Kb', '1 kB', '1 kib', '1 KIB', '1 mb', '1 MIB'];

    // Act
    final sizes = [for (final text in texts) DataSize.parse(text).bytes];

    // Assert
    expect(sizes, [1000, 1000, 1000, 1024, 1024, 1000000, 1048576]);
  });

  test('parse refuses a size past the largest int', () {
    // Arrange
    const text = '100 EiB';

    // Act
    DataSize parse() => DataSize.parse(text);

    // Assert
    expect(parse, throwsA(isA<DataSizeOverflowError>()));
    expect(DataSize.tryParse(text), isNull);
    expect(DataSize.tryParse('4 parsecs'), isNull);
    expect(DataSize.tryParse('4 KiB'), DataSize.kibibytes(4));
  });

  test('toString writes the bytes', () {
    // Arrange
    final size = DataSize.kibibytes(1.5);

    // Act
    final text = '$size';

    // Assert
    expect(text, '1536 B');
    expect(size.isPositive && !size.isNegative && !size.isZero, isTrue);
  });
}
