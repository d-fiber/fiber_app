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

/// How much room a formatted phrase takes.
///
/// Pick it from where the text goes: [long] for a sentence or a screen
/// reader, [short] for a list or a card, [narrow] for a badge or a chart
/// axis. A language with no narrow form for a phrase uses its short one, and
/// one with no short form uses the long one.
///
/// ```dart
/// Format.relative.format(value: -3, unit: .day, style: .long);   // il y a 3 jours
/// Format.relative.format(value: -3, unit: .day, style: .narrow); // -3 j
/// Format.unit.format(value: 5, unit: .minute, style: .short);    // 5 min
/// ```
enum FormatStyle {
  /// Every word spelled out: `3 days ago`, `5 minutes`.
  long,

  /// Abbreviated words: `3 days ago`, `5 min`.
  short,

  /// Symbols only, as tight as the language allows: `3d ago`, `5m`.
  narrow,
}
