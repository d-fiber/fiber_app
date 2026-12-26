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

import 'package:fiber_app/src/values/design/color/fill.dart';
import 'package:fiber_app/src/values/design/color/shimmer.dart';
import 'package:fiber_app/src/values/design/motion/motion_spec.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

part 'image_placeholders/blurred_placeholder.dart';
part 'image_placeholders/fill_placeholder.dart';
part 'image_placeholders/icon_placeholder.dart';
part 'image_placeholders/initials_placeholder.dart';
part 'image_placeholders/no_placeholder.dart';
part 'image_placeholders/shimmer_placeholder.dart';

/// What shows in place of an image while it loads, or when it fails.
///
/// ```dart
/// ImageFacet(placeholder: ShimmerPlaceholder(shimmer: Shimmer(period: Duration(seconds: 1))));
/// ```
///
/// The list of placeholders is closed: an app switches on them.
sealed class ImagePlaceholder with Parity {
  /// A imageplaceholder of its own kind.
  const ImagePlaceholder();
}
