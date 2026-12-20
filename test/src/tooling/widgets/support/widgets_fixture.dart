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

import 'dart:convert';
import 'dart:io';

import 'package:analyzer/dart/analysis/analysis_context.dart';
import 'package:analyzer/dart/analysis/analysis_context_collection.dart';
import 'package:analyzer/dart/analysis/results.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/diagnostic/diagnostic.dart';
import 'package:fiber_app/src/tooling/widgets/model/widgets_file.dart';
import 'package:fiber_app/src/tooling/widgets/model/widgets_theme.dart';
import 'package:fiber_app/src/tooling/widgets/reading/widgets_theme_reader.dart';
import 'package:fiber_app/src/tooling/widgets/writing/widgets_writer.dart';
import 'package:path/path.dart' as p;

/// What the builder of the widgets made of the theme of one scenario.
final class WidgetsOutcome {
  /// The names read from the theme, `null` when it has none.
  final WidgetsTheme? theme;

  /// The generated files of `lib/gen/widgets/`, empty when there is no
  /// theme.
  final List<WidgetsFile> files;

  /// The compile errors of the generated files and of the usage file.
  final List<String> compileErrors;

  /// The outcome of a scenario.
  const WidgetsOutcome({required this.theme, required this.files, required this.compileErrors});

  /// The paths of [files], in the order they are written.
  List<String> get paths => [for (final file in files) file.path];

  /// The source of the file at [path], `null` when it is not written.
  String? code(String path) {
    for (final file in files) {
      if (file.path == path) return file.code;
    }
    return null;
  }

  @override
  String toString() =>
      'compile errors: ${compileErrors.join('\n')}\n${[for (final file in files) '// ${file.path}\n${file.code}'].join('\n')}';
}

/// A package `app` on disk, resolved by the analyzer with the real
/// fiber_app and Flutter, in which each scenario writes a theme in a
/// folder of its own and runs the reader and the writer of the widgets on
/// it.
final class WidgetsFixture {
  final String _root;
  final AnalysisContext _context;

  WidgetsFixture._({required this._root, required this._context});

  /// A new package in the temporary folder.
  static Future<WidgetsFixture> create() async {
    final root = (await Directory.systemTemp.createTemp('widgets_fixture')).resolveSymbolicLinksSync();
    final source = File('.dart_tool/package_config.json');
    final json = jsonDecode(source.readAsStringSync()) as Map<String, Object?>;
    final packages = [
      for (final package in json['packages']! as List<Object?>)
        _absolute(package: package! as Map<String, Object?>, config: source.absolute.uri),
      {'name': 'app', 'rootUri': '../', 'packageUri': 'lib/'},
    ];
    File(p.join(root, '.dart_tool', 'package_config.json'))
      ..createSync(recursive: true)
      ..writeAsStringSync(jsonEncode({'configVersion': 2, 'packages': packages}));
    File(p.join(root, 'pubspec.yaml')).writeAsStringSync('name: app\n');
    Directory(p.join(root, 'lib')).createSync();
    final flutter = packages.firstWhere((package) => package['name'] == 'flutter');
    final sdk = p.join(p.fromUri(Uri.parse('${flutter['rootUri']}')), '..', '..', 'bin', 'cache', 'dart-sdk');
    final collection = AnalysisContextCollection(includedPaths: [root], sdkPath: p.normalize(sdk));
    return WidgetsFixture._(root: root, context: collection.contextFor(root));
  }

  static Map<String, Object?> _absolute({required Map<String, Object?> package, required Uri config}) => {
    ...package,
    'rootUri': '${config.resolve('${package['rootUri']}')}',
  };

  /// Deletes the package.
  void dispose() => Directory(_root).deleteSync(recursive: true);

