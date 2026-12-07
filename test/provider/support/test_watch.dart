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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/widgets.dart';

/// A shorthand for `ProviderBuilder<T>(select:)` used by the tests and the
/// fuzz harness: `provider.watch(select, builder)`.
extension TestWatchExtension<S> on ProviderNotifier<S> {
  /// A [ProviderBuilder] of this notifier that rebuilds [builder] when
  /// [select] changes.
  ///
  /// The notifier is looked up as `ProviderNotifier<S>`.
  Widget watch<V>({
    required V Function(S state) select,
    required Widget Function(V value) builder,
    Key? key,
  }) {
    return ProviderStateNotifier<ProviderNotifier<S>>.value(
      key: key,
      value: this,
      child: ProviderBuilder<ProviderNotifier<S>>(
        select: (p) => select(p.state),
        builder: (p) => builder(select(p.state)),
      ),
    );
  }
}
