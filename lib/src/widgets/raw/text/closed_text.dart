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

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// How a text reads once closed at a number of lines: whether those lines
/// cut it, and how tall they are.
@internal
final class ClosedText {
  /// Whether the text needs more lines than it is given.
  final bool isCut;

  /// The height of the closed text, or of the whole text when it fits.
  final double height;

  /// A text closed at [height], cut or not.
  const ClosedText({required this.isCut, required this.height});

  /// [text] in [style] closed at [maxLines] lines, as `Text` draws it at
  /// [maxWidth] in [context].
  factory ClosedText.measure({
    required BuildContext context,
    required String text,
    required TextStyle style,
    required double maxWidth,
    required int maxLines,
    required TextAlign textAlign,
  }) {
    final painter = layOutText(
      context: context,
      text: text,
      style: style,
      maxWidth: maxWidth,
      maxLines: maxLines,
      textAlign: textAlign,
    );
    final closed = ClosedText(isCut: painter.didExceedMaxLines, height: painter.height);
    painter.dispose();
    return closed;
  }
}

/// [text] in [style] laid out at [maxWidth], as `Text` draws it with the
/// text scale and the direction of [context], at most [maxLines] long.
///
/// The caller disposes the painter once it has read the measure.
@internal
TextPainter layOutText({
  required BuildContext context,
  required String text,
  required TextStyle style,
  required double maxWidth,
  int? maxLines,
  TextAlign textAlign = TextAlign.start,
}) => TextPainter(
  text: TextSpan(text: text, style: style),
  maxLines: maxLines,
  textAlign: textAlign,
  textDirection: Directionality.of(context),
  textScaler: MediaQuery.textScalerOf(context),
)..layout(maxWidth: maxWidth);
