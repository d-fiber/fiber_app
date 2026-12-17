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

/// How wide a window or a container is, in the five classes of Material 3, from a phone held upright to a wide desktop.
///
/// A value that changes with the room it has, such as a row that becomes a column on a phone, is given per class in a
/// `FiberResponsive`:
///
/// ```dart
/// FiberSizeClass.ofWidth(390); // compact
/// FiberSizeClass.ofWidth(1024); // expanded
/// ```
enum FiberSizeClass {
  /// Narrower than 600 logical pixels, such as a phone held upright.
  compact,

  /// From 600 to 840, such as a tablet held upright or a folded-out phone.
  medium,

  /// From 840 to 1200, such as a tablet held sideways or a small window.
  expanded,

  /// From 1200 to 1600, such as a laptop.
  large,

  /// From 1600 on, such as a wide desktop screen.
  extraLarge;

  /// The class of [width], in logical pixels.
  static FiberSizeClass ofWidth(double width) => switch (width) {
    < 600 => compact,
    < 840 => medium,
    < 1200 => expanded,
    < 1600 => large,
    _ => extraLarge,
  };
}
