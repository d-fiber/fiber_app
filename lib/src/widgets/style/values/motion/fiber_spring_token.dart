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

/// A spring of the theme, named by its use, as the motion schemes of Material 3 name them.
///
/// Spatial springs move, grow and morph, and may bounce; effect springs fade and change colors, and never bounce:
///
/// ```dart
/// FiberMotionSpec.themed(FiberSpringToken.defaultSpatial);
/// ```
enum FiberSpringToken {
  /// A quick spring that moves a small thing, such as the thumb of a switch.
  fastSpatial,

  /// The spring that moves most things.
  defaultSpatial,

  /// A slow spring that moves a large thing, such as a sheet.
  slowSpatial,

  /// A quick spring for a small change of color or opacity.
  fastEffects,

  /// The spring for most changes of color or opacity.
  defaultEffects,

  /// A slow spring for a large change of color or opacity.
  slowEffects,
}
