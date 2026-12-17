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

import 'package:fiber_app/src/tooling/widgets/model/facet_parameter.dart';
import 'package:fiber_app/src/tooling/widgets/model/theme_value.dart';

/// The styles a part of the theme gives the widgets built on it, such as the
/// surfaces of `Theme.surfaces` for `Pressable` and `Bounceable`, and the
/// facets of their style class.
///
/// ```dart
/// const ThemeStyles(part: 'FiberSurfaces', style: 'FiberSurfaceStyle', code: 'Theme.surfaces', getters: [], facets: []);
/// ```
final class ThemeStyles {
  /// The class of Fiber the part extends, such as `FiberSurfaces`.
  final String part;

  /// The class of the styles, such as `FiberSurfaceStyle`.
  final String style;

  /// The code that reads the part, such as `Theme.surfaces`, null when the
  /// theme has no such part.
  final String? code;

  /// The getters of the part that give a style.
  final List<ThemeValue> getters;

  /// The facets of the style class, in the order of its mixins, for every
  /// family.
  final List<FacetParameter> facets;

  /// The styles of [part].
  const ThemeStyles({
    required this.part,
    required this.style,
    required this.code,
    required this.getters,
    required this.facets,
  });

  /// The getter named [name], null when the part has none.
  ThemeValue? getterNamed(String name) {
    for (final getter in getters) {
      if (getter.name == name) {
        return getter;
      }
    }
    return null;
  }
}
