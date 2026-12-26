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
import 'package:fiber_provider_devtools/src/protocol/json/lenient_json.dart';

/// A place in the source that called `notifyListeners()` without rebuilding
/// anything.
final class UselessSite with Parity {
  /// The calling method, such as `CounterVM.increment (counter.dart:8:5)`,
  /// `<unknown>` when the runtime could not tell.
  final String origin;

  /// How many useless notifies came from this site.
  final int count;

  /// The frames of the call stack, innermost first, shown in a tooltip.
  final List<String> stack;

  /// The site [origin], which made [count] useless notifies.
  const UselessSite({required this.origin, required this.count, this.stack = const []});

  /// The site described by [json].
  factory UselessSite.fromJson(Map<String, Object?> json) => UselessSite(
    origin: lenientString(json['origin']) ?? '<unknown>',
    count: lenientInt(value: json['count']),
    stack: lenientStrings(json['stack']),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'origin', value: origin)
    ..value(name: 'count', value: count)
    ..value(name: 'stack', value: stack);
}
