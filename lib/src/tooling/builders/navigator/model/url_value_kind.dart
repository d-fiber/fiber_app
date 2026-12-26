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

/// What a parameter of a view holds, which decides how its value is
/// written in the URL and read back from it.
///
/// The [parser] of each kind is the function of `navigator` the generated
/// routes call on the text of the URL: `UrlValueKind.integer` reads `/42`
/// with `parseRouteInt('42')`.
enum UrlValueKind {
  /// Text, read as is.
  string(null),

  /// A whole number, an `int`.
  integer('parseRouteInt'),

  /// A decimal number, a `double`.
  decimal('parseRouteDouble'),

  /// A whole or decimal number, a `num`.
  number('parseRouteNum'),

  /// `true` or `false`.
  boolean('parseRouteBool'),

  /// A date, written in ISO 8601.
  dateTime('parseRouteDateTime'),

  /// A length of time, written in microseconds.
  duration('parseRouteDuration'),

  /// A URI, written as its text.
  uri('parseRouteUri'),

  /// A value of an enum, written by its name.
  enumValue('parseRouteEnum');

  /// The name of the function that reads a value of this kind from its
  /// text, `null` for [string], whose text is the value.
  final String? parser;

  const UrlValueKind(this.parser);
}
