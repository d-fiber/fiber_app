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

import 'package:fiber_app/src/tooling/shared/code/dart_source_formatter.dart';
import 'package:fiber_app/src/tooling/shared/code/generated_header.dart';
import 'package:fiber_app/src/tooling/widgets/model/theme_value.dart';
import 'package:fiber_app/src/tooling/widgets/model/widgets_file.dart';
import 'package:fiber_app/src/tooling/widgets/model/widgets_theme.dart';

/// The paths in `lib/gen/widgets/` of every file [writeWidgets] may write,
/// the barrel `widgets.g.dart` first: the outputs the builder declares.
///
/// They follow the tree of `fiber_app/lib/src/widgets/`, each named after
/// the widget it holds without the `fiber_` of the primitive it builds on.
const List<String> widgetsFilePaths = <String>[
  _barrelPath,
  _iconPath,
  _gapPath,
  _separatorPath,
  _linkTextPath,
  _richTextPath,
  _textPath,
];

const String _barrelPath = 'widgets.g.dart';
const String _iconPath = 'icon/icon.g.dart';
const String _gapPath = 'layout/gap.g.dart';
const String _separatorPath = 'layout/separator.g.dart';
const String _linkTextPath = 'text/link_text.g.dart';
const String _richTextPath = 'text/rich_text.g.dart';
const String _textPath = 'text/text.g.dart';

/// The files of `lib/gen/widgets/` for [theme], formatted, empty when the
/// theme has neither a style, a space nor an icon.
///
/// `icon/icon.g.dart` holds `Icon`, one constructor per icon of the
/// `FiberIcons` of the family of the app, and is written when the theme
/// imports the theme library of a family;
/// `text/text.g.dart`, `text/rich_text.g.dart` and `text/link_text.g.dart`
/// hold `Text`, `RichText` and `LinkText`, one constructor per style of
/// the fonts, and are written when the fonts have a style;
/// `layout/gap.g.dart` and `layout/separator.g.dart` hold `Gap` and
/// `Separator`, one constructor per space, and are written when the
/// spacing has a value. The barrel `widgets.g.dart` exports the files
/// written, so that a screen imports one line.
///
/// Each constructor is constant: it keeps the function that reads its
/// value, and the widget reads the theme as it builds, so that a change of
/// mode or of value shows at once. Each file declares its own functions,
/// private to it, so that the app sees no name but its widgets.
///
/// ```dart
/// writeWidgets(theme); // [WidgetsFile(path: 'widgets.g.dart', ...), WidgetsFile(path: 'layout/gap.g.dart', ...), ...]
/// ```
List<WidgetsFile> writeWidgets(WidgetsTheme theme) {
  final fonts = theme.fonts.isEmpty ? '' : _fontFunctions(theme);
  final spaces = theme.spaces.isEmpty ? '' : _spaceFunctions(theme);
  final iconsLibrary = theme.iconsLibrary;
  final widgets = <WidgetsFile>[
    if (iconsLibrary != null && theme.icons.isNotEmpty)
      _file(
        path: _iconPath,
        theme: theme,
        fiber: const <String>['FamilyIcon', 'FiberIcon', 'IconAnimation'],
        flutter: const <String>['BuildContext', 'Color', 'StatelessWidget', 'Widget'],
        family: iconsLibrary,
        body: _icon(theme),
      ),
    if (theme.spaces.isNotEmpty) ...<WidgetsFile>[
      _file(
        path: _gapPath,
        theme: theme,
        fiber: const <String>['FiberGap'],
        flutter: const <String>['Axis', 'BuildContext', 'StatelessWidget', 'Widget'],
        body: '${_gap(theme)}\n$spaces',
      ),
      _file(
        path: _separatorPath,
        theme: theme,
        fiber: const <String>['FiberSeparator'],
        flutter: const <String>['Axis', 'BuildContext', 'Color', 'StatelessWidget', 'Widget'],
        body: '${_separator(theme)}\n$spaces',
      ),
    ],
    if (theme.fonts.isNotEmpty) ...<WidgetsFile>[
      _file(
        path: _linkTextPath,
        theme: theme,
        fiber: const <String>['FiberLinkText'],
        flutter: const <String>[
          'BuildContext',
          'Color',
          'StatelessWidget',
          'TextAlign',
          'TextDecoration',
          'TextStyle',
          'VoidCallback',
          'Widget',
        ],
        body: '${_linkText(theme)}\n$fonts',
      ),
      _file(
        path: _richTextPath,
        theme: theme,
        fiber: const <String>['FiberRichText', 'FiberRichTextItem'],
        flutter: const <String>['BuildContext', 'Color', 'StatelessWidget', 'TextAlign', 'TextStyle', 'Widget'],
        body: '${_richText(theme)}\n$fonts',
      ),
      _file(
        path: _textPath,
        theme: theme,
        fiber: const <String>['FiberReadMore', 'FiberText'],
        flutter: const <String>[
          'BuildContext',
          'Color',
          'StatelessWidget',
          'TextAlign',
          'TextDecoration',
          'TextOverflow',
          'TextStyle',
          'Widget',
        ],
        body: '${_text(theme)}\n$fonts',
      ),
    ],
  ];
  if (widgets.isEmpty) return widgets;
  return <WidgetsFile>[_barrel(widgets), ...widgets];
}

