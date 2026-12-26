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

import 'dart:io';

import 'package:fiber_app/generated.dart' as generated;
import 'package:fiber_app/mobile.dart';
import 'package:fiber_app/strings.dart' as strings;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

@Log(tag: 'cart')
abstract final class _CartLogs {
  @InfoLog('Cart {action}.')
  void changed({required String action});

  @WarningLog('Cart refused.')
  void refused({Object? error});
}

/// The getter and the class the builder writes for [_CartLogs], by hand:
/// the builder of the log messages leaves this package alone.
extension _CartLogsExtension on LogGroups {
  _CartLogs get cart => const _CartLogsWriter();
}

final class _CartLogsWriter extends LogGroupWriter implements _CartLogs {
  const _CartLogsWriter() : super('cart');

  @override
  void changed({required String action}) =>
      super.writeInfo(message: 'Cart $action.', data: <String, Object?>{'action': action});

  @override
  void refused({Object? error}) => super.writeWarning(message: 'Cart refused.', error: error);
}

final class _CartState {
  int opens = 0;
}

final class _CartViewModel extends ProviderNotifier<_CartState> {
  _CartViewModel() : super(_CartState());

  void open() {
    state.opens += 1;
    log.cart.changed(action: 'opened');
    notifyListeners();
  }
}

final class _CartView extends StatelessWidget {
  final _CartViewModel viewModel;

  const _CartView(this.viewModel);

  @override
  Widget build(BuildContext context) => MaterialApp(
    home: Tracked(
      id: const AnalytikaId('open_cart'),
      child: TextButton(onPressed: viewModel.open, child: const Text('cart')),
    ),
  );
}

final class _CartLine with Parity {
  final String product;
  final List<int> sizes;

  const _CartLine({required this.product, required this.sizes});

  @override
  void props(ParityProps props) => props
    ..value(name: 'product', value: product)
    ..value(name: 'sizes', value: sizes);
}

