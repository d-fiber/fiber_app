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

/// A short verdict on how well the `select` of a builder avoids rebuilds.
///
/// Computed by `ConsumerInfo.efficacy` and shown in the builders table next
/// to the hints of the runtime.
enum Efficacy {
  /// `select` filters at least half of the notifies.
  good('select filters most notifies'),

  /// `select` filters less than half of the notifies.
  fair('select filters less than half of the notifies'),

  /// The runtime sent hints for this builder.
  warning('see hints'),

  /// The builder has no `select`.
  noSelect('no select: rebuilds on every notify'),

  /// The builder has no `select` and is often rebuilt by notifies.
  noSelectHot('no select and often notified: consider select'),

  /// Too few `select` evaluations to judge.
  unknown('not enough evaluations');

  /// The sentence shown in the builders table.
  final String description;

  const Efficacy(this.description);
}
