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

part of '../shape.dart';

/// An outline written as the `d` attribute of an SVG path, so that it can
/// be copied from a design tool and edited in forge.
final class SvgPathShape extends Shape {
  /// The outline, in the commands of SVG: M, L, H, V, C, S, Q, T, A and Z.
  final String pathData;

  /// The area the outline is drawn in, stretched to fill the widget; the
  /// bounds of the outline when null.
  final Rect? viewBox;

  /// The outline of [pathData].
  const SvgPathShape({required this.pathData, this.viewBox});

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) =>
      fitPath(path: parseSvgPath(pathData), rect: rect, viewBox: viewBox);

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  SvgPathShape copyWith({String? pathData, Rect? Function()? viewBox}) =>
      SvgPathShape(pathData: pathData ?? this.pathData, viewBox: viewBox == null ? this.viewBox : viewBox());

  @override
  void props(ParityProps props) => props
    ..value(name: 'pathData', value: pathData)
    ..value(name: 'viewBox', value: viewBox);
}
