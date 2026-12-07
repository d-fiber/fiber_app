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

import 'package:fiber_app/src/provider/scope/multi/provider_multi_slot.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The common base of the `ProviderMultiN` widgets: a subclass lists its
/// [slots] and gives the notifiers to its builder in [buildScreen].
///
/// ```dart
/// @override
/// List<ProviderMultiSlot<ChangeNotifier>> get slots => [
///   ProviderMultiSlot<P1>(create1),
///   ProviderMultiSlot<P2>(create2),
/// ];
///
/// @override
/// Widget buildScreen(BuildContext context) => builder(
///   context: context,
///   provider1: findNotifier<P1>(context),
///   provider2: findNotifier<P2>(context),
/// );
/// ```
@internal
abstract base class ProviderMulti extends StatelessWidget {
  /// A screen built once with the notifiers of [slots].
  const ProviderMulti({super.key});

  /// The notifiers, the first one outermost: each can read the ones before
  /// it.
  @protected
  List<ProviderMultiSlot<ChangeNotifier>> get slots;

  /// Builds the screen once, below every notifier of [slots].
  @protected
  Widget buildScreen(BuildContext context);

  @override
  Widget build(BuildContext context) {
    final slots = this.slots;
    assert(_hasDistinctTypes(slots), _distinctTypesMessage(slots));
    return slots.reversed.fold<Widget>(
      Builder(builder: buildScreen),
      (nested, slot) => slot.wrap(nested),
    );
  }

  /// Whether each slot has its own type: `context.read<P>()` could not tell
  /// two notifiers of the same type apart.
  static bool _hasDistinctTypes(
    List<ProviderMultiSlot<ChangeNotifier>> slots,
  ) => {for (final slot in slots) slot.type}.length == slots.length;

  static String _distinctTypesMessage(
    List<ProviderMultiSlot<ChangeNotifier>> slots,
  ) {
    final names = [for (var i = 1; i <= slots.length; i++) 'P$i'];
    final types = [for (final slot in slots) slot.type];
    return 'ProviderMulti${slots.length}: each Provider must have its own '
        'type, got <${names.join(', ')}> = <${types.join(', ')}>.';
  }
}
