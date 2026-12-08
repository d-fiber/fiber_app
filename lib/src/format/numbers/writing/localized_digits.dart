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

import 'package:intl/number_symbols.dart';
import 'package:meta/meta.dart';

/// Digits written in the script of a language.
@internal
extension LocalizedDigitsExtension on NumberSymbols {
  /// [ascii], a number written with ASCII digits and a dot, in the digits
  /// and the decimal separator of these symbols: `1.5` is `۱٫۵` in Persian.
  String localize(String ascii) {
    final zero = ZERO_DIGIT.codeUnitAt(0);
    final buffer = StringBuffer();
    for (final unit in ascii.codeUnits) {
      if (unit >= _asciiZero && unit <= _asciiZero + 9) {
        buffer.writeCharCode(zero + unit - _asciiZero);
      } else if (unit == _asciiDot) {
        buffer.write(DECIMAL_SEP);
      } else {
        buffer.writeCharCode(unit);
      }
    }
    return buffer.toString();
  }
}

/// The code unit of the ASCII `0`.
const int _asciiZero = 0x30;

/// The code unit of the ASCII `.`.
const int _asciiDot = 0x2E;
