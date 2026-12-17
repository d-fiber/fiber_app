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

/// The color space a gradient blends its colors in.
///
/// Flutter blends in sRGB, where a blue that meets a yellow passes through a dull grey. Fiber adds the stops in between
/// itself, computed in the space asked, so that the middle of the gradient keeps its life:
///
/// ```dart
/// FiberFill.gradient(gradient, space: FiberGradientSpace.oklch);
/// ```
enum FiberGradientSpace {
  /// The colors as they are written: what Flutter does alone.
  srgb,

  /// Light added as it is in the world: brighter in the middle than sRGB.
  linear,

  /// A space where equal steps look equal: smooth, with no grey middle.
  oklab,

  /// Oklab turned around its hue: the hue turns the short way and the colors stay vivid.
  oklch,

  /// As [oklch], with the hue turning the long way round, through every color in between.
  oklchLonger,
}
