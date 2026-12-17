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

import 'package:fiber_app/src/widgets/style/context/fiber_context_condition.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// A value that applies in a context only, such as the rounded top corners of the first row of a list.
///
/// ```dart
/// FiberContextVariant<double>(
///   when: FiberContextCondition(isAccessibilityTextSize: true),
///   value: 64,
/// );
/// ```
final class FiberContextVariant<T extends Object> with Parity {
  /// The context the value applies in.
  final FiberContextCondition when;

  /// The value in that context.
  final T value;

  /// [value] while the context meets [when].
  const FiberContextVariant({required this.when, required this.value});

  /// This variant with those given changed.
  FiberContextVariant<T> copyWith({FiberContextCondition? when, T? value}) =>
      FiberContextVariant<T>(when: when ?? this.when, value: value ?? this.value);

  @override
  void props(ParityProps props) => props
    ..value('when', when)
    ..value('value', value);
}