void main() {
  test('the one import gives the groups of log and the app side of the '
      'analytics', () {
    // Arrange
    const _CartLogs logs = _CartLogsWriter();

    // Act
    const screen = ScreenDescription(name: ScreenName('/cart'));

    // Assert
    expect(logs, isA<LogGroupWriter>());
    expect(screen.name.value, '/cart');
    expect(const AnalytikaId('open_cart').name, 'open_cart');
    expect(AnalytikaApp.isRunning.value, isFalse);
  });

  testWidgets('a view records and its ViewModel logs with the one import', (tester) async {
    // Arrange
    final viewModel = _CartViewModel();
    addTearDown(viewModel.dispose);
    await tester.pumpWidget(_CartView(viewModel));

    // Act
    await tester.tap(find.text('cart'));
    await tester.pump();

    // Assert
    expect(tester.takeException(), isNull);
    expect(viewModel.state.opens, 1);
  });

  test('of log, the library exports the log messages and nothing else', () {
    // Arrange
    final library = File('lib/src/libraries/common_api.dart').readAsStringSync();

    // Act
    final logExports = RegExp("export 'package:fiber_log/[^;]*;")
        .allMatches(library)
        .map((match) => match[0]!.replaceAll(RegExp(r'\s+'), ' '));

    // Assert
    const expected =
        "export 'package:fiber_log/write.dart' show DebugLog, ErrorLog, "
        'FatalLog, InfoLog, Log, LogGroupWriter, LogGroups, '
        'TraceLog, WarningLog;';
    expect(logExports, [expected]);
  });

  test('of env, the library exports the annotations of the @Env classes', () {
    // Arrange
    const env = Env('.env');

    // Act
    const key = EnvKey(name: 'API_URL', defaultValue: 'http://localhost');

    // Assert
    expect(env.path, '.env');
    expect(key.name, 'API_URL');
    expect(key.defaultValue, 'http://localhost');
  });

  test('of analytika, the library exports only the app package', () {
    // Arrange
    final library = File('lib/src/libraries/common_api.dart').readAsStringSync();

    // Act
    final analytikaExports = RegExp("export 'package:fiber_(app_|services_)?analytika/[^;]*;")
        .allMatches(library)
        .map((match) => match[0]!.replaceAll(RegExp(r'\s+'), ' '));

    // Assert
    expect(analytikaExports, ["export 'package:fiber_app_analytika/fiber_app_analytika.dart';"]);
  });

  test('the app side of the analytics comes from fiber_app_analytika, not '
      'from lib/src', () {
    // Arrange
    final library = File('lib/src/libraries/common_api.dart').readAsLinesSync();
    final pubspec = File('pubspec.yaml').readAsStringSync();

    // Act
    final ownCapture = library.where((line) => line.contains("'package:fiber_app/src/analytics/"));

    // Assert
    expect(ownCapture, isEmpty);
    expect(Directory('lib/src/analytics').existsSync(), isFalse);
    expect(pubspec, contains('fiber_app_analytika:'));
    expect(pubspec, isNot(contains('fiber_services_analytika:')));
    expect(pubspec, isNot(contains('fiber_analytika:')));
  });

  test('the one import gives the app side of the analytics', () {
    // Act
    const types = <Type>[
      AnalytikaApp,
      AnalytikaRoot,
      AnalytikaNavigatorObserver,
      ScreenDescriber,
      ScreenDescription,
      TrackedArguments,
      Tracked,
      TrackedForm,
      TrackedTabs,
      AnalytikaName,
      AnalytikaIgnore,
      AnalytikaId,
      ScreenName,
      ScreenParameter,
      ScreenParameterName,
      ScreenParameterSource,
      SectionName,
    ];

    // Assert
    expect(types, hasLength(17));
  });

  test('the one import gives the value equality of parity', () {
    // Arrange
    final line = _CartLine(product: 'tea', sizes: List<int>.of(<int>[1, 2]));

    // Act
    final same = _CartLine(product: 'tea', sizes: List<int>.of(<int>[1, 2]));

    // Assert
    expect(line, same);
    expect(line.hashCode, same.hashCode);
    expect(line.toString(), "_CartLine(product: 'tea', sizes: [1, 2])");
    expect(const DeepEquality().equals(<int>{1, 2}, <int>{2, 1}), isTrue);
  });

  testWidgets('the one import gives the typed assets of assets.g.dart', (tester) async {
    // Arrange
    const logo = GenAssetImage('assets/images/logo.png');
    const icon = GenAssetSvg('assets/icons/cart.svg');
    const files = <GenAssetFile<GenAssetContent>>[
      GenAssetJsonFile('assets/data/products.json'),
      GenAssetCsvFile('assets/data/codes.tsv', delimiter: GenAssetCsvDelimiter.tab),
      GenAssetTextFile('assets/legal/terms.md'),
    ];

    // Act
    await tester.pumpWidget(
      Column(
        children: [
          logo.image(height: 24, fit: BoxFit.contain, errorBuilder: (context, error, stackTrace) => const SizedBox()),
          icon.svg(height: 24, placeholderBuilder: (context) => const SizedBox()),
        ],
      ),
    );

    // Assert
    expect(find.byType(Image), findsOneWidget);
    expect(files.map((file) => file.path), hasLength(3));
  });

  test('the one import gives provider and its debug tools', () {
    // Act
    const types = <Type>[
      Provider<ChangeNotifier>,
      ProviderStateNotifier<ChangeNotifier>,
      ProviderMulti2<ChangeNotifier, ChangeNotifier>,
      ProviderMulti3<ChangeNotifier, ChangeNotifier, ChangeNotifier>,
      ProviderMulti4<ChangeNotifier, ChangeNotifier, ChangeNotifier, ChangeNotifier>,
      ProviderMulti5<ChangeNotifier, ChangeNotifier, ChangeNotifier, ChangeNotifier, ChangeNotifier>,
      ProviderMulti6<ChangeNotifier, ChangeNotifier, ChangeNotifier, ChangeNotifier, ChangeNotifier, ChangeNotifier>,
      ProviderNotifier<Object>,
      ProviderTickerMixin<Object>,
      ProviderBuilder<ChangeNotifier>,
      ProviderOpacity<ChangeNotifier>,
      ProviderPaint<ChangeNotifier>,
      ProviderBuilderCallback<Object>,
      ProviderChildBuilderCallback<Object>,
      ProviderPainterCallback<Object>,
      ProviderWidgetBuilder<Object>,
      Create<Object>,
      ProviderSelector<Object>,
      Versioned,
      ProviderRouteObserver,
      ProviderSetupError,
      ProviderMissingContentError,
      ProviderSelfReadError,
      ProviderDebug,
      ProviderDebugOverlay,
      RebuildExplanation,
      RebuildReason,
      RebuildOverlayEntry,
      RebuildOverlayKind,
      ProviderStats,
      ConsumerStats,
      NotifierStats,
      UselessNotifySite,
      DebugConsumerId,
      DebugNotifierId,
    ];

    // Assert
    expect(types, hasLength(35));
  });

  test('the one import gives the router of navigator and its routes', () {
    // Act
    const types = <Type>[
      AppRouter,
      AppRouterError,
      DisposedAppRouterError,
      MissingAppRouterError,
      RedirectLoopError,
      UnwritablePathValueError,
      NavigatorView,
      NotFoundView,
      ViewRoute,
      RouteViewBuilder,
      RouteEntry,
      RouteFolder,
      RouteMode,
      RouteNavigation,
      RoutePattern,
      RouteRedirect,
      RouteStack,
      RouteState,
      NavigatorObserverFactory,
      NavigatorObserverRegistry,
      NavigatorTransition,
      CupertinoNavigatorTransition,
      CustomNavigatorTransition,
      FadeNavigatorTransition,
      InstantNavigatorTransition,
      MaterialNavigatorTransition,
      SystemNavigatorTransition,
      Observable<int>,
    ];
    const functions = <Function>[encodeRouteValue, routeLocation, routeSegment];

    // Assert
    expect(types, hasLength(28));
    expect(functions, hasLength(3));
  });

  test('of generated code, the library exports the parsers of the routes', () {
    // Arrange
    const parsers = <Function>[
      generated.parseRouteBool,
      generated.parseRouteDateTime,
      generated.parseRouteDouble,
      generated.parseRouteDuration,
      generated.parseRouteEnum,
      generated.parseRouteInt,
      generated.parseRouteNum,
      generated.parseRouteUri,
    ];

    // Act
    final value = generated.parseRouteInt('42');

    // Assert
    expect(parsers, hasLength(8));
    expect(value, 42);
  });

  test('Material and Cupertino come from material_ui and cupertino_ui, which Flutter deprecates its own for', () {
    // Arrange
    final libraries = <String>['lib', 'devtools/lib', 'devtools/test']
        .expand((folder) => Directory(folder).listSync(recursive: true))
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart') && !file.path.contains('/gen/'));

    // Act
    final deprecated = <String>[
      for (final library in libraries)
        if (RegExp(
          r"^(import|export) 'package:(flutter/material|flutter/cupertino)\.dart'",
          multiLine: true,
        ).hasMatch(library.readAsStringSync()))
          library.path,
    ];

    // Assert
    expect(deprecated, isEmpty);
    expect(
      File('lib/src/libraries/flutter_surface.dart').readAsStringSync(),
      contains("export 'package:material_ui/material_ui.dart'"),
    );
  });

  test('navigation and the typed assets come from lib/src, not tooling', () {
    // Arrange
    final app = File('lib/src/libraries/common_api.dart').readAsLinesSync();

    // Act
    final navigator = app.where((line) => line.startsWith("export 'package:fiber_app/src/navigation/"));
    final assets = app.where((line) => line.startsWith("export 'package:fiber_app/src/media/"));

    // Assert
    expect(navigator, isNotEmpty);
    expect(navigator, everyElement(isNot(contains('/tooling/'))));
    expect(assets, isNotEmpty);
    expect(assets, everyElement(contains('/media/assets/')));
    expect(app, everyElement(isNot(contains('/src/tooling/'))));
  });

  test('provider comes from lib/src/state, its test kit from testing', () {
    // Arrange
    const provider = "export 'package:fiber_app/src/state/";
    const kit = "export 'package:fiber_app/src/testing/";
    final app = File('lib/src/libraries/common_api.dart').readAsLinesSync();
    final testing = File('lib/testing.dart').readAsLinesSync();

    // Act
    final appExports = app.where((line) => line.startsWith(provider));
    final testingExports = testing.where((line) => line.startsWith(kit));

    // Assert
    expect(appExports, isNotEmpty);
    expect(app, everyElement(isNot(startsWith(kit))));
    expect(testingExports, isNotEmpty);
    for (final line in [...appExports, ...testingExports]) {
      final path = line.substring("export 'package:fiber_app/".length);
      final file = File('lib/${path.substring(0, path.indexOf("'"))}');
      expect(file.existsSync(), isTrue, reason: line);
    }
  });

  test('the kits come from lib/src, not their tools', () {
    // Arrange
    const folders = ['values/format', 'values/measure', 'values/money'];
    final app = File('lib/src/libraries/common_api.dart').readAsStringSync();
    final exports = RegExp("export 'package:fiber_app/src/([a-z_]+/[a-z_]+)/([^']+)'")
        .allMatches(app)
        .where((match) => [...folders, 'values/kit_common'].contains(match[1]));

    // Act
    final paths = [for (final match in exports) 'lib/src/${match[1]}/${match[2]}'];

    // Assert
    for (final folder in folders) {
      expect(paths, contains(startsWith('lib/src/$folder/')), reason: folder);
    }
    expect(paths, everyElement(isNot(contains('/tooling/'))));
    expect(paths, everyElement(isNot(contains('/testing/'))));
    expect(paths.where((path) => path.startsWith('lib/src/values/kit_common/')), [
      'lib/src/values/kit_common/arithmetic/rounding_mode.dart',
      'lib/src/values/kit_common/errors/invalid_parts_error.dart',
      'lib/src/values/kit_common/errors/invalid_ratios_error.dart',
      'lib/src/values/kit_common/language/tagged_language.dart',
    ]);
    for (final path in paths) {
      expect(File(path).existsSync(), isTrue, reason: path);
    }
  });

  test('network_image comes from fiber_app_network_media as a whole', () {
    // Arrange
    final app = File('lib/src/libraries/common_api.dart').readAsLinesSync();
    final testing = File('lib/testing.dart').readAsLinesSync();

    // Act
    final images = app.where((line) => line.contains('network_media'));
    final helpers = testing.where((line) => line.contains('network_media'));

    // Assert
    expect(images, ["export 'package:fiber_app_network_media/fiber_app_network_media.dart';"]);
    expect(helpers, ["export 'package:fiber_app_network_media/testing.dart';"]);
    expect(Directory('lib/src/ui').existsSync(), isFalse);
  });

  test('the one import gives format, money, measure and network_image', () {
    // Act
    final price = Money.parse(text: '12.50', currency: Currency.eur);
    final leg = Length.kilometers(2) + Length.meters(500);
    const types = <Type>[
      Format,
      FormatError,
      Money,
      Currency,
      RoundingMode,
      TaggedLanguage,
      Length,
      Mass,
      Temperature,
      DataSize,
      MeasureError,
      NetworkImageView,
      NetworkImageCache,
      CachedImageProvider,
      BlurHash,
    ];

    // Assert
    expect(price.minorUnits, 1250);
    expect(leg.meters, 2500);
    expect(types, hasLength(15));
  });

  test('the names a change of mode is drawn with come from the Flutter surface, '
      'not from the theme exports', () {
    // Arrange
    const names = [
      'Align',
      'Alignment',
      'ClipOval',
      'ClipPath',
      'ClipRect',
      'Curve',
      'Curves',
      'CustomClipper',
      'Offset',
      'Opacity',
      'Path',
      'Rect',
      'Size',
      'Transform',
    ];
    final surface = File('lib/src/libraries/flutter_surface.dart').readAsStringSync();
    final themes = [
      for (final path in ['lib/mobile.dart', 'lib/desktop.dart', 'lib/web.dart']) File(path).readAsLinesSync(),
      File('lib/src/theme/theme_parts.dart').readAsLinesSync(),
    ];

    // Act
    final shown = RegExp(r'\b(\w+),').allMatches(surface).map((match) => match[1]!).toSet();
    final flutterExports = [
      for (final lines in themes) ...lines.where((line) => line.startsWith("export 'package:flutter")),
    ];

    // Assert
    expect(shown, containsAll(names));
    expect(flutterExports, isEmpty);
  });

  test('the names the shadows, the borders and the easings are drawn with come from the Flutter surface, '
      'and each family gives the bases of their parts', () {
    // Arrange
    const names = ['Border', 'BorderSide', 'BoxDecoration', 'BoxShadow', 'Cubic', 'DecoratedBox'];
    const bases = ['BaseBorders', 'BaseShadows', 'BaseOpacities', 'BaseSizes', 'BaseEasings'];
    final surface = File('lib/src/libraries/flutter_surface.dart').readAsStringSync();
    final parts = File('lib/src/theme/theme_parts.dart').readAsStringSync();
    final families = [
      for (final family in ['mobile', 'desktop', 'web']) File('lib/$family.dart').readAsStringSync(),
    ];

    // Act
    final shown = RegExp(r'\b(\w+),').allMatches(surface).map((match) => match[1]!).toList();
    final exported = [
      for (final base in bases)
        if (parts.contains('/${_fileOf(base)}.dart')) base,
    ];

    // Assert
    expect(shown, containsAll(names));
    expect(exported, bases);
    expect(families, everyElement(contains('/base_icon_sizes.dart')));
  });

  test('each family library gives the common API, its own root and its own theme, and nothing of another family', () {
    // Arrange
    const roots = <String, String>{'mobile': 'app', 'desktop': 'desktop', 'web': 'web'};

    // Act
    final exports = <String, List<String>>{
      for (final family in roots.keys)
        family: File('lib/$family.dart').readAsLinesSync().where((line) => line.startsWith('export ')).toList(),
    };

    // Assert
    for (final MapEntry(key: family, value: lines) in exports.entries) {
      expect(lines, contains("export 'package:fiber_app/src/libraries/common_api.dart';"));
      expect(lines, contains("export 'package:fiber_app/src/app/root/${roots[family]}.dart';"));
      expect(lines, contains("export 'package:fiber_app/src/theme/families/$family/base_theme.dart';"));
      for (final other in roots.keys.where((other) => other != family)) {
        expect(
          lines.where((line) => line.contains('/theme/$other/') || line.endsWith("/root/${roots[other]}.dart';")),
          isEmpty,
        );
      }
    }
  });

  test('the common API gives no root and no theme of a family', () {
    // Act
    final lines = File('lib/src/libraries/common_api.dart')
        .readAsLinesSync()
        .where((line) => line.startsWith('export '));

    // Assert
    expect(
      lines.where((line) => line.contains('/app/root/') || RegExp('/theme/(mobile|desktop|web)/').hasMatch(line)),
      isEmpty,
    );
  });

  test('the strings library gives what the generated strings read, whatever the family', () {
    // Act
    final library = File('lib/strings.dart').readAsLinesSync().where((line) => line.startsWith('export ')).join('\n');

    // Assert
    for (final name in const <String>['BaseStringsDelegate', 'Format', 'TaggedLanguage', 'Currency']) {
      expect(library, contains('show $name;'));
    }
    expect(library, isNot(contains('/theme/')));
  });

  test('the strings library gives the same names as the family libraries', () {
    // Act
    const currency = strings.Currency.chf;

    // Assert
    expect(currency, same(Currency.chf));
  });
}

/// The file of the class [name], such as `fiber_borders` for `BaseBorders`.
String _fileOf(String name) =>
    name.replaceAllMapped(RegExp('[A-Z]'), (match) => '_${match[0]!.toLowerCase()}').substring(1);
