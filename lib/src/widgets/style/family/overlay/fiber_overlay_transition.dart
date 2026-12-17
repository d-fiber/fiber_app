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

/// How a dialog, a menu, a toast or a sheet comes in and goes away.
///
/// ```dart
/// FiberOverlayFacet(transition: FiberOverlayTransition.fadeScale);
/// ```
enum FiberOverlayTransition {
  /// It fades in and out.
  fade,

  /// It grows in and shrinks away.
  scale,

  /// It fades and grows in, then fades and shrinks away.
  fadeScale,

  /// It slides in from the top edge of the screen.
  slideFromTop,

  /// It slides in from the bottom edge of the screen.
  slideFromBottom,

  /// It slides in from the edge the reading starts from.
  slideFromStart,

  /// It slides in from the edge the reading ends at.
  slideFromEnd,

  /// It rises from the bottom and follows a drag, as a sheet does.
  sheet,

  /// It comes into focus from a blur, and goes back to one.
  blur,

  /// It pushes what was there away, as a new page does.
  push,

  /// It shows and goes at once.
  none,
}
