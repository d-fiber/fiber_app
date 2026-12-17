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

/// How high a surface sits above the screen, which lightens the colors of the dark mode in a sheet or a popover, as
/// iOS does.
///
/// A `ThemeColor` gives a color for [elevated] when the app wants one, and keeps its own color otherwise. A screen is
/// at [base]; the widgets that open over it, such as a sheet, show their content at [elevated]:
///
/// ```dart
/// Color get surface => const ThemeColor(
///   light: Color(0xFFFFFFFF),
///   dark: Color(0xFF000000),
///   elevated: ThemeColor(light: Color(0xFFFFFFFF), dark: Color(0xFF1C1C1E)),
/// ).color;
/// ```
enum FiberInterfaceLevel {
  /// The level of a screen.
  base,

  /// The level of what opens over a screen: a sheet, a popover, a menu.
  elevated,
}
