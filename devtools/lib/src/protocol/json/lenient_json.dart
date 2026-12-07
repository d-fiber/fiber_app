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

/// Readers for the JSON sent by the runtime that never throw.
///
/// A field that is missing or has an unexpected type gets a default value, so
/// that a runtime newer or older than this extension still shows something
/// instead of an error.
library;

/// The integer in [value], or [fallback] when it is not a number.
///
/// ```dart
/// lenientInt(3.0); // 3
/// lenientInt('3', fallback: 1); // 1
/// ```
int lenientInt({required Object? value, int fallback = 0}) =>
    value is num ? value.toInt() : fallback;

/// The integer in [value], or `null` when it is not a number.
int? lenientIntOrNull(Object? value) => value is num ? value.toInt() : null;

/// The number in [value] as a double, or 0 when it is not a number.
double lenientDouble(Object? value) => value is num ? value.toDouble() : 0;

/// The string in [value], or `null` when it is not a string.
String? lenientString(Object? value) => value is String ? value : null;

/// The list in [value], or an empty list when it is not a list.
List<Object?> lenientList(Object? value) =>
    value is List ? value.cast<Object?>() : const [];

/// Each element of the list in [value] written as a string.
List<String> lenientStrings(Object? value) =>
    lenientList(value).map((element) => '$element').toList();

/// The JSON objects of the list in [value]; elements of another type are
/// skipped.
Iterable<Map<String, Object?>> lenientObjects(Object? value) sync* {
  for (final element in lenientList(value)) {
    if (element is Map) {
      yield element.cast<String, Object?>();
    }
  }
}