/// The first lines of every file of `lib/gen/widgets/`.
const String _header =
    '$generatedCodeWarning\n'
    '// Generated by fiber_app from the theme of lib/src/common/theme/: run\n'
    '// dart run fiber_app:build again after a change.\n'
    '\n'
    '// ignore_for_file: type=lint\n';

/// The barrel that exports [widgets], in the order of their paths.
WidgetsFile _barrel(List<WidgetsFile> widgets) {
  final exports = [for (final widget in widgets) "export '${widget.path}';"];
  return WidgetsFile(path: _barrelPath, code: formatDartSource('$_header\n${exports.join('\n')}\n'));
}

/// The file at [path]: its imports of [fiber], [flutter], the `FiberIcons`
/// of [family] when given, and the theme, then [body].
WidgetsFile _file({
  required String path,
  required WidgetsTheme theme,
  required List<String> fiber,
  required List<String> flutter,
  required String body,
  Uri? family,
}) {
  final library = StringBuffer()
    ..writeln(_header)
    ..writeln("import 'package:fiber_app/fiber_app.dart' show ${fiber.join(', ')};");
  if (family != null) library.writeln("import '$family' show FiberIcons;");
  library
    ..writeln("import 'package:flutter/widgets.dart' show ${flutter.join(', ')};")
    ..writeln()
    ..writeln("import '${theme.library}' show ${theme.themeClass};")
    ..writeln()
    ..write(body);
  return WidgetsFile(path: path, code: formatDartSource(library.toString()));
}

/// The private functions that read each style of the fonts.
String _fontFunctions(WidgetsTheme theme) => [
  for (final font in theme.fonts)
    'TextStyle ${_functionOf(prefix: '_font', value: font)}() => ${theme.fontsCode}.${font.name};\n',
].join('\n');

/// The private functions that read each space of the spacing.
String _spaceFunctions(WidgetsTheme theme) => [
  for (final space in theme.spaces)
    'double ${_functionOf(prefix: '_space', value: space)}() => ${theme.spacingCode}.${space.name};\n',
].join('\n');

