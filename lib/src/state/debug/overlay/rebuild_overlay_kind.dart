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

/// The kind of widget a badge of the rebuild overlay is drawn on, and how
/// the overlay writes its count.
///
/// ```dart
/// RebuildOverlayKind.opacity.badgePrefix; // 'o', for the badge 'o3'
/// RebuildOverlayKind.paint.describeCount(3); // '3 repaints'
/// ```
enum RebuildOverlayKind {
  /// A `ProviderBuilder`: the badge counts its builds.
  builder(badgePrefix: '', countNoun: 'builds'),

  /// A `ProviderOpacity`: the badge counts the opacity updates, which do not
  /// rebuild.
  opacity(badgePrefix: 'o', countNoun: 'opacity updates'),

  /// A `ProviderPaint`: the badge counts the repaints after notifies, which
  /// do not rebuild.
  paint(badgePrefix: 'p', countNoun: 'repaints');

  /// The letter before the count in a badge: none for a builder, `o` for an
  /// opacity widget, `p` for a paint widget.
  @internal
  final String badgePrefix;

  /// What the count counts, in words.
  final String _countNoun;

  /// The kind whose badge starts with [badgePrefix] and whose count reads
  /// as [_countNoun].
  const RebuildOverlayKind({required this.badgePrefix, required this._countNoun});

  /// [count] builds or updates in words, as a tap on the badge prints them.
  @internal
  String describeCount(int count) => '$count $_countNoun';
}
