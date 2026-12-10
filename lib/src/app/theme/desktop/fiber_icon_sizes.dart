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

import 'package:fiber_app/src/app/platform/fiber_platform_family.dart';
import 'package:fiber_app/src/app/theme/sizes/family_icon_sizes.dart';

/// The sizes of the icons of the app, which its group of icon sizes
/// extends in `lib/src/common/theme/sizes.dart`.
///
/// Fiber gives `standard`, the size of an icon that gives none, as the
/// guidelines of each system ask for it, 16 on macOS, Windows and Linux.
/// The app writes its own scale next to it:
///
/// ```dart
/// final class IconSizes extends FiberIconSizes {
///   const IconSizes();
///
///   double get small => 12;
///
///   double get large => 20;
/// }
///
/// Icon.heartFill(size: Theme.sizes.icon.large);
/// ```
abstract base class FiberIconSizes extends FamilyIconSizes {
  /// The icon sizes of the app.
  const FiberIconSizes() : super(FiberPlatformFamily.desktop);
}
