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

/// How the content of a widget gives way to another one, such as the label of a button to its loader.
///
/// ```dart
/// FiberMotionFacet(contentSwapKind: FiberContentSwap.fadeThrough);
/// ```
enum FiberContentSwap {
  /// The old content fades out while the new one fades in, each in its own place.
  fade,

  /// The two contents blend into each other in one place, the size moving from one to the other.
  crossFade,

  /// The old content shrinks away while the new one grows in.
  scale,

  /// The old content fades out, then the new one fades in.
  fadeThrough,

  /// The old content slides up and away while the new one comes from below.
  slideUp,

  /// The old content slides down and away while the new one comes from above.
  slideDown,

  /// The old content slides toward the start while the new one comes from the end.
  slideStart,

  /// The old content slides toward the end while the new one comes from the start.
  slideEnd,

  /// The old content blurs away while the new one comes into focus.
  blurReplace,

  /// Each digit that changes rolls, up when the number grows and down when it falls.
  numericText,

  /// The new content pushes the old one out, as a new page does.
  push,

  /// The look moves smoothly from the old content to the new one, such as a weight or a color.
  interpolate,

  /// The new content shows at once.
  none,
}
