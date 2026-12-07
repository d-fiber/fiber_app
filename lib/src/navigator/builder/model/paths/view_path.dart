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

import 'package:fiber_app/src/navigator/builder/model/paths/path_segment.dart';

/// The path that opens a view: its folders, its name unless it is the main
/// view of its folder, then one segment per path parameter.
///
/// ```dart
/// // lib/shop/product_view.dart, @NavigatorView(name: 'product'), required this.id
/// path.pattern; // /shop/product/:id
/// path.shape;   // /shop/product/:
/// ```
final class ViewPath {
  /// The segments of the path, from the root.
  final List<PathSegment> segments;

  /// The path as its route matches it: `/shop/product/:id`.
  final String pattern;

  /// The path made of [segments], from the root.
  ViewPath(this.segments)
    : pattern = '/${segments.map((segment) => segment.pattern).join('/')}';

  /// The path with its parameters unnamed (`/shop/product/:`): two views
  /// of the same shape open the same locations, whatever the names of
  /// their parameters.
  String get shape =>
      '/${[for (final segment in segments) switch (segment) {
          FixedSegment(:final text) => text,
          ParameterSegment() => ':',
        }].join('/')}';

  /// How many segments hold a parameter.
  int get parameterCount => segments.whereType<ParameterSegment>().length;

  @override
  String toString() => pattern;
}