  /// Writes [theme] as `lib/<scenario>/theme.dart`, reads it, writes
  /// the files of `lib/gen/widgets/` into `lib/<scenario>/`, in their
  /// tree, and checks them with [usage], a body that uses the generated
  /// widgets through the barrel `widgets.g.dart`, after the declarations
  /// of [prelude]. [besides], by name, are
  /// written beside the theme, such as a `surfaces.dart` it imports, and
  /// [styles], by name, in `gen/widgets/styles/` of the scenario, as fiber
  /// forge generates them, such as a `buttons.g.dart`.
  Future<WidgetsOutcome> build({
    required String scenario,
    required String theme,
    String? usage,
    String prelude = '',
    Map<String, String> besides = const <String, String>{},
    Map<String, String> styles = const <String, String>{},
  }) async {
    for (final MapEntry(key: name, value: content) in besides.entries) {
      _write(relative: 'lib/$scenario/$name', content: content);
    }
    final stylePaths = <String>[
      for (final MapEntry(key: name, value: content) in styles.entries)
        _write(relative: 'lib/$scenario/gen/widgets/styles/$name', content: content),
    ];
    final themePath = _write(relative: 'lib/$scenario/theme.dart', content: theme);
    await _context.applyPendingFileChanges();
    final result = await _context.currentSession.getResolvedLibrary(themePath);
    if (result is! ResolvedLibraryResult) throw StateError('$result');
    final styleLibraries = <LibraryElement>[];
    for (final path in stylePaths) {
      final style = await _context.currentSession.getResolvedLibrary(path);
      if (style is! ResolvedLibraryResult) throw StateError('$style');
      styleLibraries.add(style.element);
    }
    final read = readWidgetsTheme(result.element, styles: styleLibraries);
    if (read == null) return const WidgetsOutcome(theme: null, files: [], compileErrors: []);
    final files = writeWidgets(read);
    final generated = [for (final file in files) _write(relative: 'lib/$scenario/${file.path}', content: file.code)];
    final usagePath = usage == null
        ? null
        : _write(
            relative: 'lib/$scenario/usage.dart',
            content: [
              "import 'package:fiber_app/fiber_app.dart';",
              if (usage.contains('FamilyIcons')) "import '${read.iconsLibrary}' show FamilyIcons;",
              "import 'widgets.g.dart';",
              '',
              prelude,
              'List<Widget> use() => [',
              usage,
              '];',
            ].join('\n'),
          );
    await _context.applyPendingFileChanges();
    return WidgetsOutcome(
      theme: read,
      files: files,
      compileErrors: [
        for (final path in generated) ...await _errorsOf(path),
        if (usagePath != null) ...await _errorsOf(usagePath),
      ],
    );
  }

  String _write({required String relative, required String content}) {
    final path = p.join(_root, relative);
    File(path)
      ..createSync(recursive: true)
      ..writeAsStringSync(content);
    _context.changeFile(path);
    return path;
  }

  Future<List<String>> _errorsOf(String path) async {
    final result = await _context.currentSession.getErrors(path);
    if (result is! ErrorsResult) return ['$path: $result'];
    return [
      for (final diagnostic in result.diagnostics)
        if (diagnostic.severity == Severity.error || diagnostic.severity == Severity.warning)
          '${p.basename(path)}:${diagnostic.offset}: ${diagnostic.message}',
    ];
  }
}

