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

import 'package:flutter/widgets.dart';

/// Where the button of a [FiberReadMore.fade] sits under the text, at the
/// start or at the end of the line as the language reads.
enum FiberReadMoreAlignment {
  /// At the start of the line: on the left in English.
  start,

  /// In the middle of the line.
  center,

  /// At the end of the line: on the right in English.
  end,
}

/// The button a [FiberReadMore.fade] shows under the text instead of its
/// own: [isOpen] says whether the text is open, and [toggle] opens or
/// closes it.
///
/// ```dart
/// FiberReadMore.fade(
///   more: S.common.readMore,
///   button: ({required isOpen, required toggle}) => FilledButton(onPressed: toggle, child: label),
/// );
/// ```
typedef FiberReadMoreButton = Widget Function({required bool isOpen, required VoidCallback toggle});

/// How a long `FiberText` opens on a tap instead of being cut.
///
/// A text that fits in [maxLines] is shown as is, with no button. The lines
/// are counted at the text scale of the device, so a text that fits at the
/// normal size can still open when the user enlarges the text. The words
/// of the button come from the app, in its language, such as
/// `S.common.readMore`, and so does its color, given to the text:
///
/// ```dart
/// // The last lines fade out, with "Read more" under them.
/// Text.body1(description, readMore: FiberReadMore.fade(more: S.common.readMore));
///
/// // The last line ends with "… Read more", and "Read less" once open.
/// Text.body1(description, readMore: FiberReadMore.inline(more: S.common.readMore, less: S.common.readLess));
/// ```
sealed class FiberReadMore {
  /// The most lines shown while the text is closed.
  final int maxLines;

  /// The words of the button that opens the text, such as "Read more".
  final String more;

  /// The time the text takes to open or to close.
  final Duration duration;

  const FiberReadMore._({required this.maxLines, required this.more, required this.duration});

  /// The last line ends with [more], and the whole text with [less] once
  /// open. A tap anywhere on the text opens or closes it.
  ///
  /// [maxLines] defaults to 4, and [duration] to a quarter of a second.
  const factory FiberReadMore.inline({required String more, required String less, int maxLines, Duration duration}) =
      FiberInlineReadMore;

  /// The last lines fade out, with [more] under them. A tap on the text or
  /// on the button opens it, and a tap on the text closes it.
  ///
  /// The room of the button stays under the text once open, and under a
  /// text that fits, with no button shown in it: what follows sits at the
  /// same distance from the text whether it was cut or not. [button]
  /// replaces the words of [more] by a widget of the app.
  ///
  /// [maxLines] defaults to 4, [alignment] to the start of the line, and
  /// [duration] to a quarter of a second.
  const factory FiberReadMore.fade({
    required String more,
    int maxLines,
    FiberReadMoreAlignment alignment,
    Duration duration,
    FiberReadMoreButton? button,
  }) = FiberFadeReadMore;
}

/// A [FiberReadMore.inline]: the last closed line ends with [more], the
/// open text with [less].
final class FiberInlineReadMore extends FiberReadMore {
  /// The words that close the text once open, such as "Read less".
  final String less;

  /// A text cut at [maxLines] lines, which ends with [more] until a tap
  /// opens it.
  const FiberInlineReadMore({
    required super.more,
    required this.less,
    super.maxLines = 4,
    super.duration = const Duration(milliseconds: 250),
  }) : super._();
}

/// A [FiberReadMore.fade]: the last closed lines fade out above the button.
final class FiberFadeReadMore extends FiberReadMore {
  /// Where the button sits under the text.
  final FiberReadMoreAlignment alignment;

  /// The widget shown instead of the words of [more], `null` for the
  /// words.
  final FiberReadMoreButton? button;

  /// A text cut at [maxLines] lines that fade out, above the button that
  /// opens it.
  const FiberFadeReadMore({
    required super.more,
    super.maxLines = 4,
    this.alignment = FiberReadMoreAlignment.start,
    super.duration = const Duration(milliseconds: 250),
    this.button,
  }) : super._();
}
