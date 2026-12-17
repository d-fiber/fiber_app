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

import 'package:fiber_app/src/widgets/style/states/fiber_custom_state.dart';
import 'package:fiber_app/src/widgets/style/states/fiber_state_values.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The looks a widget takes while it is in a state of the app, such as the bold title of an unread message.
///
/// It is a value layer, read after those of Fiber: a row that is both selected and unread takes its selected looks when
/// the style gives them.
///
/// ```dart
/// FiberCustomLayer<Color>(state: pinned, values: FiberStateValues<Color>(normal: amber, pressed: darkAmber));
/// ```
final class FiberCustomLayer<T extends Object> with Parity {
  /// The state of the app the layer follows.
  final FiberCustomState state;

  /// The values of the widget in [state], for each state that follows the user.
  final FiberStateValues<T> values;

  /// The [values] of a widget in [state].
  const FiberCustomLayer({required this.state, required this.values});

  /// This layer with those given changed.
  FiberCustomLayer<T> copyWith({FiberCustomState? state, FiberStateValues<T>? values}) =>
      FiberCustomLayer<T>(state: state ?? this.state, values: values ?? this.values);

  /// This layer, with each value turned by [convert].
  FiberCustomLayer<R> map<R extends Object>(R Function(T value) convert) =>
      FiberCustomLayer<R>(state: state, values: values.map(convert));

  @override
  void props(ParityProps props) => props
    ..value('state', state)
    ..value('values', values);
}
