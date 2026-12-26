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

import 'package:fiber_app/src/state/select/snapshot/snapshot.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// What a `ProviderBuilder` tells the tracking right before it calls its
/// builder.
@internal
final class DebugBuild {
  /// The state of the `ProviderBuilder`.
  final State state;

  /// The notifier it reads.
  final ChangeNotifier notifier;

  /// Whether it has a `select`.
  final bool isSelecting;

  /// Its `debugLabel`.
  final String? debugLabel;

  /// Its `child`, kept across its rebuilds.
  final Widget? child;

  /// Whether it never built successfully before. `null` lets the tracking
  /// decide from what it saw.
  final bool? isFirstBuild;

  /// The snapshot of the selected value of its last successful build, or
  /// [changedSnapshot] when there is none.
  final Object? previousSnapshot;

  /// The snapshot of the selected value of this build, or [changedSnapshot]
  /// without select.
  final Object? snapshot;

  /// The build of [state] with [notifier].
  const DebugBuild({
    required this.state,
    required this.notifier,
    required this.isSelecting,
    this.debugLabel,
    this.child,
    this.isFirstBuild,
    this.previousSnapshot = changedSnapshot,
    this.snapshot = changedSnapshot,
  });
}
