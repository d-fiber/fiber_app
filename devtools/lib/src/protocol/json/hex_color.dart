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

import 'dart:ui' show Color;

/// The color written as `#aarrggbb` or `#rrggbb` in [value], the format of
/// `RebuildOverlayEntry.toJson`.
///
/// Returns `null` when [value] is missing, has no leading `#`, or is not 6 or
/// 8 hexadecimal digits. Six digits mean an opaque color.
///
/// ```dart
/// parseHexColor('#43a047'); // Color(0xFF43A047)
/// parseHexColor('43a047'); // null
/// ```
Color? parseHexColor(String? value) {
  if (value == null || !value.startsWith('#')) return null;
  var hex = value.substring(1);
  if (hex.length == 6) {
    hex = 'ff$hex';
  }
  final parsed = int.tryParse(hex, radix: 16);
  return parsed == null || hex.length != 8 ? null : Color(parsed);
}
