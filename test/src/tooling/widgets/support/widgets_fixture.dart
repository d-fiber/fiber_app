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
import 'package:analyzer/diagnostic/diagnostic.dart';
import 'package:fiber_app/src/tooling/widgets/model/widgets_file.dart';
import 'package:fiber_app/src/tooling/widgets/model/widgets_theme.dart';
import 'package:fiber_app/src/tooling/widgets/reading/widgets_theme_reader.dart';
import 'package:fiber_app/src/tooling/widgets/writing/widgets_library_writer.dart';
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
  /// widgets through the barrel `widgets.g.dart`.
  Future<WidgetsOutcome> build({required String scenario, required String theme, String? usage}) async {
    final themePath = _write(relative: 'lib/$scenario/theme.dart', content: theme);
    await _context.applyPendingFileChanges();
    final result = await _context.currentSession.getResolvedLibrary(themePath);
    if (result is! ResolvedLibraryResult) throw StateError('$result');
    final read = readWidgetsTheme(result.element);
    if (read == null) return const WidgetsOutcome(theme: null, files: [], compileErrors: []);
    final files = writeWidgets(read);
    final generated = [for (final file in files) _write(relative: 'lib/$scenario/${file.path}', content: file.code)];
    final usagePath = usage == null
        ? null
        : _write(
            relative: 'lib/$scenario/usage.dart',
            content: [
              "import 'package:fiber_app/fiber_app.dart';",
              if (read.iconsLibrary case final family? when usage.contains('FiberIcons'))
                "import '$family' show FiberIcons;",
              "import 'widgets.g.dart';",
              '',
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
/// `Spacing`, `Borders`, `Sizes`, `Opacities`, `Durations` and `Easings`).
String mobileTheme({
  required String fonts,
  required String spacing,
  String colors = defaultColors,
  String borders = defaultBorders,
  String sizes = defaultSizes,
  String opacities = '',
  String durations = '',
  String easings = '',
}) =>
    '''
import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/theme/mobile.dart';

final class Theme extends FiberTheme {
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

final class Colors extends FiberColors {
  const Colors();

  $colors
}

final class ActionColors extends FiberActionColors {
  const ActionColors();

  @override
  Color get primary => const Color(0xFFFA062B);

  Color get link => const Color(0xFF1680D1);
}

final class BackgroundColors extends FiberBackgroundColors {
  const BackgroundColors();

  @override
  Color get primary => const Color(0xFFF2F1F6);
}

final class TextColors extends FiberTextColors {
  const TextColors();

  @override
  Color get primary => const Color(0xFF1C1D27);
}

final class OutlineColors {
  const OutlineColors();

  Color get separator => const Color(0x6696969C);
}

final class Fonts extends FiberFonts {
  const Fonts();

  @override
  ThemeFontFamily get family => FontFamily.system;

  $fonts
}

final class Interaction extends FiberInteraction {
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

final class Spacing extends FiberSpacing {
  const Spacing();

  $spacing
}

final class Radii extends FiberRadii {
  const Radii();
}

final class Borders extends FiberBorders {
  const Borders();

  $borders
}

final class Shadows extends FiberShadows {
  const Shadows();
}

final class Opacities extends FiberOpacities {
  const Opacities();

  $opacities
}

final class Sizes extends FiberSizes {
  const Sizes();

  $sizes
}

final class IconSizes extends FiberIconSizes {
  const IconSizes();

  double get large => 32;
}

final class Durations extends FiberDurations {
  const Durations();

  $durations
}

final class Easings extends FiberEasings {
  const Easings();

  $easings
}

final class Layout extends FiberLayout {
  const Layout();

  EdgeInsets get page => const EdgeInsets.all(16);

  EdgeInsets get content => const EdgeInsets.all(10);
}

final class Transitions extends FiberTransitions {
  const Transitions();

  @override
  ThemeChangeAnimation get themeChange => const ThemeChangeAnimation.fade(duration: Duration(milliseconds: 300));
}
''';

/// A theme library like [mobileTheme] that imports the theme library of
/// [family], such as `desktop`.
String familyTheme({required String family, required String fonts, required String spacing}) =>
    mobileTheme(fonts: fonts, spacing: spacing).replaceFirst('theme/mobile.dart', 'theme/$family.dart');

/// [theme], a theme library of [mobileTheme], with no static field for
/// its interaction: `Theme` gives `FiberTheme` one of its own.
String withoutInteractionField(String theme) => theme
    .replaceFirst('  static const Interaction interaction = Interaction();\n', '')
    .replaceFirst('interaction: interaction,', 'interaction: const Interaction(),');

/// The `Opacities` of the standard theme: the fading of a disabled control.
const String standardOpacities = '  double get disabled => 0.38;';

/// The `Durations` of the standard theme that `Bounceable` reads.
const String standardDurations = '  Duration get fastest => const Duration(milliseconds: 100);';

/// The `Easings` of the standard theme that `Bounceable` reads.
const String standardEasings = '  Curve get enter => const Cubic(0, 0, 0, 1);';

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
