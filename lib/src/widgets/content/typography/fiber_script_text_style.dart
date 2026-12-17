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

import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The text style of one writing system, such as a taller line for Thai or a font for Japanese.
///
/// ```dart
/// FiberScriptTextStyle(script: 'Jpan', style: TextStyle(height: 1.6));
/// ```
final class FiberScriptTextStyle with Parity {
  /// The writing system, as its four-letter ISO 15924 code, such as `Arab` or `Jpan`.
  final String script;

  /// The style laid over the base style for that writing system.
  final TextStyle style;

  /// The values given, the others left unset.
  const FiberScriptTextStyle({required this.script, required this.style});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberScriptTextStyle copyWith({String? script, TextStyle? style}) =>
      FiberScriptTextStyle(script: script ?? this.script, style: style ?? this.style);

  /// These values, with each value [other] sets taking the place of the one here.
  FiberScriptTextStyle merge(FiberScriptTextStyle? other) =>
      other == null ? this : FiberScriptTextStyle(script: other.script, style: other.style);

  @override
  void props(ParityProps props) => props
    ..value('script', script)
    ..value('style', style);
}
