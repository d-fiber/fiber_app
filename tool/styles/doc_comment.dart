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

/// The doc comments the generator of the styles writes.
///
/// A doc opens with a summary, the doc of the description, then may go on with paragraphs written by hand: what
/// Fiber does on a system that lacks a rendering, an example. The generator owns the summary and keeps the rest, so
/// that a guide written in the code survives every run:
///
/// - a doc already written whose first paragraph says the summary, spaces and line breaks aside, stays as it is;
/// - a doc whose first paragraph says something else gets the summary in its place, wrapped at [pageWidth], and
///   keeps the paragraphs after it;
/// - a declaration without a doc gets the summary, then the paragraphs given for a new file.
library;

/// The width of a line of the code of fiber_app.
const int pageWidth = 120;

/// The doc of one declaration: its lines, without the `///` that opens each.
final class DocComment {
  /// The lines, an empty one between two paragraphs.
  final List<String> lines;

  /// A doc of [lines].
  const DocComment(this.lines);

  /// The doc of a declaration whose summary is [summary], read from the description.
  ///
  /// [written] is the doc the file holds, or null when the declaration is new; [indent] is the number of spaces
  /// before the `///` of each line, which sets where a new summary wraps; [rest] are the paragraphs a new
  /// declaration gets after its summary.
  ///
  /// ```dart
  /// DocComment.summarized(summary: 'The exact width.', written: null, indent: 2).lines; // ['The exact width.']
  /// ```
  factory DocComment.summarized({
    required String summary,
    required DocComment? written,
    required int indent,
    List<String> rest = const <String>[],
  }) {
    if (written != null) {
      final first = written.firstParagraph;
      if (_words(first.join(' ')) == _words(summary)) return written;
      return DocComment(<String>[...wrap(text: summary, indent: indent), ...written.lines.skip(first.length)]);
    }
    return DocComment(<String>[...wrap(text: summary, indent: indent), if (rest.isNotEmpty) '', ...rest]);
  }

  /// The doc [written] when the file holds one, else [lines]: the doc of a declaration the description says nothing
  /// about, such as a constructor.
  factory DocComment.kept({required DocComment? written, required List<String> lines}) => written ?? DocComment(lines);

  /// The lines of the first paragraph.
  List<String> get firstParagraph => lines.takeWhile((line) => line.isNotEmpty).toList();

  /// The doc as Dart source, one `///` line each, with a line break after the last.
  String get source => lines.map((line) => line.isEmpty ? '///\n' : '/// $line\n').join();

  /// [text] in lines that fit in [pageWidth] after [indent] spaces and the `/// ` before each, one paragraph after
  /// the other.
  static List<String> wrap({required String text, required int indent}) {
    final width = pageWidth - indent - 4;
    final lines = <String>[];
    final paragraphs = text.split('\n\n');
    for (var index = 0; index < paragraphs.length; index++) {
      if (index > 0) lines.add('');
      var line = '';
      for (final word in paragraphs[index].split(RegExp(r'\s+')).where((word) => word.isNotEmpty)) {
        if (line.isEmpty) {
          line = word;
        } else if (line.length + 1 + word.length <= width) {
          line = '$line $word';
        } else {
          lines.add(line);
          line = word;
        }
      }
      if (line.isNotEmpty) lines.add(line);
    }
    return lines;
  }

  static String _words(String text) => text.split(RegExp(r'\s+')).where((word) => word.isNotEmpty).join(' ');
}
