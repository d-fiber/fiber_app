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

import 'package:fiber_app/src/widgets/raw/pointer/click_cursor.dart';
import 'package:fiber_app/src/widgets/raw/text/closed_text.dart';
import 'package:fiber_app/src/widgets/raw/text/read_more.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

/// The text of a [ReadMore.inline]: cut at its lines with "… Read
/// more", whole with "Read less" once open.
@internal
final class InlineReadMoreText extends StatefulWidget {
  /// The whole text.
  final String text;

  /// How the text opens.
  final InlineReadMore readMore;

  /// The style of the text.
  final TextStyle style;

  /// The style of the words that open or close it.
  final TextStyle buttonStyle;

  /// The [text] that opens as [readMore] says.
  const InlineReadMoreText({
    required this.text,
    required this.readMore,
    required this.style,
    required this.buttonStyle,
    super.key,
  });

  @override
  State<InlineReadMoreText> createState() => _InlineReadMoreTextState();
}

final class _InlineReadMoreTextState extends State<InlineReadMoreText> {
  /// The space kept after the button on the last closed line, so that the
  /// cut text and the button fit on it.
  static const double _buttonMargin = 30;
  late final TapGestureRecognizer _buttonTap = TapGestureRecognizer()..onTap = _toggle;
  bool _isOpen = false;

  @override
  void dispose() {
    _buttonTap.dispose();
    super.dispose();
  }

  void _toggle() => setState(() => _isOpen = !_isOpen);

  /// The text cut to end on the last closed line with room for the button,
  /// or `null` when the whole text fits.
  String? _cutText(BoxConstraints constraints) {
    final text = layOutText(
      context: context,
      text: widget.text,
      style: widget.style,
      maxWidth: constraints.maxWidth,
      maxLines: widget.readMore.maxLines,
    );
    if (!text.didExceedMaxLines) {
      text.dispose();
      return null;
    }
    final button = layOutText(
      context: context,
      text: ' ${widget.readMore.more}',
      style: widget.buttonStyle,
      maxWidth: constraints.maxWidth,
    );
    final buttonWidth = button.width;
    button.dispose();
    final lastLine = text.height - text.preferredLineHeight / 2;
    final end = text.getPositionForOffset(Offset(constraints.maxWidth - buttonWidth - _buttonMargin, lastLine));
    text.dispose();
    return '${widget.text.substring(0, end.offset).trimRight()}…';
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cutText = _cutText(constraints);
        if (cutText == null) return Text(widget.text, style: widget.style);
        return withClickCursor(
          child: GestureDetector(
            onTap: _toggle,
            child: (MediaQuery.maybeDisableAnimationsOf(context) ?? false)
                ? _isOpen
                      ? _withButton(text: widget.text, button: widget.readMore.less)
                      : _withButton(text: cutText, button: widget.readMore.more)
                : AnimatedCrossFade(
                    firstChild: _withButton(text: cutText, button: widget.readMore.more),
                    secondChild: _withButton(text: widget.text, button: widget.readMore.less),
                    crossFadeState: _isOpen ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                    duration: widget.readMore.duration,
                    sizeCurve: Curves.ease,
                  ),
          ),
          isEnabled: true,
        );
      },
    );
  }

  /// [text] followed by the [button] that opens or closes it.
  Widget _withButton({required String text, required String button}) => Text.rich(
    TextSpan(
      text: text,
      style: widget.style,
      children: <InlineSpan>[
        TextSpan(
          text: ' $button',
          style: widget.buttonStyle,
          recognizer: _buttonTap,
          mouseCursor: spanClickCursor(true),
        ),
      ],
    ),
  );
}
