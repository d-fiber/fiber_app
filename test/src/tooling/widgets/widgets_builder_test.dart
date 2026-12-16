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

// The first test builds the analysis context of the Flutter SDK, which takes
// more than the default 30 seconds on a busy CI runner.
@Timeout(Duration(minutes: 2))
library;

import 'package:fiber_app/src/app/theme/desktop/fiber_icons.g.dart' as desktop;
import 'package:fiber_app/src/app/theme/mobile/fiber_icons.g.dart' as mobile;
import 'package:fiber_app/src/app/theme/web/fiber_icons.g.dart' as web;
import 'package:fiber_app/src/tooling/widgets/writing/widgets_library_writer.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/widgets_fixture.dart';

const String _fonts = '''
  @override
  TextStyle get body1 => const ThemeFont.all(Font(size: 18, weight: FontWeight.w400, height: null, letterSpacing: 0)).style;

  /// The title of a part of a screen.
  TextStyle get title1 => const ThemeFont.all(Font(size: 28, weight: FontWeight.w700, height: null, letterSpacing: 0)).style;
''';

const String _spacing = '''
  double get small => 12;

  double get large => 24;
''';

void main() {
  late WidgetsFixture fixture;

  setUpAll(() async => fixture = await WidgetsFixture.create());
  tearDownAll(() => fixture.dispose());

  test('writes one Text constructor per style of the fonts, those Fiber asks for included', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'text',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing),
      usage: "const Text.title1('Tasks', maxLines: 1), const Text.body1('Body', color: Color(0xFF000000)),",
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect([for (final font in outcome.theme!.fonts) font.name], <String>['body1', 'title1']);
    final text = outcome.code('text/text.g.dart');
    expect(text, contains('const Text.title1('));
    expect(text, contains('/// The title of a part of a screen.'));
    expect(text, contains('TextStyle _fontTitle1() => Theme.fonts.title1;'));
    expect(text, contains('color: color ?? Theme.colors.text.primary,'));
    expect(text, contains('readMoreColor: readMoreColor ?? Theme.colors.action.link,'));
    expect(text, isNot(contains('class RichText')));
  });

  test('writes one RichText and one LinkText constructor per style, links in the link color', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'rich_and_link',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing),
      usage: '''
const RichText.body1(
  items: [FiberRichTextItem('By signing up you accept the'), FiberRichTextItem('terms', style: TextStyle())],
),
RichText.title1(items: [FiberRichTextItem('Next', icon: FiberIcons.checkmark, onTap: () {})], linkColor: Color(0xFF000000)),
LinkText.body1('Forgot password?', onTap: () {}),
LinkText.title1('Help', onTap: () {}, isEnabled: false, color: Color(0xFF000000)),
''',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    final richText = outcome.code('text/rich_text.g.dart');
    final linkText = outcome.code('text/link_text.g.dart');
    expect(richText, contains('const RichText.title1({'));
    expect(linkText, contains('const LinkText.body1('));
    expect(richText, contains('color: color ?? Theme.colors.text.primary,'));
    expect(richText, contains('linkColor: linkColor ?? Theme.colors.action.link,'));
    expect(linkText, contains('color: color ?? Theme.colors.action.link,'));
    expect('TextStyle _fontTitle1()'.allMatches(richText!), hasLength(1));
    expect('TextStyle _fontTitle1()'.allMatches(linkText!), hasLength(1));
  });

  test('writes one file per widget in the tree of the Fiber widgets, and a barrel that exports them', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'tree',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing),
      usage: "const Text.body1('Body'), const Gap.small(), const Separator.large(),",
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.paths, <String>[
      'widgets.g.dart',
      'icon/icon.g.dart',
      'interaction/bounceable.g.dart',
      'interaction/pressable.g.dart',
      'layout/gap.g.dart',
      'layout/separator.g.dart',
      'text/link_text.g.dart',
      'text/rich_text.g.dart',
      'text/text.g.dart',
    ]);
    expect(outcome.paths, unorderedEquals(widgetsFilePaths));
    expect(
      outcome.code('widgets.g.dart'),
      contains(
        "export 'icon/icon.g.dart';\n"
        "export 'interaction/bounceable.g.dart';\n"
        "export 'interaction/pressable.g.dart';\n"
        "export 'layout/gap.g.dart';\n"
        "export 'layout/separator.g.dart';\n"
        "export 'text/link_text.g.dart';\n"
        "export 'text/rich_text.g.dart';\n"
        "export 'text/text.g.dart';\n",
      ),
    );
    for (final file in outcome.files) {
      expect(file.code, startsWith('// GENERATED CODE - DO NOT MODIFY BY HAND\n'));
      expect(RegExp('^final class ', multiLine: true).allMatches(file.code).length, lessThan(2), reason: file.path);
      expect(file.code, isNot(matches(RegExp('^(?:TextStyle|double) [^_]', multiLine: true))), reason: file.path);
    }
  });

  test('a space added to the spacing gets its Gap and its Separator, and leaves the texts as they were', () async {
    // Arrange
    final before = await fixture.build(
      scenario: 'before_space',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing),
    );

    // Act
    final outcome = await fixture.build(
      scenario: 'added_space',
      theme: mobileTheme(fonts: _fonts, spacing: '$_spacing\n  double get card => 20;'),
      usage: 'const Gap.card(), const Gap.small(axis: Axis.horizontal), const Separator.card(),',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.code('layout/gap.g.dart'), contains('const Gap.card('));
    expect(outcome.code('layout/gap.g.dart'), contains('double _spaceCard() => Theme.spacing.card;'));
    expect(outcome.code('layout/separator.g.dart'), contains('double _spaceCard() => Theme.spacing.card;'));
    expect(outcome.code('layout/separator.g.dart'), contains('color ?? Theme.colors.outline.separator'));
    expect(outcome.code('layout/gap.g.dart'), isNot(before.code('layout/gap.g.dart')));
    expect(outcome.code('layout/separator.g.dart'), isNot(before.code('layout/separator.g.dart')));
    for (final path in <String>[
      'widgets.g.dart',
      'icon/icon.g.dart',
      'interaction/bounceable.g.dart',
      'interaction/pressable.g.dart',
      'text/text.g.dart',
      'text/rich_text.g.dart',
      'text/link_text.g.dart',
    ]) {
      expect(outcome.code(path)!.replaceAll('added_space', 'before_space'), before.code(path), reason: path);
    }
  });

  test('the paddings of the layout give no Gap and no Separator', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'layout',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing),
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.theme?.spaces.map((space) => space.name), isNot(contains('page')));
    for (final path in <String>['layout/gap.g.dart', 'layout/separator.g.dart']) {
      expect(outcome.code(path), isNot(contains('Theme.layout')), reason: path);
      expect(outcome.code(path), isNot(contains('.page(')), reason: path);
      expect(outcome.code(path), isNot(contains('.content(')), reason: path);
    }
  });

  test('a style removed from the fonts loses its constructor', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'removed_font',
      theme: mobileTheme(
        fonts: '  @override\n  TextStyle get body1 => const ThemeFont.all(Font(size: 18, weight: FontWeight.w400, height: null, letterSpacing: 0)).style;',
        spacing: _spacing,
      ),
      usage: "const Text.title1('Tasks'),",
    );

    // Assert
    for (final path in <String>['text/text.g.dart', 'text/rich_text.g.dart', 'text/link_text.g.dart']) {
      expect(outcome.code(path), isNot(contains('.title1')), reason: path);
    }
    expect(outcome.compileErrors, isNotEmpty);
  });

  test('a theme without link nor separator falls back on the brand and asks each separator for its color', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'no_link',
      theme: mobileTheme(
        fonts: _fonts,
        spacing: _spacing,
        colors: '''
  @override
  BrandColors get action => const BrandColors();

  @override
  BackgroundColors get background => const BackgroundColors();

  @override
  TextColors get text => const TextColors();
}

final class BrandColors extends FiberActionColors {
  const BrandColors();

  @override
  Color get primary => const Color(0xFFFA062B);
''',
      ),
      usage: "const Separator.small(color: Color(0xFF000000)), LinkText.body1('Help', onTap: () {}),",
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.theme!.linkColor, 'Theme.colors.action.primary');
    expect(outcome.code('text/link_text.g.dart'), contains('color: color ?? Theme.colors.action.primary,'));
    expect(outcome.theme!.separatorColor, isNull);
    expect(outcome.code('layout/separator.g.dart'), contains('required this.color,'));
  });

  test('a spacing without values writes the texts alone', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'no_space',
      theme: mobileTheme(fonts: _fonts, spacing: ''),
      usage: "const Text.body1('Body'),",
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.paths, <String>[
      'widgets.g.dart',
      'icon/icon.g.dart',
      'interaction/bounceable.g.dart',
      'interaction/pressable.g.dart',
      'text/link_text.g.dart',
      'text/rich_text.g.dart',
      'text/text.g.dart',
    ]);
    expect(outcome.code('widgets.g.dart'), isNot(contains('layout/')));
  });

  test('writes one Icon constructor per icon of the family of the theme, in the text color', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'icon_mobile',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing),
      usage: "const Icon.add(), const Icon.heartFill(size: 32, color: Color(0xFF000000), semanticLabel: 'Like'),",
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect([for (final icon in outcome.theme!.icons) icon.name], hasLength(mobile.FiberIcons.values.length));
    final icon = outcome.code('icon/icon.g.dart');
    expect(icon, contains("import 'package:fiber_app/theme/mobile.dart' show FiberIcons;"));
    expect(icon, contains('size: size ?? Theme.sizes.icon.standard,'));
    expect(outcome.theme!.iconSize, 'Theme.sizes.icon.standard');
    expect(icon, contains(': _icon = FiberIcons.heartFill;'));
    expect(icon, contains('/// android `favorite`, ios `heart_fill`.'));
    expect(icon, contains('color: color ?? Theme.colors.text.primary,'));
  });

  test('gives every Icon constructor an animation and the value that plays it', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'icon_animation',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing),
      usage:
          'Icon.heartFill(animation: IconAnimation.particles(duration: Duration(milliseconds: 500)), '
          'animateOn: true), '
          'Icon.add(animation: IconAnimation.pulse(duration: Duration(seconds: 1), isRepeating: true)),',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    final icon = outcome.code('icon/icon.g.dart');
    expect(icon, contains("import 'package:fiber_app/fiber_app.dart' show FamilyIcon, FiberIcon, IconAnimation;"));
    expect(icon, contains('final IconAnimation? animation;'));
    expect(icon, contains('final Object? animateOn;'));
    expect(icon, contains('    this.animation,\n    this.animateOn,\n  }) : _icon = FiberIcons.heartFill;'));
    expect(icon, contains('    animation: animation,\n    animateOn: animateOn,\n  );'));
  });

  test('a desktop theme gets the icons every computer draws', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'icon_desktop',
      theme: familyTheme(family: 'desktop', fonts: _fonts, spacing: _spacing),
      usage: 'const Icon.add(), const Icon.heartFill(isScaleUsed: false),',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.theme!.icons, hasLength(desktop.FiberIcons.values.length));
    expect(
      outcome.code('icon/icon.g.dart'),
      contains("import 'package:fiber_app/theme/desktop.dart' show FiberIcons;"),
    );
  });

  test('a web theme gets the icons of Lucide, and no filled icon', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'icon_web',
      theme: familyTheme(family: 'web', fonts: _fonts, spacing: _spacing),
      usage: 'const Icon.heart(),',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.theme!.icons, hasLength(web.FiberIcons.values.length));
    expect(outcome.code('icon/icon.g.dart'), isNot(contains('Icon.heartFill(')));
  });

  test('a separator draws its line in the thinnest width of the borders unless given', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'separator_borders',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing),
      usage: 'const Separator.small(), const Separator.large(thickness: 2),',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.theme!.separatorThickness, 'Theme.borders.thin');
    expect(outcome.code('layout/separator.g.dart'), contains('thickness: thickness ?? Theme.borders.thin,'));
  });

  test('a theme without borders nor icon sizes keeps a line of 1 and icons of 24', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'no_borders',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing, borders: '', sizes: ''),
      usage: 'const Separator.small(), const Icon.add(size: 16),',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.theme!.separatorThickness, isNull);
    expect(outcome.theme!.iconSize, isNull);
    expect(outcome.code('icon/icon.g.dart'), contains('static const double defaultSize = 24;'));
  });

  test('a Pressable lays the colors of the interaction and fades in the disabled opacity of the theme', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'pressable',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing, opacities: standardOpacities),
      usage: '''
Pressable(onTap: () {}, child: const Gap.small()),
Pressable(onLongPress: () {}, onDoubleTap: () {}, radius: 12, isEnabled: false, color: Color(0xFF000000), child: const Gap.small()),
''',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.theme!.interactionCode, 'Theme.interaction');
    expect(outcome.theme!.disabledOpacity, 'Theme.opacities.disabled');
    final pressable = outcome.code('interaction/pressable.g.dart');
    expect(pressable, contains("import 'package:fiber_app/fiber_app.dart' show FiberPressable;"));
    expect(pressable, contains('    pressedColor: Theme.interaction.pressed,\n'));
    expect(pressable, contains('    hoveredColor: Theme.interaction.hovered,\n'));
    expect(pressable, contains('    focusedColor: Theme.interaction.focused,\n'));
    expect(pressable, contains('    minSize: Theme.interaction.minTarget,\n'));
    expect(pressable, contains('    disabledOpacity: Theme.opacities.disabled,\n'));
  });

  test('a theme without an interaction field nor a disabled opacity gives a Pressable no color', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'pressable_bare',
      theme: withoutInteractionField(mobileTheme(fonts: _fonts, spacing: _spacing)),
      usage: 'Pressable(onTap: () {}, child: const Gap.small()),',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.theme!.interactionCode, isNull);
    expect(outcome.theme!.disabledOpacity, isNull);
    final pressable = outcome.code('interaction/pressable.g.dart');
    expect(pressable, isNot(contains('Theme.interaction')));
    expect(pressable, isNot(contains('disabledOpacity')));
    expect(pressable, contains('half opacity'));
  });

  test('a desktop or web theme gives Pressable and Bounceable the cursors of the mouse', () async {
    for (final family in <String>['desktop', 'web']) {
      // Act
      final outcome = await fixture.build(
        scenario: 'cursor_$family',
        theme: familyTheme(family: family, fonts: _fonts, spacing: _spacing),
        usage: '''
Pressable(onTap: () {}, disabledCursor: SystemMouseCursors.forbidden, child: const Gap.small()),
Bounceable(onTap: () {}, cursor: SystemMouseCursors.basic, child: const Gap.small()),
''',
      );

      // Assert
      expect(outcome.compileErrors, isEmpty, reason: family);
      for (final path in <String>['interaction/pressable.g.dart', 'interaction/bounceable.g.dart']) {
        final code = outcome.code(path);
        expect(code, contains('    this.cursor = SystemMouseCursors.click,\n'), reason: path);
        expect(code, contains('    this.disabledCursor = SystemMouseCursors.basic,\n'), reason: path);
        expect(code, contains('    disabledCursor: disabledCursor,\n'), reason: path);
      }
    }
  });

  test('a mobile theme gives Pressable and Bounceable no cursor', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'cursor_mobile',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing),
      usage: 'Pressable(onTap: () {}, child: const Gap.small()), Bounceable(onTap: () {}, child: const Gap.small()),',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    for (final path in <String>['interaction/pressable.g.dart', 'interaction/bounceable.g.dart']) {
      expect(outcome.code(path), isNot(contains('Cursor')), reason: path);
    }
  });

  test('a Bounceable moves at the fastest duration and the enter easing of the theme', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'bounceable',
      theme: mobileTheme(
        fonts: _fonts,
        spacing: _spacing,
        opacities: standardOpacities,
        durations: standardDurations,
        easings: standardEasings,
      ),
      usage: '''
Bounceable(onTap: () {}, child: const Gap.small()),
Bounceable(onTapDown: () {}, duration: Duration(seconds: 1), curve: Curves.linear, scale: 0.9, child: const Gap.small()),
''',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.theme!.pressDuration, 'Theme.durations.fastest');
    expect(outcome.theme!.pressEasing, 'Theme.easings.enter');
    final bounceable = outcome.code('interaction/bounceable.g.dart');
    expect(bounceable, contains('    duration: duration ?? Theme.durations.fastest,\n'));
    expect(bounceable, contains('    curve: curve ?? Theme.easings.enter,\n'));
    expect(bounceable, contains('    disabledOpacity: Theme.opacities.disabled,\n'));
    expect(bounceable, isNot(contains('Curves')));
  });

  test('a theme without those durations nor easings gives a Bounceable the pace of Fiber', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'bounceable_bare',
      theme: mobileTheme(
        fonts: _fonts,
        spacing: _spacing,
        durations: '  Duration get slow => const Duration(milliseconds: 500);',
        easings: '  Curve get enter => Curves.linear;\n\n  double get fastest => 1;',
      ),
      usage: 'const Bounceable(child: Gap.small()), Bounceable(onLongPress: () {}, child: const Gap.small()),',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.theme!.pressDuration, isNull);
    expect(outcome.theme!.pressEasing, 'Theme.easings.enter');
    final bounceable = outcome.code('interaction/bounceable.g.dart');
    expect(bounceable, contains('    this.duration = const Duration(milliseconds: 100),\n'));
    expect(bounceable, contains('    duration: duration,\n'));
    expect(bounceable, isNot(contains('disabledOpacity')));
  });

  test('a theme without easings gives a Bounceable a decelerating curve', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'bounceable_no_easing',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing, durations: standardDurations),
      usage: 'Bounceable(onTap: () {}, child: const Gap.small()),',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.theme!.pressEasing, isNull);
    final bounceable = outcome.code('interaction/bounceable.g.dart');
    expect(bounceable, contains("import 'package:flutter/widgets.dart' show BuildContext, Curve, Curves,"));
    expect(bounceable, contains('    this.curve = Curves.decelerate,\n'));
    expect(bounceable, contains('    duration: duration ?? Theme.durations.fastest,\n'));
  });

  test('a library without a theme class writes nothing', () async {
    // Act
    final outcome = await fixture.build(scenario: 'no_theme', theme: 'final class Theme {}');

    // Assert
    expect(outcome.theme, isNull);
    expect(outcome.files, isEmpty);
  });
}
