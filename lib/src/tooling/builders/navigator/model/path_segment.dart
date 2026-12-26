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

import 'package:fiber_app/src/tooling/builders/navigator/model/view_parameter.dart';

/// One segment of the path of a view, the text between two `/`.
///
/// A segment is the same in every location of the view
/// ([FixedSegment]), or holds the value of a path parameter
/// ([ParameterSegment]).
sealed class PathSegment {
  /// A segment, for the subclasses.
  const PathSegment();

  /// This segment as the pattern of its route writes it: `product`, `:id`.
  String get pattern;
}

/// A segment written as is in every location of its view: a folder or the
/// name of the view, in kebab-case (`shop-cart`).
final class FixedSegment extends PathSegment {
  /// The text of the segment, without `/`.
  final String text;

  /// The segment [text].
  const FixedSegment(this.text);

  @override
  String get pattern => text;
}

/// A segment that holds the value of [parameter] (`:id`).
final class ParameterSegment extends PathSegment {
  /// The path parameter whose value the segment holds.
  final PathParameter parameter;

  /// The segment of [parameter].
  const ParameterSegment(this.parameter);

  @override
  String get pattern => ':${parameter.name}';
}
