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

import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// An outline the app draws itself, for a shape no other `Shape` gives,
/// such as a ticket with a notch on each side.
///
/// The app writes it as a constant class, so that a style holding it stays
/// constant and comparable:
///
/// ```dart
/// final class TicketPath extends ShapePath {
///   const TicketPath();
///
///   @override
///   Path pathOf(Rect rect, {TextDirection? textDirection}) => Path()..addRect(rect);
///
///   @override
///   void props(ParityProps props) {}
/// }
///
/// const PathShape(path: TicketPath());
/// ```
abstract base class ShapePath with Parity {
  /// An outline.
  const ShapePath();

  /// The outline of a shape that fills [rect], for content laid out in
  /// [textDirection].
  Path pathOf({required Rect rect, TextDirection? textDirection});

  /// This outline and [other] blended at [t], from 0, this outline, to 1,
  /// [other], or `null`, the default, to morph one outline into the other
  /// point by point.
  ///
  /// An outline with values of its own blends them, so that a theme change
  /// keeps its form:
  ///
  /// ```dart
  /// @override
  /// ShapePath? blendWith(ShapePath other, double t) => switch (other) {
  ///   TicketPath(:final notch) => TicketPath(notch: this.notch + (notch - this.notch) * t),
  ///   _ => null,
  /// };
  /// ```
  ShapePath? blendWith({required ShapePath other, required double t}) => null;
}
