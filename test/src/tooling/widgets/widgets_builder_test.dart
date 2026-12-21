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

import 'dart:io';

import 'package:fiber_app/src/app/theme/desktop/family_icons.g.dart' as desktop;
import 'package:fiber_app/src/app/theme/mobile/family_icons.g.dart' as mobile;
import 'package:fiber_app/src/app/theme/web/family_icons.g.dart' as web;
import 'package:fiber_app/src/tooling/widgets/model/themed_widgets.dart';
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

const String _surfaces = '''
  /// The surface a pressable is.
  SurfaceStyle get pressable => const SurfaceStyle(sizing: SizingFacet(isMinTargetKept: true));

  SurfaceStyle get bounceable => const SurfaceStyle(
    feedback: FeedbackFacet(effects: <FeedbackEffect>[ScaleFeedback(scale: 0.96)]),
  );

  SurfaceStyle get card => const SurfaceStyle(effects: EffectsFacet(opacity: States.all(1)));
''';

const String _buttons = '''
  /// The button of the main action of a screen.
  ButtonStyle get primary => const ButtonStyle(sizing: SizingFacet(isMinTargetKept: true));

  ButtonStyle get secondary => primary.copyWith(background: () => null);

  /// The button that closes a sheet.
  IconButtonStyle get close => const IconButtonStyle(shape: ShapeFacet(shape: States.all(CircleShape())));
''';

