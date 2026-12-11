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

/// The requests provider, in `package:fiber_app`, answers in a debug app, with the same
/// names as the constants of `ProviderDebug`.
///
/// The extension does not import `package:fiber_app`, so the names are
/// repeated here, and `test/contract/contract_test.dart` fails as soon as
/// one of them is renamed.
///
/// ```dart
/// manager.callServiceExtensionOnMainIsolate(ProviderExtension.stats.method);
/// ```
enum ProviderExtension {
  /// Answers `ProviderStats.toJson`, read into a `StatsSnapshot`.
  stats('ext.provider.stats'),

  /// Clears the counters of the runtime.
  reset('ext.provider.reset'),

  /// Turns the tracking on or off (`enabled=true|false`) and answers the new
  /// state.
  setEnabled('ext.provider.setEnabled'),

  /// Shows or hides the on-device rebuild overlay (`enabled=true|false`) and
  /// answers its state and badges.
  overlay('ext.provider.overlay'),

  /// Reads or writes `ProviderDebug.isExplainingRebuilds` (`enabled`) and
  /// `explainFirstBuilds`.
  ///
  /// Older versions of provider do not answer it.
  explainRebuilds('ext.provider.explainRebuilds'),

  /// Reads or writes `ProviderDebug.isWarningOnUselessNotify` (`enabled`).
  warnOnUselessNotify('ext.provider.warnOnUselessNotify');

  /// The name of the service extension, as registered by the runtime.
  final String method;

  /// The extension registered under [method].
  const ProviderExtension(this.method);
}
