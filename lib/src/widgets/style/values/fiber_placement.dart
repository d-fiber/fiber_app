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

/// Where a floating element sits around the widget it belongs to, written for the reading direction.
///
/// ```dart
/// FiberAnchor(fallbacks: <FiberPlacement>[FiberPlacement.bottomStart, FiberPlacement.topStart]);
/// ```
enum FiberPlacement {
  /// Above, centered.
  top,

  /// Above, lined up with the start edge.
  topStart,

  /// Above, lined up with the end edge.
  topEnd,

  /// Below, centered.
  bottom,

  /// Below, lined up with the start edge.
  bottomStart,

  /// Below, lined up with the end edge.
  bottomEnd,

  /// On the start side, centered.
  start,

  /// On the start side, lined up with the top edge.
  startTop,

  /// On the start side, lined up with the bottom edge.
  startBottom,

  /// On the end side, centered.
  end,

  /// On the end side, lined up with the top edge.
  endTop,

  /// On the end side, lined up with the bottom edge.
  endBottom,
}
