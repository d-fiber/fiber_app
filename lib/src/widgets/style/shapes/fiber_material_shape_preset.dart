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

/// A shape of the Material 3 Expressive set, for avatars, loaders and decorative buttons.
///
/// Fiber draws each one with its own polygons and stars, smoothed, so the shapes match those of Material in spirit and
/// may differ a little in detail:
///
/// ```dart
/// FiberMaterialShape(FiberMaterialShapePreset.cookie9Sided);
/// ```
enum FiberMaterialShapePreset {
  /// A circle.
  circle,

  /// A square with soft corners.
  square,

  /// A slanted square, leaning forward.
  slanted,

  /// An arch: round at the top, square at the bottom.
  arch,

  /// A fan: a square with one fully round corner.
  fan,

  /// An arrow pointing up.
  arrow,

  /// A half circle.
  semiCircle,

  /// An oval.
  oval,

  /// A pill.
  pill,

  /// A triangle with soft corners.
  triangle,

  /// A diamond, taller than wide.
  diamond,

  /// A clam shell.
  clamShell,

  /// A pentagon with soft corners.
  pentagon,

  /// A cut gem.
  gem,

  /// A sun with eight short rays.
  sunny,

  /// A sun with eight long rays.
  verySunny,

  /// A cookie with four soft bumps.
  cookie4Sided,

  /// A cookie with six soft bumps.
  cookie6Sided,

  /// A cookie with seven soft bumps.
  cookie7Sided,

  /// A cookie with nine soft bumps.
  cookie9Sided,

  /// A cookie with twelve soft bumps.
  cookie12Sided,

  /// A ghost: round at the top, waved at the bottom.
  ghostish,

  /// A clover with four leaves.
  clover4Leaf,

  /// A clover with eight leaves.
  clover8Leaf,

  /// A burst with twelve sharp points.
  burst,

  /// A burst with ten soft points.
  softBurst,

  /// A boom with fifteen sharp, deep points.
  boom,

  /// A boom with sixteen soft points.
  softBoom,

  /// A flower with eight petals.
  flower,

  /// A puffy cloud.
  puffy,

  /// A puffy diamond.
  puffyDiamond,

  /// A circle drawn in pixels.
  pixelCircle,

  /// A triangle drawn in pixels.
  pixelTriangle,

  /// A bun: a pill pinched in the middle.
  bun,

  /// A heart.
  heart,
}
