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

import 'package:meta/meta.dart';

/// A currency in use, as the `Currency` enum of `currency.g.dart` declares
/// it: `eur(code: 'EUR', digits: 2)`, after the comment `The Euro (EUR)`.
@internal
final class CurrencyEntry {
  /// The ISO 4217 code, such as `EUR`.
  final String code;

  /// The decimals a price in the currency shows.
  final int digits;

  /// The English name, such as `Euro`.
  final String name;

  /// The currency [code], named [name], whose prices show [digits]
  /// decimals.
  const CurrencyEntry({required this.code, required this.digits, required this.name});

  /// The name of the enum value: the lower case [code], unless that is a
  /// Dart keyword (`tryLira` for `TRY`).
  String get valueName => valueNameOf(code);

  /// The name of the enum value of [code], its lower case, unless that is
  /// a Dart keyword.
  static String valueNameOf(String code) {
    final lower = code.toLowerCase();
    return _reservedNames[lower] ?? lower;
  }

  /// The Dart keywords a lower case currency code would collide with, and
  /// the name its enum value takes instead.
  static const Map<String, String> _reservedNames = {'try': 'tryLira'};
}
