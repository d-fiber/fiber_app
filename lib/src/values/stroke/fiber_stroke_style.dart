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

/// How a line is drawn: a border side, a focus ring or a separator.
///
/// ```dart
/// FiberBorderSide(width: 1, style: FiberStrokeStyle.dashed, dashPattern: <double>[6, 4]);
/// ```
enum FiberStrokeStyle {
  /// One unbroken line.
  solid,

  /// Dashes, as the dash pattern of the side spaces them.
  dashed,

  /// Round dots, as wide as the line.
  dotted,

  /// Two thin lines with a gap between them, as wide in all as the side.
  doubleLine,

  /// A line that looks carved in: its outer half darker than its inner half.
  groove,

  /// A line that looks raised: its outer half lighter than its inner half.
  ridge,

  /// The area looks pressed in: the top and start sides darker than the others.
  inset,

  /// The area looks raised: the top and start sides lighter than the others.
  outset,

  /// A wave, as high and as long as the wave of the side.
  wavy,

  /// No line at all, while the side keeps its width in the layout.
  none,
}