String _icon(WidgetsTheme theme) {
  final iconSize = theme.iconSize;
  final library = StringBuffer()
    ..writeln('/// An icon of the family of the app, one constructor for each, drawn with')
    ..writeln(
      iconSize == null
          ? '/// the glyph of the system it runs on, [defaultSize] logical pixels wide, in'
          : '/// the glyph of the system it runs on, `$iconSize` logical pixels wide, in',
    )
    ..writeln('/// `${theme.textColor}` unless [size] and [color] say otherwise:')
    ..writeln('///')
    ..writeln('/// ```dart')
    ..writeln('/// Icon.${theme.icons.first.name}(semanticLabel: S.home.add);')
    ..writeln('/// ```')
    ..writeln('///')
    ..writeln('/// Each glyph grows by a scale measured for it, so that every icon fills its')
    ..writeln('/// square alike whatever the font it comes from. The icons are those of')
    ..writeln('/// `FiberIcons`: an icon that a system of the family cannot draw is not')
    ..writeln('/// there.')
    ..writeln('///')
    ..writeln('/// With an [animation], the icon moves each time [animateOn] changes, a')
    ..writeln('/// value of the state of the view model, and never on its first build:')
    ..writeln('///')
    ..writeln('/// ```dart')
    ..writeln(
      '/// Icon.${theme.icons.first.name}(animation: IconAnimation.pop(duration: Theme.durations.normal), animateOn: count);',
    )
    ..writeln('/// ```')
    ..writeln('final class Icon extends StatelessWidget {');
  if (iconSize == null) {
    library
      ..writeln('  /// The size of an icon that gives none, the size Material and iOS draw')
      ..writeln('  /// their icons at.')
      ..writeln('  static const double defaultSize = 24;')
      ..writeln();
  }
  library
    ..writeln('  final FamilyIcon _icon;')
    ..writeln()
    ..writeln(
      iconSize == null
          ? '  /// The side of the square of the icon, in logical pixels.'
          : '  /// The side of the square of the icon, in logical pixels, `$iconSize`,',
    );
  if (iconSize != null) {
    library.writeln('  /// the size the system the app runs on draws its icons at, when null.');
  }
  library
    ..writeln('  final double${iconSize == null ? '' : '?'} size;')
    ..writeln()
    ..writeln('  /// The color of the icon, `${theme.textColor}` when null.')
    ..writeln('  final Color? color;')
    ..writeln()
    ..writeln('  /// What a screen reader says of the icon; nothing when null, for an')
    ..writeln('  /// icon beside a text that says it already.')
    ..writeln('  final String? semanticLabel;')
    ..writeln()
    ..writeln('  /// Whether the glyph grows by its measured scale; when false, it is drawn')
    ..writeln('  /// as its font draws it.')
    ..writeln('  final bool isScaleUsed;')
    ..writeln()
    ..writeln('  /// How the icon moves when [animateOn] changes; it stays still when null.')
    ..writeln('  final IconAnimation? animation;')
    ..writeln()
    ..writeln('  /// The value that plays [animation] each time it changes, such as')
    ..writeln('  /// `isLiked` or a count.')
    ..writeln('  final Object? animateOn;');
  for (final icon in theme.icons) {
    library
      ..writeln()
      ..write(_docs(value: icon, last: 'The icon `FiberIcons.${icon.name}`.'))
      ..writeln('  const Icon.${icon.name}({')
      ..writeln('    super.key,')
      ..writeln(iconSize == null ? '    this.size = defaultSize,' : '    this.size,')
      ..writeln('    this.color,')
      ..writeln('    this.semanticLabel,')
      ..writeln('    this.isScaleUsed = true,')
      ..writeln('    this.animation,')
      ..writeln('    this.animateOn,')
      ..writeln('  }) : _icon = FiberIcons.${icon.name};');
  }
  library
    ..writeln()
    ..writeln('  @override')
    ..writeln('  Widget build(BuildContext context) => FiberIcon(')
    ..writeln('    _icon,')
    ..writeln(iconSize == null ? '    size: size,' : '    size: size ?? $iconSize,')
    ..writeln('    color: color ?? ${theme.textColor},')
    ..writeln('    semanticLabel: semanticLabel,')
    ..writeln('    isScaleUsed: isScaleUsed,')
    ..writeln('    animation: animation,')
    ..writeln('    animateOn: animateOn,')
    ..writeln('  );')
    ..writeln('}');
  return library.toString();
}

