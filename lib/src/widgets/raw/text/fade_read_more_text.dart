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

import 'package:fiber_app/src/widgets/raw/icon/raw_icon.dart';
import 'package:fiber_app/src/widgets/raw/pointer/click_cursor.dart';
import 'package:fiber_app/src/widgets/raw/text/closed_text.dart';
import 'package:fiber_app/src/widgets/raw/text/read_more.dart';
import 'package:fiber_app/src/widgets/raw/text/read_more_alignment.dart';
import 'package:fiber_app/src/widgets/raw/text/read_more_trigger.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The text of a [ReadMore.fade]: its closed lines fading out above
/// a button, and the whole text once open, always above the room of the
/// button.
@internal
final class FadeReadMoreText extends StatefulWidget {
  /// The whole text.
  final String text;

  /// How the text opens.
  final FadeReadMore readMore;

  /// The style of the text.
  final TextStyle style;

  /// The style of the words of the button.
  final TextStyle buttonStyle;

  /// How the lines of the text align.
  final TextAlign textAlign;

  /// The [text] that opens as [readMore] says.
  const FadeReadMoreText({
    required this.text,
    required this.readMore,
    required this.style,
    required this.buttonStyle,
    required this.textAlign,
    super.key,
  });

  @override
  State<FadeReadMoreText> createState() => _FadeReadMoreTextState();
}

final class _FadeReadMoreTextState extends State<FadeReadMoreText> with SingleTickerProviderStateMixin {
  /// How far the button rises into the faded lines.
  static const Offset _buttonRise = Offset(0, -20);

  /// The color of an icon trigger when neither its style nor the text
  /// around gives one.
  static const Color _iconColor = Color(0xFF000000);
  late final AnimationController _controller = AnimationController(vsync: this, duration: widget.readMore.duration);
  late final Animation<double> _opening = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  bool _isOpen = false;

  /// The time the text takes to open or close: none when the system asks for less motion.
  Duration get _duration =>
      (MediaQuery.maybeDisableAnimationsOf(context) ?? false) ? Duration.zero : widget.readMore.duration;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller.duration = _duration;
  }

  @override
  void didUpdateWidget(FadeReadMoreText oldWidget) {
    super.didUpdateWidget(oldWidget);
    _controller.duration = _duration;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _isOpen = !_isOpen);
    if (_isOpen) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final closed = ClosedText.measure(
          context: context,
          text: widget.text,
          style: widget.style,
          maxWidth: constraints.maxWidth,
          maxLines: widget.readMore.maxLines,
          textAlign: widget.textAlign,
        );
        final text = Text(widget.text, softWrap: true, textAlign: widget.textAlign, style: widget.style);
        if (!closed.isCut) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: _crossAxisAlignment,
            children: <Widget>[
              text,
              Visibility.maintain(visible: false, child: _button()),
            ],
          );
        }
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            withClickCursor(
              child: GestureDetector(
                onTap: _toggle,
                child: _sized(
                  ConstrainedBox(
                    constraints: _isOpen ? const BoxConstraints() : BoxConstraints(maxHeight: closed.height),
                    child: _fading(text),
                  ),
                ),
              ),
              isEnabled: true,
            ),
            _button(),
          ],
        );
      },
    );
  }

  /// [child], which grows and shrinks over [_duration], or at once when the system asks for less motion.
  Widget _sized(Widget child) => _duration == Duration.zero
      ? child
      : AnimatedSize(alignment: Alignment.topCenter, duration: _duration, curve: Curves.easeInOut, child: child);

  /// Where a text that fits sits above the room of its button, after its
  /// [TextAlign].
  CrossAxisAlignment get _crossAxisAlignment => switch (widget.textAlign) {
    TextAlign.center => CrossAxisAlignment.center,
    TextAlign.right || TextAlign.end => CrossAxisAlignment.end,
    _ => CrossAxisAlignment.start,
  };

  /// [text], whose last lines fade out while it is closed.
  ///
  /// The mask only lowers the opacity of what [text] draws, so that the
  /// text keeps its colors as it fades.
  Widget _fading(Widget text) {
    const opaque = Color(0xFFFFFFFF);
    return AnimatedBuilder(
      animation: _opening,
      builder: (_, child) => ShaderMask(
        shaderCallback: (bounds) => LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[opaque, opaque.withAlpha((255 * _opening.value).round())],
          stops: const <double>[0.3, 1],
        ).createShader(bounds),
        blendMode: BlendMode.dstIn,
        child: child,
      ),
      child: text,
    );
  }

  /// The button, which fades out as the text opens and no longer takes
  /// taps once it is open.
  Widget _button() {
    final readMore = widget.readMore;
    return IgnorePointer(
      ignoring: _isOpen,
      child: FadeTransition(
        opacity: ReverseAnimation(_opening),
        child: Transform.translate(
          offset: _buttonRise,
          child: Align(
            alignment: switch (readMore.alignment) {
              ReadMoreAlignment.start => AlignmentDirectional.centerStart,
              ReadMoreAlignment.center => AlignmentDirectional.center,
              ReadMoreAlignment.end => AlignmentDirectional.centerEnd,
            },
            child: switch (readMore.trigger) {
              TextReadMoreTrigger() => _tappable(Text(readMore.more, style: widget.buttonStyle)),
              IconReadMoreTrigger(:final glyph) => _tappable(
                RawIcon(
                  icon: glyph,
                  color: widget.buttonStyle.color ?? DefaultTextStyle.of(context).style.color ?? _iconColor,
                  size: widget.buttonStyle.fontSize,
                  semanticLabel: readMore.more,
                ),
              ),
              CustomReadMoreTrigger(:final builder) => builder(_isOpen, _toggle),
            },
          ),
        ),
      ),
    );
  }

  /// [child], which opens or closes the text on a tap.
  Widget _tappable(Widget child) => withClickCursor(
    child: GestureDetector(onTap: _toggle, child: child),
    isEnabled: true,
  );
}
