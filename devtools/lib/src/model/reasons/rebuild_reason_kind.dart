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

import 'dart:ui' show Color;

/// Why a `ProviderBuilder` was built, mirroring `RebuildReason` of the
/// runtime with the same names, descriptions and colors.
///
/// The colors are the ones of the on-device overlay, so a reason looks the
/// same in the app and in DevTools. A name this extension does not know
/// parses as [unknown] instead of failing.
///
/// ```dart
/// RebuildReasonKind.parse('selectChanged'); // RebuildReasonKind.selectChanged
/// RebuildReasonKind.parse('teleported'); // RebuildReasonKind.unknown
/// ```
enum RebuildReasonKind {
  /// The first build of the builder.
  firstBuild(description: 'first build', color: Color(0xFF9E9E9E)),

  /// The builder now reads another notifier instance.
  notifierChanged(
    description: 'notifier instance changed',
    color: Color(0xFFE53935),
  ),

  /// The parent widget rebuilt the builder.
  parentRebuilt(description: 'parent rebuilt it', color: Color(0xFF8E24AA)),

  /// The builder became visible again.
  shownAgain(
    description: 'shown again after being hidden',
    color: Color(0xFF1E88E5),
  ),

  /// The value returned by `select` changed after a notify.
  selectChanged(description: 'select changed', color: Color(0xFF43A047)),

  /// The builder has no `select`, so every notify rebuilds it.
  noSelect(description: 'notified (no select)', color: Color(0xFFFB8C00)),

  /// Another cause: an inherited dependency, a hot reload.
  other(
    description: 'other (dependency changed, hot reload, ...)',
    color: Color(0xFF6D4C41),
  ),

  /// A reason sent by a runtime newer than this extension.
  unknown(description: 'unknown reason', color: Color(0xFF607D8B));

  /// The sentence shown in tooltips, the same as `RebuildReason.description`.
  final String description;

  /// The color of the reason in the timeline, the tables and the overlay.
  final Color color;

  const RebuildReasonKind({required this.description, required this.color});

  /// The reason named [name], or [unknown] when no value has that name.
  static RebuildReasonKind parse(String? name) =>
      values.asNameMap()[name] ?? unknown;
}
