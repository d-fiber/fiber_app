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

import 'package:fiber_app/src/state/notifier/provider_notifier.dart' show ProviderNotifier;
import 'package:fiber_app/src/state/notifier/resources/debug_live_subscriptions.dart';
import 'package:flutter/foundation.dart';

/// What [notifiers], created during a run of the kit, still hold: one line
/// per leak, empty when there is none.
///
/// A notifier not disposed is a leak only when [isDisposeRequired] is `true`
/// (its screen was unmounted). A disposed notifier that still holds
/// subscriptions usually has a `dispose()` override that does not call
/// `super.dispose()`.
@internal
List<String> describeLeaks({required Iterable<ProviderNotifier<Object?>> notifiers, required bool isDisposeRequired}) =>
    [
      for (final notifier in notifiers)
        if (!notifier.isDisposed && isDisposeRequired)
          '${describeIdentity(notifier)} was created and never disposed'
        else if (notifier.isDisposed && !debugLiveSubscriptions(notifier).isEmpty)
          _describeHeldSubscriptions(notifier),
    ];

String _describeHeldSubscriptions(ProviderNotifier<Object?> notifier) =>
    '${describeIdentity(notifier)} was disposed but still holds '
    '${debugLiveSubscriptions(notifier)} (a dispose() override that does '
    'not call super.dispose()?)';
