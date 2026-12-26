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

import 'package:fiber_app/src/widgets/facets/content/separator/has_separator.dart';
import 'package:fiber_app/src/widgets/facets/content/separator/separator_facet.dart';
import 'package:fiber_app/src/widgets/style/core/style.dart';

/// The style of the lines between the segments of a segmented control.
final class DividerPartStyle extends Style with HasSeparator {
  @override
  final SeparatorFacet? separator;

  /// A style with the facets given, every other left unset.
  const DividerPartStyle({this.separator});

  /// This style with those given changed; a function given sets its facet, to null too.
  DividerPartStyle copyWith({SeparatorFacet? Function()? separator}) =>
      DividerPartStyle(separator: separator == null ? this.separator : separator());

  /// This style with the facets of [other] merged over it, field by field: a field [other] sets wins, a field it leaves
  /// null keeps this one.
  DividerPartStyle merge(DividerPartStyle? other) =>
      other == null ? this : DividerPartStyle(separator: separator?.merge(other.separator) ?? other.separator);
}
