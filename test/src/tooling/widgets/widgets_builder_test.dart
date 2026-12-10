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

import 'package:flutter_test/flutter_test.dart';

import 'support/widgets_fixture.dart';

const String _fonts = '''
  @override
  TextStyle get body1 => styleOf(const ThemeFont(size: 18));

  /// The title of a part of a screen.
  TextStyle get title1 => styleOf(const ThemeFont(size: 28, weight: FontWeight.w700));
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
    expect(outcome.code, contains('const Text.title1('));
    expect(outcome.code, contains('/// The title of a part of a screen.'));
    expect(outcome.code, contains('TextStyle _fontTitle1() => Theme.fonts.title1;'));
    expect(outcome.code, contains('color: color ?? Theme.colors.text.primary,'));
    expect(outcome.code, contains('readMoreColor: readMoreColor ?? Theme.colors.action.link,'));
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
RichText.title1(items: [FiberRichTextItem('Next', icon: Icons.check, onTap: () {})], linkColor: Color(0xFF000000)),
LinkText.body1('Forgot password?', onTap: () {}),
LinkText.title1('Help', onTap: () {}, isEnabled: false, color: Color(0xFF000000)),
''',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.code, contains('const RichText.title1({'));
    expect(outcome.code, contains('const LinkText.body1('));
    expect(outcome.code, contains('color: color ?? Theme.colors.text.primary,'));
    expect(outcome.code, contains('linkColor: linkColor ?? Theme.colors.action.link,'));
    expect(outcome.code, contains('color: color ?? Theme.colors.action.link,'));
    expect('TextStyle _fontTitle1()'.allMatches(outcome.code!), hasLength(1));
  });

  test('a space added to the spacing gets its Gap and its Separator', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'added_space',
      theme: mobileTheme(fonts: _fonts, spacing: '$_spacing\n  double get card => 20;'),
      usage: 'const Gap.card(), const Gap.small(axis: Axis.horizontal), const Separator.card(),',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.code, contains('const Gap.card('));
    expect(outcome.code, contains('double _spaceCard() => Theme.spacing.card;'));
    expect(outcome.code, contains('color ?? Theme.colors.outline.separator'));
  });

  test('a style removed from the fonts loses its constructor', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'removed_font',
      theme: mobileTheme(
        fonts: '  @override\n  TextStyle get body1 => styleOf(const ThemeFont(size: 18));',
        spacing: _spacing,
      ),
      usage: "const Text.title1('Tasks'),",
    );

    // Assert
    expect(outcome.code, isNot(contains('Text.title1')));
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
    expect(outcome.code, contains('color: color ?? Theme.colors.action.primary,'));
    expect(outcome.theme!.separatorColor, isNull);
    expect(outcome.code, contains('required this.color,'));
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
    expect(outcome.code, isNot(contains('class Gap')));
    expect(outcome.code, isNot(contains('class Separator')));
  });

  test('a library without a theme class writes nothing', () async {
    // Act
    final outcome = await fixture.build(scenario: 'no_theme', theme: 'final class Theme {}');

    // Assert
    expect(outcome.theme, isNull);
    expect(outcome.code, isNull);
  });
}
