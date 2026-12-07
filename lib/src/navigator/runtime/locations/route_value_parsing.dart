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

/// The values of the parameters of a view read back from their URL text,
/// for the code the builder generates.
///
/// A value that cannot be read back gives `null`: the route then shows the
/// not found screen, or the parameter takes its default value, instead of
/// failing.
library;

/// [text] as an `int`, `null` when it is not one.
int? parseRouteInt(String? text) => text == null ? null : int.tryParse(text);

/// [text] as a `double`, `null` when it is not one.
double? parseRouteDouble(String? text) =>
    text == null ? null : double.tryParse(text);

/// [text] as a `num`, an `int` when it has no decimal part, `null` when it
/// is not a number.
num? parseRouteNum(String? text) => text == null ? null : num.tryParse(text);

/// [text], a count of microseconds, as a `Duration`, `null` when it is not
/// one.
Duration? parseRouteDuration(String? text) => switch (parseRouteInt(text)) {
  final microseconds? => Duration(microseconds: microseconds),
  null => null,
};

/// [text] as a `Uri`, `null` when it is not one.
Uri? parseRouteUri(String? text) => text == null ? null : Uri.tryParse(text);

/// [text] as a `bool` (`true` or `false`), `null` otherwise.
bool? parseRouteBool(String? text) => switch (text) {
  'true' => true,
  'false' => false,
  _ => null,
};

/// [text] as a date in ISO 8601, `null` when it is not one.
DateTime? parseRouteDateTime(String? text) =>
    text == null ? null : DateTime.tryParse(text);

/// The value of [values] named [text], `null` when none is.
T? parseRouteEnum<T extends Enum>({
  required List<T> values,
  required String? text,
}) => text == null ? null : values.asNameMap()[text];