String _text(WidgetsTheme theme) {
  final library = StringBuffer()
    ..writeln('/// A text in a style of `${theme.fontsCode}`, one constructor for each, in')
    ..writeln('/// `${theme.textColor}` unless [color] says otherwise:')
    ..writeln('///')
    ..writeln('/// ```dart')
    ..writeln('/// Text.${theme.fonts.first.name}(S.home.title, maxLines: 1, overflow: TextOverflow.ellipsis);')
    ..writeln('/// ```')
    ..writeln('///')
    ..writeln('/// A style added to the fonts of the theme gets its constructor at the next')
    ..writeln('/// build, and a style removed loses it.')
    ..writeln('final class Text extends StatelessWidget {')
    ..writeln('  /// The text to show.')
    ..writeln('  final String data;')
    ..writeln()
    ..writeln('  final TextStyle Function() _style;')
    ..writeln()
    ..writeln('  /// The color of the text, `${theme.textColor}` when null.')
    ..writeln('  final Color? color;')
    ..writeln()
    ..writeln('  /// How the lines align, the start of the line when null.')
    ..writeln('  final TextAlign? textAlign;')
    ..writeln()
    ..writeln('  /// How a text too long for its lines ends.')
    ..writeln('  final TextOverflow? overflow;')
    ..writeln()
    ..writeln('  /// The most lines the text takes, no limit when null.')
    ..writeln('  final int? maxLines;')
    ..writeln()
    ..writeln('  /// A line drawn with the text, such as an underline.')
    ..writeln('  final TextDecoration? decoration;')
    ..writeln()
    ..writeln('  /// The most characters shown, no limit when null.')
    ..writeln('  final int? maxLength;')
    ..writeln()
    ..writeln('  /// How a long text opens on a tap, instead of being cut.')
    ..writeln('  final FiberReadMore? readMore;')
    ..writeln()
    ..writeln('  /// The color of the button of [readMore], `${theme.linkColor}` when null.')
    ..writeln('  final Color? readMoreColor;');
  for (final font in theme.fonts) {
    library
      ..writeln()
      ..write(_docs(value: font, last: 'A text in `${theme.fontsCode}.${font.name}`.'))
      ..writeln('  const Text.${font.name}(')
      ..writeln('    this.data, {')
      ..writeln('    super.key,')
      ..writeln('    this.color,')
      ..writeln('    this.textAlign,')
      ..writeln('    this.overflow,')
      ..writeln('    this.maxLines,')
      ..writeln('    this.decoration,')
      ..writeln('    this.maxLength,')
      ..writeln('    this.readMore,')
      ..writeln('    this.readMoreColor,')
      ..writeln('  }) : _style = ${_functionOf(prefix: '_font', value: font)};');
  }
  library
    ..writeln()
    ..writeln('  @override')
    ..writeln('  Widget build(BuildContext context) => FiberText(')
    ..writeln('    data,')
    ..writeln('    style: _style(),')
    ..writeln('    color: color ?? ${theme.textColor},')
    ..writeln('    textAlign: textAlign,')
    ..writeln('    overflow: overflow,')
    ..writeln('    maxLines: maxLines,')
    ..writeln('    decoration: decoration,')
    ..writeln('    maxLength: maxLength,')
    ..writeln('    readMore: readMore,')
    ..writeln('    readMoreColor: readMoreColor ?? ${theme.linkColor},')
    ..writeln('  );')
    ..writeln('}')
    ..writeln();
  return library.toString();
}

String _richText(WidgetsTheme theme) {
  final strong = theme.fonts.where((font) => font.name.endsWith('Strong')).toList();
  final other = strong.isEmpty ? theme.fonts.last : strong.first;
  final library = StringBuffer()
    ..writeln('/// A line of text made of [items], each with its own style, color, icon or')
    ..writeln('/// action, in a style of `${theme.fontsCode}`, one constructor for each. A piece')
    ..writeln('/// is in `${theme.textColor}`, and a piece with an action in')
    ..writeln('/// `${theme.linkColor}`, unless [color], [linkColor] or the piece says')
    ..writeln('/// otherwise; a piece takes another style of the fonts with its `style`:')
    ..writeln('///')
    ..writeln('/// ```dart')
    ..writeln('/// RichText.${theme.fonts.first.name}(')
    ..writeln('///   items: [')
    ..writeln('///     FiberRichTextItem(S.signUp.accept),')
    ..writeln('///     FiberRichTextItem(S.signUp.terms, style: ${theme.fontsCode}.${other.name}, onTap: openTerms),')
    ..writeln('///   ],')
    ..writeln('/// );')
    ..writeln('/// ```')
    ..writeln('///')
    ..writeln('/// A style added to the fonts of the theme gets its constructor at the next')
    ..writeln('/// build, and a style removed loses it.')
    ..writeln('final class RichText extends StatelessWidget {')
    ..writeln('  /// The pieces of the line, in order; two are joined by a space.')
    ..writeln('  final List<FiberRichTextItem> items;')
    ..writeln()
    ..writeln('  final TextStyle Function() _style;')
    ..writeln()
    ..writeln('  /// The color of a piece with no action, `${theme.textColor}` when null.')
    ..writeln('  final Color? color;')
    ..writeln()
    ..writeln('  /// The color of a piece with an action, `${theme.linkColor}` when null.')
    ..writeln('  final Color? linkColor;')
    ..writeln()
    ..writeln('  /// How the lines align, the start of the line when null.')
    ..writeln('  final TextAlign? textAlign;')
    ..writeln()
    ..writeln('  /// The space between the icon of a piece and its text.')
    ..writeln('  final double iconSpacing;');
  for (final font in theme.fonts) {
    library
      ..writeln()
      ..write(_docs(value: font, last: 'A line in `${theme.fontsCode}.${font.name}`.'))
      ..writeln('  const RichText.${font.name}({')
      ..writeln('    required this.items,')
      ..writeln('    super.key,')
      ..writeln('    this.color,')
      ..writeln('    this.linkColor,')
      ..writeln('    this.textAlign,')
      ..writeln('    this.iconSpacing = 12,')
      ..writeln('  }) : _style = ${_functionOf(prefix: '_font', value: font)};');
  }
  library
    ..writeln()
    ..writeln('  @override')
    ..writeln('  Widget build(BuildContext context) => FiberRichText(')
    ..writeln('    items: items,')
    ..writeln('    style: _style(),')
    ..writeln('    color: color ?? ${theme.textColor},')
    ..writeln('    linkColor: linkColor ?? ${theme.linkColor},')
    ..writeln('    textAlign: textAlign,')
    ..writeln('    iconSpacing: iconSpacing,')
    ..writeln('  );')
    ..writeln('}')
    ..writeln();
  return library.toString();
}

