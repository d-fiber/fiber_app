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

import 'package:fiber_app/src/provider/debug/registry/debug_registry.dart';
import 'package:flutter/foundation.dart';

/// Called by the dispatcher of [notifier] on each notify.
@internal
void debugDispatcherNotify(ChangeNotifier notifier) {
  if (!kDebugMode || !debugRegistry.isEnabled) return;
  // Created if needed: a builder already in the tree when the tracking was
  // enabled explains its first tracked build with this notify.
  final record = debugRegistry.notifierRecord(notifier);
  debugRegistry.onNotify(record: record, isCounted: record.isListening);
}

/// Called by the dispatcher of [notifier] once its builders were evaluated
/// after notifies.
///
/// [isDeferred] tells that some builders are hidden and evaluate when they
/// are shown.
@internal
void debugDispatcherFlushed({
  required ChangeNotifier notifier,
  required bool isDeferred,
}) {
  if (!kDebugMode || !debugRegistry.isEnabled) {
    // Disabled: `disable` judged the pending notifies and none was recorded
    // since, so the lookup is skipped on every flush.
    return;
  }
  final record = debugRegistry.notifierRecords[notifier];
  if (record != null && record.pending.isNotEmpty) {
    debugRegistry.resolve(notifier: record, isDeferred: isDeferred);
  }
}
