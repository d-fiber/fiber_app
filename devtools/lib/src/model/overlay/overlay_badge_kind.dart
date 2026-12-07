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

/// What a badge of the on-device rebuild overlay counts, mirroring
/// `RebuildOverlayKind` of the runtime.
///
/// ```dart
/// OverlayBadgeKind.parse('paint'); // OverlayBadgeKind.paint
/// OverlayBadgeKind.parse(null); // OverlayBadgeKind.builder
/// OverlayBadgeKind.parse('glow'); // OverlayBadgeKind.unknown
/// ```
enum OverlayBadgeKind {
  /// A `ProviderBuilder`: the badge counts its builds.
  builder,

  /// A `ProviderOpacity`: the badge counts the opacity updates.
  opacity,

  /// A `ProviderPaint`: the badge counts the repaints after notifies.
  paint,

  /// A kind sent by a runtime newer than this extension.
  unknown;

  /// The kind named [name] on the wire.
  ///
  /// A missing name means [builder], the only kind older runtimes sent; a
  /// name no value has gives [unknown].
  static OverlayBadgeKind parse(String? name) =>
      name == null ? builder : values.asNameMap()[name] ?? unknown;
}