String _linkText(WidgetsTheme theme) {
  final library = StringBuffer()
    ..writeln('/// A text that runs [onTap] on a tap, in a style of `${theme.fontsCode}`, one')
    ..writeln('/// constructor for each, in `${theme.linkColor}` unless [color] says otherwise:')
    ..writeln('///')
    ..writeln('/// ```dart')
    ..writeln(
      '/// LinkText.${theme.fonts.first.name}(S.login.forgotPassword, onTap: () => context.navigator.forgotPassword());',
    )
    ..writeln('/// ```')
    ..writeln('///')
    ..writeln('/// A style added to the fonts of the theme gets its constructor at the next')
    ..writeln('/// build, and a style removed loses it.')
    ..writeln('final class LinkText extends StatelessWidget {')
    ..writeln('  /// The text of the link.')
    ..writeln('  final String data;')
    ..writeln()
    ..writeln('  final TextStyle Function() _style;')
    ..writeln()
    ..writeln('  /// Called on a tap.')
    ..writeln('  final VoidCallback onTap;')
    ..writeln()
    ..writeln('  /// The color of the link, `${theme.linkColor}` when null.')
    ..writeln('  final Color? color;')
    ..writeln()
    ..writeln('  /// Whether a tap runs [onTap]; a disabled link is drawn at half opacity.')
    ..writeln('  final bool isEnabled;')
    ..writeln()
    ..writeln('  /// How the lines align, the start of the line when null.')
    ..writeln('  final TextAlign? textAlign;')
    ..writeln()
    ..writeln('  /// A line drawn with the text, such as an underline.')
    ..writeln('  final TextDecoration? decoration;')
    ..writeln()
    ..writeln('  /// Whether a tap makes the device vibrate briefly.')
    ..writeln('  final bool isHapticFeedbackOn;');
  for (final font in theme.fonts) {
    library
      ..writeln()
      ..write(_docs(value: font, last: 'A link in `${theme.fontsCode}.${font.name}`.'))
      ..writeln('  const LinkText.${font.name}(')
      ..writeln('    this.data, {')
      ..writeln('    required this.onTap,')
      ..writeln('    super.key,')
      ..writeln('    this.color,')
      ..writeln('    this.isEnabled = true,')
      ..writeln('    this.textAlign,')
      ..writeln('    this.decoration,')
      ..writeln('    this.isHapticFeedbackOn = true,')
      ..writeln('  }) : _style = ${_functionOf(prefix: '_font', value: font)};');
  }
  library
    ..writeln()
    ..writeln('  @override')
    ..writeln('  Widget build(BuildContext context) => FiberLinkText(')
    ..writeln('    data,')
    ..writeln('    style: _style(),')
    ..writeln('    onTap: onTap,')
    ..writeln('    color: color ?? ${theme.linkColor},')
    ..writeln('    isEnabled: isEnabled,')
    ..writeln('    textAlign: textAlign,')
    ..writeln('    decoration: decoration,')
    ..writeln('    isHapticFeedbackOn: isHapticFeedbackOn,')
    ..writeln('  );')
    ..writeln('}')
    ..writeln();
  return library.toString();
}

