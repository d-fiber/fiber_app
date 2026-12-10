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

import 'package:flutter/foundation.dart';

/// [segment], one segment of a path, decoded; `null` when its escapes are
/// broken (`%E0`, which is not UTF-8), so that such a URL shows the not
/// found screen instead of failing.
@internal
String? decodeSegmentOrNull(String segment) => _decodedOrNull(text: segment, decode: Uri.decodeComponent);

/// The parameters of [query] whose escapes are sound, the others left out.
/// When a key is repeated, the last value wins.
///
/// ```dart
/// decodableQueryParameters('tab=2&q=%E0'); // {tab: 2}
/// ```
@internal
Map<String, String> decodableQueryParameters(String query) => {
  for (final pair in query.split('&'))
    if (_decodedPair(pair) case final decoded?) decoded.key: decoded.value,
};

/// The key and value of [pair] (`tab=2`), `null` when either has a broken
/// escape.
MapEntry<String, String>? _decodedPair(String pair) {
  final equals = pair.indexOf('=');
  final key = _decodedOrNull(text: equals < 0 ? pair : pair.substring(0, equals), decode: Uri.decodeQueryComponent);
  final value = _decodedOrNull(text: equals < 0 ? '' : pair.substring(equals + 1), decode: Uri.decodeQueryComponent);
  if (key == null || value == null) return null;
  return MapEntry(key, value);
}

/// [text] read back by [decode], `null` when [decode] finds a broken
/// escape.
String? _decodedOrNull({required String text, required String Function(String text) decode}) {
  try {
    return decode(text);
  } on FormatException {
    return null;
  }
}
