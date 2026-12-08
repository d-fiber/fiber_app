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

import 'package:fiber_app/src/values/measure/units/named_unit.dart';

/// A unit of data, a whole number of [bytes].
///
/// The decimal prefixes are those of the SI Brochure (BIPM, 9th edition,
/// 2019), a kilobyte being 1000 bytes, as disk makers and network speeds
/// count. The binary prefixes are those of IEC 80000-13, a kibibyte being
/// 1024 bytes, as memory and Windows count. Every factor is an `int`, so a
/// `DataSize` converts without rounding.
///
/// A symbol without an `i` is always decimal, whatever its case: `kB`,
/// `KB` and `kb` are 1000 bytes, `MB` a million. Only `KiB`, `MiB` and
/// the other symbols with an `i` count in powers of 1024. `measure` has
/// no bit, so `kb` is not read as a kilobit. `format` writes file sizes
/// in the decimal units, so its `kB` and `MB` read back to the same bytes.
///
/// ```dart
/// DataSize.of(value: 1.5, unit: DataSizeUnit.gibibyte).bytes; // 1610612736
/// DataSize.parse('1 KB').bytes;                  // 1000
/// DataSize.parse('1 KiB').bytes;                 // 1024
/// ```
enum DataSizeUnit implements NamedUnit {
  /// A byte, 8 bits.
  byte(bytes: 1, symbol: 'B', names: ['byte', 'bytes']),

  /// A kilobyte, 1000 bytes, written `kB` and read from `KB` and `kb` too.
  kilobyte(bytes: 1000, symbol: 'kB', names: ['kilobyte', 'kilobytes']),

  /// A megabyte, a million bytes.
  megabyte(bytes: 1000000, symbol: 'MB', names: ['megabyte', 'megabytes']),

  /// A gigabyte, a billion bytes.
  gigabyte(bytes: 1000000000, symbol: 'GB', names: ['gigabyte', 'gigabytes']),

  /// A terabyte, 10^12 bytes.
  terabyte(
    bytes: 1000000000000,
    symbol: 'TB',
    names: ['terabyte', 'terabytes'],
  ),

  /// A petabyte, 10^15 bytes.
  petabyte(
    bytes: 1000000000000000,
    symbol: 'PB',
    names: ['petabyte', 'petabytes'],
  ),

  /// An exabyte, 10^18 bytes.
  exabyte(
    bytes: 1000000000000000000,
    symbol: 'EB',
    names: ['exabyte', 'exabytes'],
  ),

  /// A kibibyte, 1024 bytes, the unit Windows writes `KB`.
  kibibyte(bytes: 1024, symbol: 'KiB', names: ['kibibyte', 'kibibytes']),

  /// A mebibyte, 2^20 bytes.
  mebibyte(bytes: 1048576, symbol: 'MiB', names: ['mebibyte', 'mebibytes']),

  /// A gibibyte, 2^30 bytes.
  gibibyte(bytes: 1073741824, symbol: 'GiB', names: ['gibibyte', 'gibibytes']),

  /// A tebibyte, 2^40 bytes.
  tebibyte(
    bytes: 1099511627776,
    symbol: 'TiB',
    names: ['tebibyte', 'tebibytes'],
  ),

  /// A pebibyte, 2^50 bytes.
  pebibyte(
    bytes: 1125899906842624,
    symbol: 'PiB',
    names: ['pebibyte', 'pebibytes'],
  ),

  /// An exbibyte, 2^60 bytes.
  exbibyte(
    bytes: 1152921504606846976,
    symbol: 'EiB',
    names: ['exbibyte', 'exbibytes'],
  );

  /// How many bytes one of this unit is.
  final int bytes;
  @override
  final String symbol;
  @override
  final List<String> names;

  /// A unit of [bytes] bytes, written [symbol] and read by [names].
  const DataSizeUnit({
    required this.bytes,
    required this.symbol,
    required this.names,
  });
}