const Map<String, String> _controls = <String, String>{
  'Switches': '  SwitchStyle get standard => const SwitchStyle();',
  'Checkboxes': '  CheckboxStyle get standard => const CheckboxStyle();',
  'Radios': '  RadioStyle get standard => const RadioStyle();',
  'SegmentedControls': '  SegmentedControlStyle get standard => const SegmentedControlStyle();',
};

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
  items: [RichTextItem('By signing up you accept the'), RichTextItem('terms', style: TextStyle())],
),
RichText.title1(items: [RichTextItem('Next', icon: FamilyIcons.checkmark, onTap: () {})], linkColor: Color(0xFF000000)),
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
      theme: mobileTheme(fonts: _fonts, spacing: _spacing, buttons: _buttons, controls: _controls),
      usage: "const Text.body1('Body'), const Gap.small(), const Separator.large(),",
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.paths, <String>[
      'widgets.g.dart',
      'button/button.g.dart',
      'button/icon_button.g.dart',
      'control/checkbox.g.dart',
      'control/radio.g.dart',
      'control/segmented_control.g.dart',
      'control/switch.g.dart',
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
        "export 'button/button.g.dart';\n"
        "export 'button/icon_button.g.dart';\n"
        "export 'control/checkbox.g.dart';\n"
        "export 'control/radio.g.dart';\n"
        "export 'control/segmented_control.g.dart';\n"
        "export 'control/switch.g.dart';\n"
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

final class BrandColors extends BaseActionColors {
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
    expect([for (final icon in outcome.theme!.icons) icon.name], hasLength(mobile.FamilyIcons.values.length));
    final icon = outcome.code('icon/icon.g.dart');
    expect(icon, contains("import 'package:fiber_app/theme/mobile.dart' show FamilyIcons;"));
    expect(icon, contains('size: size ?? Theme.sizes.icon.standard,'));
    expect(outcome.theme!.iconSize, 'Theme.sizes.icon.standard');
    expect(icon, contains(': _icon = FamilyIcons.heartFill;'));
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
    expect(icon, contains("import 'package:fiber_app/fiber_app.dart' show FamilyIcon, IconAnimation, RawIcon;"));
    expect(icon, contains('final IconAnimation? animation;'));
    expect(icon, contains('final Object? animateOn;'));
    expect(icon, contains('    this.animation,\n    this.animateOn,\n  }) : _icon = FamilyIcons.heartFill;'));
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
    expect(outcome.theme!.icons, hasLength(desktop.FamilyIcons.values.length));
    expect(
      outcome.code('icon/icon.g.dart'),
      contains("import 'package:fiber_app/theme/desktop.dart' show FamilyIcons;"),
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
    expect(outcome.theme!.icons, hasLength(web.FamilyIcons.values.length));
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

  test('a theme without borders nor icon sizes leaves the line and the icon to Fiber', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'no_borders',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing, borders: '', sizes: ''),
      usage: 'const Separator.small(), const Icon.add(size: 16), const Icon.heart(),',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.theme!.separatorThickness, isNull);
    expect(outcome.theme!.iconSize, isNull);
    expect(outcome.code('icon/icon.g.dart'), contains('    size: size,\n'));
    expect(outcome.code('layout/separator.g.dart'), contains('    thickness: thickness,\n'));
  });

  test('a theme with surfaces gives Pressable and Bounceable one constructor per surface', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'surfaces',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing, surfaces: _surfaces),
      usage: '''
Pressable(onTap: () {}, child: const Gap.small()),
Pressable.card(onTap: () {}, shape: ShapeFacet(shape: States.all(PillShape())), child: const Gap.small()),
Bounceable(onTap: () {}, child: const Gap.small()),
Bounceable.card(onLongPress: () {}, isEnabled: false, child: const Gap.small()),
''',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    final styles = outcome.theme!.stylesOf('SurfaceStyle')!;
    expect(styles.code, 'Theme.surfaces');
    expect([for (final getter in styles.getters) getter.name], <String>['pressable', 'bounceable', 'card']);
    final pressable = outcome.code('interaction/pressable.g.dart')!;
    final bounceable = outcome.code('interaction/bounceable.g.dart')!;
    expect(pressable, contains('SurfaceStyle _stylePressable() => Theme.surfaces.pressable;'));
    expect(pressable, contains('SurfaceStyle _styleCard() => Theme.surfaces.card;'));
    expect(pressable, isNot(contains('Pressable.bounceable(')));
    expect(bounceable, contains('SurfaceStyle _styleBounceable() => Theme.surfaces.bounceable;'));
    expect(bounceable, contains('const Bounceable.card({'));
    expect(bounceable, isNot(contains('Bounceable.pressable(')));
    expect(pressable, contains('    style: _style().merge(\n      SurfaceStyle(\n        sizing: sizing,\n'));
    expect(pressable, contains('/// The surface a pressable is.'));
  });

  test('reads the surfaces and the buttons fiber forge generates in lib/gen/widgets/styles/', () async {
    // Arrange
    final styles = <String, String>{
      'surfaces.g.dart':
          "import 'package:fiber_app/fiber_app.dart';\nimport 'package:fiber_app/theme/mobile.dart';\n\n"
          'final class Surfaces extends BaseSurfaces {\n  const Surfaces();\n\n$_surfaces}\n',
      'buttons.g.dart':
          "import 'package:fiber_app/fiber_app.dart';\nimport 'package:fiber_app/theme/mobile.dart';\n\n"
          "import '../../../theme.dart';\n\n"
          'final class Buttons extends BaseButtons {\n  const Buttons();\n\n'
          '  ButtonStyle get primary => ButtonStyle(sizing: SizingFacet(height: Theme.spacing.large));\n\n'
          '  IconButtonStyle get close => const IconButtonStyle();\n}\n',
    };

    // Act
    final outcome = await fixture.build(
      scenario: 'generated_styles',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing),
      styles: styles,
      usage: '''
Pressable.card(onTap: () {}, child: const Gap.small()),
Button.primary('Save', onTap: () {}),
IconButton.close(icon: const Gap.small(), tooltip: 'Close', onTap: () {}),
''',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    final surfaces = outcome.theme!.stylesOf('SurfaceStyle')!;
    expect(surfaces.code, 'const Surfaces()');
    expect(surfaces.className, 'Surfaces');
    expect('${surfaces.library}', 'package:app/generated_styles/gen/widgets/styles/surfaces.g.dart');
    expect([for (final getter in surfaces.getters) getter.name], <String>['pressable', 'bounceable', 'card']);
    expect(surfaces.facets, hasLength(18));
    final pressable = outcome.code('interaction/pressable.g.dart')!;
    expect(
      pressable,
      contains("import 'package:app/generated_styles/gen/widgets/styles/surfaces.g.dart' show Surfaces;"),
    );
    expect(pressable, contains('SurfaceStyle _styleCard() => const Surfaces().card;'));
    expect(pressable, isNot(contains('Theme.surfaces')));
    final button = outcome.code('button/button.g.dart')!;
    expect(button, contains("import 'package:app/generated_styles/gen/widgets/styles/buttons.g.dart' show Buttons;"));
    expect(button, contains('ButtonStyle _stylePrimary() => const Buttons().primary;'));
    expect(button, contains('in a style of `Buttons`'));
  });

  test(
    'finds the facets of the surfaces through a file of the app when the theme does not import fiber_app.dart',
    () async {
      // Arrange
      final whole = mobileTheme(fonts: _fonts, spacing: _spacing, surfaces: _surfaces);
      final start = whole.indexOf('final class Surfaces extends BaseSurfaces');
      final end = whole.indexOf('\n}\n', start) + 3;
      final theme = whole
          .replaceRange(start, end, '')
          .replaceFirst("import 'package:fiber_app/fiber_app.dart';", "import 'names.dart';\nimport 'surfaces.dart';");
      final files = <String, String>{
        'names.dart': "export 'package:fiber_app/fiber_app.dart' hide SurfaceStyle;\n",
        'surfaces.dart':
            "import 'package:fiber_app/fiber_app.dart';\nimport 'package:fiber_app/theme/mobile.dart';\n\n"
            '${whole.substring(start, end)}',
      };

      // Act
      final outcome = await fixture.build(
        scenario: 'surfaces_in_a_file',
        theme: theme,
        besides: files,
        usage: 'Pressable(onTap: () {}, sizing: const SizingFacet(width: 40), child: const Gap.small()),',
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.theme!.stylesOf('SurfaceStyle')!.facets, hasLength(18));
      expect(outcome.code('interaction/pressable.g.dart'), contains('final SizingFacet? sizing;'));
    },
  );

  test('a theme without surfaces gives Pressable and Bounceable a style with no facet', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'no_surfaces',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing),
      usage: 'Pressable(onTap: () {}, child: const Gap.small()), const Bounceable(child: Gap.small()),',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty);
    expect(outcome.theme!.stylesOf('SurfaceStyle')!.code, isNull);
    expect(
      outcome.code('interaction/pressable.g.dart'),
      contains('SurfaceStyle _stylePressable() => const SurfaceStyle();'),
    );
    expect(
      outcome.code('interaction/bounceable.g.dart'),
      contains('SurfaceStyle _styleBounceable() => const SurfaceStyle();'),
    );
  });

  test('writes one constructor per control of the theme, with a parameter per part of its style', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'controls',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing, controls: _controls),
      usage:
          'Switch.standard(isOn: true, onChanged: (isOn) {}, track: const ControlPartStyle()), '
          'Checkbox.standard(isChecked: false, onChanged: null, isIndeterminate: true), '
          'Radio.standard(isSelected: true, onSelected: () {}), '
          "SegmentedControl.standard(segments: const <Segment>[Segment(label: 'Day')], selectedIndex: 0, "
          'onSelected: (index) {}, divider: const DividerPartStyle()),',
    );

    // Assert
    expect(outcome.compileErrors, isEmpty, reason: outcome.compileErrors.join('\n'));
    final toggle = outcome.code('control/switch.g.dart')!;
    expect(toggle, contains('const Switch.standard({'));
    expect(toggle, contains('final ControlPartStyle? track;'));
    expect(toggle, contains('final ControlPartStyle? thumb;'));
    expect(toggle, contains('final HapticsFacet? haptics;'));
    expect(toggle, isNot(contains('final PointerFacet? pointer;')));
    expect(toggle, contains('RawSwitch('));
    expect(outcome.code('control/segmented_control.g.dart'), contains('final DividerPartStyle? divider;'));
    expect(outcome.code('control/checkbox.g.dart'), contains('this.isIndeterminate = false,'));
    expect(outcome.code('control/radio.g.dart'), contains('required this.onSelected,'));
  });

  test('every widget of the migration table of 5.0.0 compiles with fiber_app.dart and the generated widgets', () async {
    // Arrange
    final changelog = File('CHANGELOG.md').readAsStringSync();
    final release = changelog.substring(changelog.indexOf('## 5.0.0'), changelog.indexOf('## 4.0.0'));
    final cells = <String>[
      for (final match in RegExp(r'^ *\| `[^`]+` \| `([^`]+)` \|$', multiLine: true).allMatches(release))
        if (!match.group(1)!.startsWith('find.')) match.group(1)!,
    ];

    // Act
    final outcome = await fixture.build(
      scenario: 'migration',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing, controls: _controls),
      prelude: [
        'const bool isOn = true;',
        'const bool isDone = false;',
        'void set(bool value) {}',
        'abstract final class S {',
        "  static const String title = 'Title';",
        '}',
        '',
      ].join('\n'),
      usage: '${cells.join(',\n')},',
    );

    // Assert
    expect(cells, hasLength(2));
    expect(outcome.compileErrors, isEmpty, reason: outcome.compileErrors.join('\n'));
  });

  test('each family gets the facets written for it, read on the mixins of the style', () async {
    // Arrange
    final expected = <String, List<String>>{
      'mobile': <String>['haptics'],
      'desktop': <String>['pointer', 'keyboard'],
      'web': <String>['pointer', 'keyboard'],
    };

    for (final family in expected.keys) {
      // Act
      final outcome = await fixture.build(
        scenario: 'facets_$family',
        theme: familyTheme(family: family, fonts: _fonts, spacing: _spacing),
        usage: 'Pressable(onTap: () {}, sizing: const SizingFacet(height: 40), child: const Gap.small()),',
      );

      // Assert
      expect(outcome.compileErrors, isEmpty, reason: family);
      expect(outcome.theme!.family, family);
      final facets = outcome.theme!.stylesOf('SurfaceStyle')!.facets;
      expect(facets.first.name, 'sizing');
      expect(facets.first.type, 'SizingFacet');
      expect(facets, hasLength(18));
      final pressable = outcome.code('interaction/pressable.g.dart')!;
      for (final name in <String>['haptics', 'pointer', 'keyboard']) {
        final isWritten = expected[family]!.contains(name);
        expect(pressable.contains('    this.$name,\n'), isWritten, reason: '$family $name');
      }
    }
  });

  test(
    'a theme with buttons gives Button one constructor per button style and IconButton one per icon button style',
    () async {
      // Act
      final outcome = await fixture.build(
        scenario: 'buttons',
        theme: mobileTheme(fonts: _fonts, spacing: _spacing, buttons: _buttons),
        usage: '''
Button.primary('Save', onTap: () async {}, leading: const Gap.small(), sizing: const SizingFacet(isExpanded: true)),
Button.secondary('Cancel', onTap: () {}, isEnabled: false),
IconButton.close(icon: const Gap.small(), tooltip: 'Close', onTap: () {}, isLoading: true),
''',
      );

      // Assert
      expect(outcome.compileErrors, isEmpty);
      expect(outcome.paths.take(3), <String>['widgets.g.dart', 'button/button.g.dart', 'button/icon_button.g.dart']);
      final buttons = outcome.theme!.stylesOf('ButtonStyle')!;
      expect(buttons.code, 'Theme.buttons');
      expect([for (final getter in buttons.getters) getter.name], <String>['primary', 'secondary']);
      expect(
        [for (final getter in outcome.theme!.stylesOf('IconButtonStyle')!.getters) getter.name],
        <String>['close'],
      );
      final button = outcome.code('button/button.g.dart')!;
      expect(button, contains("import 'dart:async' show FutureOr;"));
      expect(button, contains('const Button.primary(\n    this.label, {'));
      expect(button, contains('ButtonStyle _stylePrimary() => Theme.buttons.primary;'));
      expect(button, contains('/// The button of the main action of a screen.'));
      expect(button, contains('final IndicatorFacet? indicator;'));
      expect(button, contains('final String? tooltip;'));
      expect(button, isNot(contains('Button.close(')));
      expect(button, isNot(contains('const Button({')));
      final icon = outcome.code('button/icon_button.g.dart')!;
      expect(icon, contains('const IconButton.close({\n    required this.icon,'));
      expect(icon, contains('final String? tooltip;'));
      expect(icon, isNot(contains('final LayoutFacet? layout;')));
      expect(icon, isNot(contains('final TypographyFacet? typography;')));
    },
  );

  test('a theme without buttons writes no Button and no IconButton', () async {
    // Act
    final outcome = await fixture.build(
      scenario: 'no_buttons',
      theme: mobileTheme(fonts: _fonts, spacing: _spacing),
    );

    // Assert
    expect(outcome.paths, isNot(contains('button/button.g.dart')));
    expect(outcome.paths, isNot(contains('button/icon_button.g.dart')));
    expect(outcome.theme!.stylesOf('ButtonStyle')!.code, isNull);
  });

  test('a button takes a tooltip in every family, and the facets of its family', () async {
    for (final family in <String>['mobile', 'desktop', 'web']) {
      // Act
      final outcome = await fixture.build(
        scenario: 'buttons_$family',
        theme: familyTheme(family: family, fonts: _fonts, spacing: _spacing, buttons: _buttons),
        usage: "Button.primary('Save', onTap: () {}),",
      );

      // Assert
      expect(outcome.compileErrors, isEmpty, reason: family);
      final button = outcome.code('button/button.g.dart')!;
      expect(button, contains('final String? tooltip;'), reason: family);
      expect(button.contains('    this.pointer,\n'), family != 'mobile', reason: family);
      expect(button.contains('    this.haptics,\n'), family == 'mobile', reason: family);
    }
  });

  test('the generated code writes no value of design, in any family', () async {
    for (final family in <String>['mobile', 'desktop', 'web']) {
      // Act
      final outcome = await fixture.build(
        scenario: 'literals_$family',
        theme: familyTheme(family: family, fonts: _fonts, spacing: _spacing, surfaces: _surfaces, buttons: _buttons),
      );

      // Assert
      for (final file in outcome.files) {
        final code = [
          for (final line in file.code.split('\n'))
            if (!line.trimLeft().startsWith('//')) line,
        ].join('\n');
        expect(code, isNot(matches(RegExp(r'(?<![\w.])\d+(\.\d+)?(?![\w])'))), reason: '$family ${file.path}');
        expect(code, isNot(contains('Duration(')), reason: '$family ${file.path}');
        expect(code, isNot(contains('Color(')), reason: '$family ${file.path}');
      }
    }
  });

  test('a library without a theme class writes nothing', () async {
    // Act
    final outcome = await fixture.build(scenario: 'no_theme', theme: 'final class Theme {}');

    // Assert
    expect(outcome.theme, isNull);
    expect(outcome.files, isEmpty);
  });
}
