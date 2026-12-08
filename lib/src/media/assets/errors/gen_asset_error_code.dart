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

/// Why a file asset could not give its content, in a `GenAssetException`.
///
/// ```dart
/// switch (failure.code) {
///   case GenAssetErrorCode.invalidJson || GenAssetErrorCode.invalidCsv:
///     showBrokenFile();
///   case GenAssetErrorCode.unexpectedJsonShape:
///     reportBug();
/// }
/// ```
enum GenAssetErrorCode {
  /// The text of a `.json` file is not valid JSON.
  invalidJson,

  /// The JSON is valid but has another shape than the one asked: `map` on
  /// a JSON array, or `list` on a JSON object.
  unexpectedJsonShape,

  /// The text of a `.csv` or `.tsv` file opens a quoted cell and never
  /// closes it.
  invalidCsv,

  /// The JSON of a file mapped to a model does not fit the model: a key
  /// is missing, or a value has another type. The message names the key.
  jsonModelMismatch,
}
