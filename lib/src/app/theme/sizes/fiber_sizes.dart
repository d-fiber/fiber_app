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

/// The sizes of the components of a theme, in logical pixels, in groups:
/// the icons, the height of the controls, the avatars, and the groups the
/// app adds.
///
/// Each group is a class of the app in `lib/src/common/theme/sizes.dart`,
/// given by a getter of `Sizes` named after it, the way `Colors` gives its
/// groups of colors, so that a screen reads `Theme.sizes.control.medium`.
/// Fiber asks for no group: it only reads, through the `Icon` the build
/// generates, the `standard` size of the icons, which the group of icons
/// inherits from `FiberIconSizes` and which follows the guidelines of the
/// system the app runs on. `fiber create` writes every other size:
///
/// ```dart
/// final class Sizes extends FiberSizes {
///   const Sizes();
///
///   IconSizes get icon => const IconSizes();
///
///   ControlSizes get control => const ControlSizes();
/// }
///
/// final class IconSizes extends FiberIconSizes {
///   const IconSizes();
///
///   double get small => 16;
/// }
///
/// final class ControlSizes {
///   const ControlSizes();
///
///   double get medium => 48;
/// }
///
/// SizedBox(height: Theme.sizes.control.medium, child: button);
/// ```
abstract base class FiberSizes {
  /// The sizes of a theme.
  const FiberSizes();
}