/// A theme library of the mobile family: its [colors] (the families of
/// `Colors`), its [fonts], its [spacing], its [borders], its [sizes], its
/// [opacities], its [durations] and its [easings] (the getters of `Fonts`,
/// `Spacing`, `Borders`, `Sizes`, `Opacities`, `Durations` and `Easings`),
/// its [surfaces], the getters of a `Surfaces` part, and its [buttons], the
/// getters of a `Buttons` part, none when null, and its [controls], the
/// getters of more parts by the name of their class, such as `Switches`.
String mobileTheme({
  required String fonts,
  required String spacing,
  String colors = defaultColors,
  String borders = defaultBorders,
  String sizes = defaultSizes,
  String opacities = '',
  String durations = '',
  String easings = '',
  String? surfaces,
  String? buttons,
  Map<String, String> controls = const <String, String>{},
}) =>
    '''
import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/theme/mobile.dart';

final class Theme extends BaseTheme {
  static const Colors colors = Colors();
  static const Fonts fonts = Fonts();
  static const Interaction interaction = Interaction();
  static const Spacing spacing = Spacing();
  static const Radii radii = Radii();
  static const Borders borders = Borders();
  static const Shadows shadows = Shadows();
  static const Opacities opacities = Opacities();
  static const Sizes sizes = Sizes();
  static const Durations durations = Durations();
  static const Easings easings = Easings();
  static const Layout layout = Layout();
  static const Transitions transitions = Transitions();
${surfaces == null ? '' : '  static const Surfaces surfaces = Surfaces();\n'}${buttons == null ? '' : '  static const Buttons buttons = Buttons();\n'}${controls.keys.map((name) => '  static const $name ${name[0].toLowerCase()}${name.substring(1)} = $name();\n').join()}
  const Theme()
    : super(
        colors: colors,
        fonts: fonts,
        interaction: interaction,
        spacing: spacing,
        radii: radii,
        borders: borders,
        shadows: shadows,
        opacities: opacities,
        sizes: sizes,
        durations: durations,
        easings: easings,
        layout: layout,
        transitions: transitions,
      );
}

final class Colors extends BaseColors {
  const Colors();

  $colors
}

final class ActionColors extends BaseActionColors {
  const ActionColors();

  @override
  Color get primary => const Color(0xFFFA062B);

  Color get link => const Color(0xFF1680D1);
}

final class BackgroundColors extends BaseBackgroundColors {
  const BackgroundColors();

  @override
  Color get primary => const Color(0xFFF2F1F6);
}

final class TextColors extends BaseTextColors {
  const TextColors();

  @override
  Color get primary => const Color(0xFF1C1D27);
}

final class OutlineColors {
  const OutlineColors();

  Color get separator => const Color(0x6696969C);
}

final class Fonts extends BaseFonts {
  const Fonts();

  @override
  ThemeFontFamily get family => FontFamily.system;

  $fonts
}

final class Interaction extends BaseInteraction {
  const Interaction();

  @override
  double get scrollbarThickness => 4;

  @override
  Color get pressed => brandAt(0.16);

  @override
  Color get hovered => brandAt(0.08);

  @override
  Color get focused => brandAt(0.12);
}

final class Spacing extends BaseSpacing {
  const Spacing();

  $spacing
}

final class Radii extends BaseRadii {
  const Radii();
}

final class Borders extends BaseBorders {
  const Borders();

  $borders
}

final class Shadows extends BaseShadows {
  const Shadows();
}

final class Opacities extends BaseOpacities {
  const Opacities();

  $opacities
}

final class Sizes extends BaseSizes {
  const Sizes();

  $sizes
}

final class IconSizes extends BaseIconSizes {
  const IconSizes();

  double get large => 32;
}

final class Durations extends BaseDurations {
  const Durations();

  $durations
}

final class Easings extends BaseEasings {
  const Easings();

  $easings
}

final class Layout extends BaseLayout {
  const Layout();

  EdgeInsets get page => const EdgeInsets.all(16);

  EdgeInsets get content => const EdgeInsets.all(10);
}

${surfaces == null ? '' : 'final class Surfaces extends BaseSurfaces {\n  const Surfaces();\n\n$surfaces\n}\n'}
${buttons == null ? '' : 'final class Buttons extends BaseButtons {\n  const Buttons();\n\n$buttons\n}\n'}
${controls.entries.map((part) => 'final class ${part.key} extends Base${part.key} {\n  const ${part.key}();\n\n${part.value}\n}\n').join()}
final class Transitions extends BaseTransitions {
  const Transitions();

  @override
  ThemeChangeAnimation get themeChange => const ThemeChangeAnimation.fade(duration: Duration(milliseconds: 300));
}
''';

/// A theme library like [mobileTheme] that imports the theme library of
/// [family], such as `desktop`, with [surfaces] and [buttons] when given.
String familyTheme({
  required String family,
  required String fonts,
  required String spacing,
  String? surfaces,
  String? buttons,
}) => mobileTheme(
  fonts: fonts,
  spacing: spacing,
  surfaces: surfaces,
  buttons: buttons,
).replaceFirst('theme/mobile.dart', 'theme/$family.dart');

/// The widths of `Borders` of [mobileTheme]: a thin and a thick one.
const String defaultBorders = '''
  double get thin => 1;

  double get thick => 2;
''';

/// The groups of `Sizes` of [mobileTheme]: the sizes of the icons.
const String defaultSizes = '''
  IconSizes get icon => const IconSizes();
''';

/// The families of `Colors` of [mobileTheme]: action with a link, and an
/// outline with a separator.
const String defaultColors = '''
  @override
  ActionColors get action => const ActionColors();

  @override
  BackgroundColors get background => const BackgroundColors();

  @override
  TextColors get text => const TextColors();

  OutlineColors get outline => const OutlineColors();
''';