String _gap(WidgetsTheme theme) {
  final example = theme.spaces.first.name;
  final library = StringBuffer()
    ..writeln('/// An empty space of `${theme.spacingCode}`, one constructor per space, down')
    ..writeln('/// a column, or along a row with [axis] set to [Axis.horizontal]:')
    ..writeln('///')
    ..writeln('/// ```dart')
    ..writeln('/// Column(children: [title, const Gap.$example(), subtitle]);')
    ..writeln('/// ```')
    ..writeln('///')
    ..writeln('/// A space added to the spacing of the theme gets its constructor at the')
    ..writeln('/// next build, and a space removed loses it.')
    ..writeln('final class Gap extends StatelessWidget {')
    ..writeln('  final double Function() _extent;')
    ..writeln()
    ..writeln('  /// The direction the space runs along: down a column by default.')
    ..writeln('  final Axis axis;');
  for (final space in theme.spaces) {
    library
      ..writeln()
      ..write(_docs(value: space, last: 'A space of `${theme.spacingCode}.${space.name}`.'))
      ..writeln(
        '  const Gap.${space.name}({super.key, this.axis = Axis.vertical}) '
        ': _extent = ${_functionOf(prefix: '_space', value: space)};',
      );
  }
  library
    ..writeln()
    ..writeln('  @override')
    ..writeln('  Widget build(BuildContext context) => FiberGap(_extent(), axis: axis);')
    ..writeln('}')
    ..writeln();
  return library.toString();
}

String _separator(WidgetsTheme theme) {
  final example = theme.spaces.first.name;
  final color = theme.separatorColor;
  final thickness = theme.separatorThickness;
  final colorDoc = color == null ? 'The color of the line.' : 'The color of the line, `$color` when null.';
  final library = StringBuffer()
    ..writeln('/// A thin line with a space of `${theme.spacingCode}` on each side, one')
    ..writeln('/// constructor per space, to split a column into parts, or a row with')
    ..writeln('/// [axis] set to [Axis.horizontal]:')
    ..writeln('///')
    ..writeln('/// ```dart')
    ..writeln(
      '/// Column(children: [identityFields, ${color == null ? '' : 'const '}Separator.$example(${color == null ? 'color: lineColor' : ''}), passwordFields]);',
    )
    ..writeln('/// ```')
    ..writeln('///')
    ..writeln('/// A space added to the spacing of the theme gets its constructor at the')
    ..writeln('/// next build, and a space removed loses it.')
    ..writeln('final class Separator extends StatelessWidget {')
    ..writeln('  final double Function() _space;')
    ..writeln()
    ..writeln('  /// $colorDoc')
    ..writeln('  final Color${color == null ? '' : '?'} color;')
    ..writeln()
    ..writeln(
      thickness == null
          ? '  /// The thickness of the line, in logical pixels.'
          : '  /// The thickness of the line, in logical pixels, `$thickness` when null.',
    )
    ..writeln('  final double${thickness == null ? '' : '?'} thickness;')
    ..writeln()
    ..writeln('  /// The space left empty before the start of the line.')
    ..writeln('  final double indent;')
    ..writeln()
    ..writeln('  /// The space left empty after the end of the line.')
    ..writeln('  final double endIndent;')
    ..writeln()
    ..writeln('  /// The direction of the list the line splits: down a column by default.')
    ..writeln('  final Axis axis;');
  for (final space in theme.spaces) {
    library
      ..writeln()
      ..write(_docs(value: space, last: 'A line with `${theme.spacingCode}.${space.name}` on each side.'))
      ..writeln('  const Separator.${space.name}({')
      ..writeln('    super.key,')
      ..writeln('    ${color == null ? 'required ' : ''}this.color,')
      ..writeln(thickness == null ? '    this.thickness = 1,' : '    this.thickness,')
      ..writeln('    this.indent = 0,')
      ..writeln('    this.endIndent = 0,')
      ..writeln('    this.axis = Axis.vertical,')
      ..writeln('  }) : _space = ${_functionOf(prefix: '_space', value: space)};');
  }
  library
    ..writeln()
    ..writeln('  @override')
    ..writeln('  Widget build(BuildContext context) => FiberSeparator(')
    ..writeln('    color: ${color == null ? 'color' : 'color ?? $color'},')
    ..writeln(thickness == null ? '    thickness: thickness,' : '    thickness: thickness ?? $thickness,')
    ..writeln('    space: _space(),')
    ..writeln('    indent: indent,')
    ..writeln('    endIndent: endIndent,')
    ..writeln('    axis: axis,')
    ..writeln('  );')
    ..writeln('}');
  return library.toString();
}

/// The doc comment of the constructor of [value]: its own documentation,
/// then [last].
String _docs({required ThemeValue value, required String last}) {
  final lines = <String>[...value.docs, if (value.docs.isNotEmpty) '', last];
  return lines.map((line) => line.isEmpty ? '  ///\n' : '  /// $line\n').join();
}

/// The name of the private function that reads [value], such as
/// `_fontTitle1`.
String _functionOf({required String prefix, required ThemeValue value}) =>
    '$prefix${value.name.substring(0, 1).toUpperCase()}${value.name.substring(1)}';
