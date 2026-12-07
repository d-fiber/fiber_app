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

import 'package:flutter/foundation.dart';

/// The notifier types and calling lines already warned about.
final Set<String> _warnedSites = {};

/// Warns, once per notifier type and calling [site], that a notifier of
/// type [notifierType] received a `notifyListeners()` after it was
/// disposed.
@internal
void debugWarnNotifyAfterDisposeOnce({
  required Type notifierType,
  required String site,
}) {
  if (!_warnedSites.add('$notifierType $site')) return;
  debugPrint(
    'provider: $notifierType.notifyListeners() was called '
    'after dispose (ignored), from:\n'
    '    $site\n'
    'Something kept running after the page was closed. Either:\n'
    '  - an async method completed after dispose (e.g. '
    '`await fetch(); notifyListeners();`): check `if (disposed) return;` '
    'after each await;\n'
    '  - or a stream subscription, Timer or listener was not cancelled: '
    'add .store(this) to the subscription, or cancel it in dispose() '
    '(a subscription keeps this notifier in memory).',
  );
}
