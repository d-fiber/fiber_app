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

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoLocalizations;
import 'package:fiber_app/mobile.dart';
import 'package:fiber_app/src/app/app_startup.dart';
import 'package:fiber_app/src/theme/core/shown_theme.dart';
import 'package:fiber_app/testing.dart';
import 'package:fiber_log/write.dart' show LogNavigatorObserver;
import 'package:flutter/foundation.dart' show SynchronousFuture;
import 'package:flutter/services.dart' show SystemChannels;
import 'package:material_ui/material_ui.dart' hide runApp;

const String _home = 'home';

/// A router of one page, disposed at the end of the test, as the app
/// owns its router.
AppRouter _router({Widget page = const Text(_home)}) {
  final router = AppRouter(
    initialLocation: '/home',
    routes: [ViewRoute(path: '/home', view: Text, build: (_) => page)],
  );
  addTearDown(router.dispose);
  return router;
}

/// The context of a page of Material: a bar, a field and a button, the
/// widgets that need the theme and the texts of Material.
late BuildContext _materialContext;

final class _MaterialPage extends StatelessWidget {
  const _MaterialPage();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text(_home)),
    body: Builder(
      builder: (context) {
        _materialContext = context;
        return const Column(children: <Widget>[TextField(), BackButton()]);
      },
    ),
  );
}

String _title() => 'Tasks';

/// A date whose long form differs in each language the tests use.
final DateTime _friday = DateTime(2026, 11, 27);

/// Gives `Format` German when it loads, as the `S.delegate` of strings gives
/// the language of the app.
final class _GermanDelegate extends BaseStringsDelegate<_German> {
  const _GermanDelegate();

  @override
  List<Locale> get supportedLocales => const <Locale>[Locale('de')];

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<_German> load(Locale locale) {
    Format.language = () => 'de';
    return SynchronousFuture<_German>(const _German());
  }

  @override
  bool shouldReload(_GermanDelegate old) => false;
}

/// What [_GermanDelegate] loads, as `S` is what the `S.delegate` loads.
final class _German {
  const _German();
}

App _app({AppRouter? router}) => App(router: router ?? _router(), title: _title);

/// The language [_StringsDelegate] last loaded, which [_hello] reads with
/// no context, as the generated `S` reads its strings.
String _language = 'en';

String get _hello => _language == 'fr' ? 'Bonjour' : 'Hello';

/// What [_StringsDelegate] loads.
final class _Strings {
  const _Strings();
}

final class _StringsDelegate extends BaseStringsDelegate<_Strings> {
  const _StringsDelegate();

  @override
  List<Locale> get supportedLocales => const <Locale>[Locale('en'), Locale('fr')];

  @override
  bool isSupported(Locale locale) => supportedLocales.any((supported) => supported.languageCode == locale.languageCode);

  @override
  Future<_Strings> load(Locale locale) {
    _language = locale.languageCode;
    return SynchronousFuture<_Strings>(const _Strings());
  }

  @override
  bool shouldReload(_StringsDelegate old) => false;
}

/// The states of the page created so far.
final List<State<_Greeting>> _greetings = <State<_Greeting>>[];

/// A page that reads the strings with no context, built from a constant
/// that nothing but `App` builds again.
final class _Greeting extends StatefulWidget {
  const _Greeting();

  @override
  State<_Greeting> createState() => _GreetingState();
}

final class _GreetingState extends State<_Greeting> {
  @override
  void initState() {
    super.initState();
    _greetings.add(this);
  }

  @override
  Widget build(BuildContext context) => Text(_hello);
}

/// An app whose page greets in the language of [_StringsDelegate].
App _greetingApp({Observable<Locale?>? locale}) {
  _greetings.clear();
  final router = AppRouter(
    initialLocation: '/home',
    routes: [ViewRoute(path: '/home', view: _Greeting, build: (_) => const _Greeting())],
  );
  addTearDown(router.dispose);
  return App(router: router, title: _title, strings: const _StringsDelegate(), locale: locale);
}

/// Sets the languages of the device to [locales] until the end of the test.
void _deviceSpeaks({required WidgetTester tester, required List<Locale> locales}) {
  tester.platformDispatcher.localesTestValue = locales;
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
}

/// Runs [app] as `main` does, inside the real time a start awaits, then
/// draws its first frame.
Future<void> _run({required WidgetTester tester, required App app}) async {
  addTearDown(() => tester.runAsync(AppStartup.dispose));
  await tester.runAsync(() => runApp(app));
  await tester.pump();
}

/// What a step of the start throws in the tests of a failed start.
final class _StartFailure implements Exception {
  const _StartFailure();
}

/// What a stop throws in the test of an error while undoing.
final class _StopFailure implements Exception {
  const _StopFailure();
}

/// Inserts [step] in the steps of the start [at] an index, until the end
/// of the test.
void _insertStep({required AppStartupStep step, required int at}) {
  AppStartup.steps.insert(at, step);
  addTearDown(() => AppStartup.steps.remove(step));
}

/// A step whose start throws [_StartFailure], with [stackTrace] when given.
AppStartupStep _failingStep({StackTrace? stackTrace}) => AppStartupStep(
  name: 'a step that fails',
  start: () => Error.throwWithStackTrace(const _StartFailure(), stackTrace ?? StackTrace.current),
  stop: () async {},
);

/// A step that adds [name] to [stopped] when it is undone.
AppStartupStep _recordingStep({required String name, required List<String> stopped}) =>
    AppStartupStep(name: name, start: () {}, stop: () async => stopped.add(name));

/// Runs [_app] as `main` does with a start that fails, and gives the
/// error the future of `runApp` failed with.
Future<Object?> _runFailing(WidgetTester tester) async {
  addTearDown(() => tester.runAsync(AppStartup.dispose));
  Object? error;
  await tester.runAsync(() async {
    try {
      await runApp(_app());
    } on Object catch (thrown) {
      error = thrown;
    }
  });
  await tester.pump();
  return error;
}

/// The orientations the app asks the system for, recorded until the end
/// of the test.
List<Object?> _orientationCalls(WidgetTester tester) {
  final calls = <Object?>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
    if (call.method == 'SystemChrome.setPreferredOrientations') calls.add(call.arguments);
    return null;
  });
  addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
  return calls;
}

void main() {
  group('runApp', () {
    testWidgets('gives a router created before it the observers of the logs '
        'and the analytics', (tester) async {
      // Arrange
      final router = _router();

      // Act
      await _run(
        tester: tester,
        app: _app(router: router),
      );

      // Assert
      final navigator = tester.widget<Navigator>(find.byType(Navigator));
      expect(navigator.observers[0], isA<LogNavigatorObserver>());
      expect(navigator.observers[1], isA<AnalytikaNavigatorObserver>());
    });

    testWidgets('runs the first redirect of a router created before it once '
        'the app side started', (tester) async {
      // Arrange
      final router = AppRouter(
        initialLocation: '/home',
        redirect: (state) => AnalytikaApp.isRunning.value && state.location != '/ready' ? '/ready' : null,
        routes: [
          ViewRoute(path: '/home', view: Text, build: (_) => const Text(_home)),
          ViewRoute(path: '/ready', view: SizedBox, build: (_) => const Text('ready')),
        ],
      );
      addTearDown(router.dispose);

      // Act
      await _run(
        tester: tester,
        app: _app(router: router),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('ready'), findsOneWidget);
    });

    testWidgets('starts AnalytikaApp, with no call of main', (tester) async {
      // Act
      await _run(tester: tester, app: _app());

      // Assert
      expect(AnalytikaApp.isRunning.value, isTrue);
    });

    testWidgets('gives one observer of the logs and one of the analytics to '
        'the router', (tester) async {
      // Act
      await _run(tester: tester, app: _app());

      // Assert
      final navigator = tester.widget<Navigator>(find.byType(Navigator));
      expect(navigator.observers.whereType<LogNavigatorObserver>(), hasLength(1));
      expect(navigator.observers.whereType<AnalytikaNavigatorObserver>(), hasLength(1));
    });

    testWidgets('makes Format write in the language of the device', (tester) async {
      // Arrange
      tester.platformDispatcher.localeTestValue = const Locale('fr', 'FR');
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);

      // Act
      await _run(tester: tester, app: _app());

      // Assert
      expect(Format.date.long(_friday), 'vendredi 27 novembre 2026');
    });

    testWidgets('makes Format follow a change of language of the device', (tester) async {
      // Arrange
      tester.platformDispatcher.localeTestValue = const Locale('de');
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);
      await _run(tester: tester, app: _app());

      // Act
      tester.platformDispatcher.localeTestValue = const Locale('it');

      // Assert
      expect(Format.date.long(_friday), 'venerdì 27 novembre 2026');
    });

    testWidgets('makes Currency.current follow the region of the device', (tester) async {
      // Arrange
      tester.platformDispatcher.localeTestValue = const Locale('en', 'CH');
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);

      // Act
      await _run(tester: tester, app: _app());

      // Assert
      expect(Currency.current, Currency.chf);
    });

    testWidgets('makes Currency.current take the language when the device '
        'names no region', (tester) async {
      // Arrange
      tester.platformDispatcher.localeTestValue = const Locale('ja');
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);

      // Act
      await _run(tester: tester, app: _app());

      // Assert
      expect(Currency.current, Currency.jpy);
    });

    testWidgets('lets a strings delegate that loads with the first frame '
        'replace the language of the device', (tester) async {
      // Arrange
      tester.platformDispatcher.localeTestValue = const Locale('fr', 'FR');
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);
      final app = App(router: _router(), title: _title, strings: const _GermanDelegate());
      addTearDown(() => Format.language = () => tester.platformDispatcher.locale.toLanguageTag());

      // Act
      await _run(tester: tester, app: app);

      // Assert
      expect(Format.date.long(_friday), 'Freitag, 27. November 2026');
    });

    testWidgets('replaces a language given before it with the one of the '
        'device', (tester) async {
      // Arrange
      tester.platformDispatcher.localeTestValue = const Locale('fr', 'FR');
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);
      Format.language = () => 'de';

      // Act
      await _run(tester: tester, app: _app());

      // Assert
      expect(Format.date.long(_friday), 'vendredi 27 novembre 2026');
    });

    testWidgets('leaves the debug of provider to main', (tester) async {
      // Act
      await _run(tester: tester, app: _app());

      // Assert
      expect(ProviderDebug.isEnabled, isFalse);
    });

    testWidgets('starts the image cache with the defaults', (tester) async {
      // Act
      await _run(tester: tester, app: _app());

      // Assert
      expect(NetworkImageCache.isInitialized.value, isTrue);
      expect(NetworkImageCache.instance.options.ttl, NetworkImageCacheOptions.defaultTtl);
    });

    testWidgets('starts the image cache with the options main configured', (tester) async {
      // Arrange
      NetworkImageCache.configure(ttl: const Duration(days: 7));

      // Act
      await _run(tester: tester, app: _app());

      // Assert
      expect(NetworkImageCache.instance.options.ttl, const Duration(days: 7));
    });

    testWidgets('adds the observers once when called again', (tester) async {
      // Arrange
      await _run(tester: tester, app: _app());

      // Act
      await tester.runAsync(() => runApp(_app()));
      await tester.pump();

      // Assert
      expect(AppRouter.defaultObservers.factories, hasLength(2));
      final navigator = tester.widget<Navigator>(find.byType(Navigator));
      expect(navigator.observers.whereType<LogNavigatorObserver>(), hasLength(1));
    });
  });

  group('AppStartup.dispose', () {
    testWidgets('undoes what runApp started', (tester) async {
      // Arrange
      await _run(tester: tester, app: _app());

      // Act
      await tester.runAsync(AppStartup.dispose);

      // Assert
      expect(AnalytikaApp.isRunning.value, isFalse);
      expect(AppRouter.defaultObservers.factories, isEmpty);
      expect(NetworkImageCache.isInitialized.value, isFalse);
    });

    testWidgets('gives the image cache its defaults again', (tester) async {
      // Arrange
      NetworkImageCache.configure(ttl: const Duration(days: 7));
      await _run(tester: tester, app: _app());

      // Act
      await tester.runAsync(AppStartup.dispose);
      NetworkImageCache.initialize();

      // Assert
      expect(NetworkImageCache.instance.options.ttl, NetworkImageCacheOptions.defaultTtl);
      await tester.runAsync(NetworkImageCache.dispose);
    });

    testWidgets('lets runApp start the app again', (tester) async {
      // Arrange
      await _run(tester: tester, app: _app());
      await tester.runAsync(AppStartup.dispose);

      // Act
      await _run(tester: tester, app: _app());

      // Assert
      expect(AnalytikaApp.isRunning.value, isTrue);
      expect(AppRouter.defaultObservers.factories, hasLength(2));
    });

    testWidgets('does nothing before runApp', (tester) async {
      // Act
      await tester.runAsync(AppStartup.dispose);

      // Assert
      expect(AnalytikaApp.isRunning.value, isFalse);
      expect(NetworkImageCache.isInitialized.value, isFalse);
    });
  });

  group('runApp, when a step of the start fails', () {
    testWidgets('undoes every step that ran', (tester) async {
      // Arrange
      _insertStep(step: _failingStep(), at: AppStartup.steps.length);

      // Act
      final error = await _runFailing(tester);

      // Assert
      expect(error, isA<_StartFailure>());
      expect(AnalytikaApp.isRunning.value, isFalse);
      expect(AppRouter.defaultObservers.factories, isEmpty);
      expect(NetworkImageCache.isInitialized.value, isFalse);
      expect(find.text(_home), findsNothing);
    });

    testWidgets('undoes the steps the last one first', (tester) async {
      // Arrange
      final stopped = <String>[];
      _insertStep(
        step: _recordingStep(name: 'first', stopped: stopped),
        at: 0,
      );
      _insertStep(
        step: _recordingStep(name: 'last', stopped: stopped),
        at: AppStartup.steps.length,
      );
      _insertStep(step: _failingStep(), at: AppStartup.steps.length);

      // Act
      await _runFailing(tester);

      // Assert
      expect(stopped, <String>['last', 'first']);
    });

    testWidgets('keeps the stack trace of the error', (tester) async {
      // Arrange
      final stackTrace = StackTrace.current;
      _insertStep(
        step: _failingStep(stackTrace: stackTrace),
        at: AppStartup.steps.length,
      );
      StackTrace? thrownStackTrace;

      // Act
      await tester.runAsync(() async {
        try {
          await runApp(_app());
        } on _StartFailure catch (_, stack) {
          thrownStackTrace = stack;
        }
      });

      // Assert
      expect(thrownStackTrace.toString(), stackTrace.toString());
    });

    testWidgets('undoes nothing and rethrows when the first step fails', (tester) async {
      // Arrange
      final stopped = <String>[];
      _insertStep(step: _failingStep(), at: 0);
      _insertStep(
        step: _recordingStep(name: 'later', stopped: stopped),
        at: AppStartup.steps.length,
      );

      // Act
      final error = await _runFailing(tester);

      // Assert
      expect(error, isA<_StartFailure>());
      expect(stopped, isEmpty);
      expect(AnalytikaApp.isRunning.value, isFalse);
      expect(AppRouter.defaultObservers.factories, isEmpty);
      expect(NetworkImageCache.isInitialized.value, isFalse);
    });

    testWidgets('reports an error while undoing and still rethrows the error of the step', (tester) async {
      // Arrange
      _insertStep(
        step: AppStartupStep(
          name: 'a step that cannot stop',
          start: () {},
          stop: () async => throw const _StopFailure(),
        ),
        at: AppStartup.steps.length,
      );
      _insertStep(step: _failingStep(), at: AppStartup.steps.length);

      // Act
      final error = await _runFailing(tester);

      // Assert
      expect(error, isA<_StartFailure>());
      expect(tester.takeException(), isA<_StopFailure>());
      expect(AnalytikaApp.isRunning.value, isFalse);
      expect(AppRouter.defaultObservers.factories, isEmpty);
      expect(NetworkImageCache.isInitialized.value, isFalse);
    });

    testWidgets('lets a later runApp start cleanly', (tester) async {
      // Arrange
      final failing = _failingStep();
      _insertStep(step: failing, at: AppStartup.steps.length);
      await _runFailing(tester);
      AppStartup.steps.remove(failing);

      // Act
      await _run(tester: tester, app: _app());

      // Assert
      expect(AnalytikaApp.isRunning.value, isTrue);
      expect(NetworkImageCache.isInitialized.value, isTrue);
      expect(AppRouter.defaultObservers.factories, hasLength(2));
      final navigator = tester.widget<Navigator>(find.byType(Navigator));
      expect(navigator.observers.whereType<LogNavigatorObserver>(), hasLength(1));
      expect(find.text(_home), findsOneWidget);
    });
  });

  group('App', () {
    testWidgets('gives every parameter to RootWidgetsApp', (tester) async {
      // Arrange
      var isBuilt = false;
      Widget builder(BuildContext context, Widget? child) {
        isBuilt = true;
        return child ?? const SizedBox();
      }

      final router = _router();
      final app = App(router: router, title: _title, strings: const _StringsDelegate(), builder: builder);

      // Act
      await tester.pumpWidget(app);

      // Assert
      final root = tester.widget<RootWidgetsApp>(find.byType(RootWidgetsApp));
      expect(root.routerConfig, same(router));
      expect(root.title, same(_title));
      expect(root.localization.supportedLocales, const <Locale>[Locale('en'), Locale('fr')]);
      expect(root.localization.delegates, <LocalizationsDelegate<Object?>>[
        const _StringsDelegate(),
        ...GlobalMaterialLocalizations.delegates,
      ]);
      expect(root.builder, isNotNull);
      expect(isBuilt, isTrue);
    });

    testWidgets('gives the texts of Material and Cupertino without strings', (tester) async {
      // Act
      await tester.pumpWidget(_app());

      // Assert
      final root = tester.widget<RootWidgetsApp>(find.byType(RootWidgetsApp));
      expect(root.localization, const Localization(delegates: GlobalMaterialLocalizations.delegates));
    });

    testWidgets('gives the widgets of material_ui its theme and their texts', (tester) async {
      // Act
      await tester.pumpWidget(
        App(
          router: _router(page: const _MaterialPage()),
          title: _title,
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      final context = _materialContext;
      final theme = ShownTheme.current.theme!;
      expect(tester.takeException(), isNull);
      expect(find.byType(TextField), findsOneWidget);
      expect(Theme.of(context).scaffoldBackgroundColor, theme.pageColor);
      expect(Theme.of(context).splashColor, theme.pressedColor);
      expect(MaterialLocalizations.of(context).backButtonTooltip, 'Back');
    });

    testWidgets('gives the widgets of cupertino_ui their texts', (tester) async {
      // Act
      await tester.pumpWidget(
        App(
          router: _router(page: const _MaterialPage()),
          title: _title,
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(CupertinoLocalizations.of(_materialContext).todayLabel, 'Today');
    });

    testWidgets('gives the texts of material_ui in the language of the device', (tester) async {
      // Arrange
      _deviceSpeaks(tester: tester, locales: const <Locale>[Locale('fr')]);

      // Act
      await tester.pumpWidget(
        App(
          router: _router(page: const _MaterialPage()),
          title: _title,
          strings: const _StringsDelegate(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(MaterialLocalizations.of(_materialContext).backButtonTooltip, 'Retour');
    });

    testWidgets('shows the language of the device the strings have', (tester) async {
      // Arrange
      _deviceSpeaks(tester: tester, locales: const <Locale>[Locale('de'), Locale('fr', 'CA')]);

      // Act
      await tester.pumpWidget(_greetingApp());
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Bonjour'), findsOneWidget);
    });

    testWidgets('shows the first language of the strings when the device speaks none of them', (tester) async {
      // Arrange
      _deviceSpeaks(tester: tester, locales: const <Locale>[Locale('ja')]);

      // Act
      await tester.pumpWidget(_greetingApp());
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Hello'), findsOneWidget);
    });

    testWidgets('builds a constant page again in the new language of the device, and keeps its state', (tester) async {
      // Arrange
      _deviceSpeaks(tester: tester, locales: const <Locale>[Locale('en')]);
      await tester.pumpWidget(_greetingApp());
      await tester.pumpAndSettle();
      final state = _greetings.single;

      // Act
      tester.platformDispatcher.localesTestValue = const <Locale>[Locale('fr', 'FR')];
      await tester.pump();

      // Assert
      expect(find.text('Bonjour'), findsOneWidget);
      expect(_greetings, <State<_Greeting>>[state]);
      expect(state.mounted, isTrue);
    });

    testWidgets('shows the language the user chose, then follows the device again', (tester) async {
      // Arrange
      _deviceSpeaks(tester: tester, locales: const <Locale>[Locale('en')]);
      final chosen = ObservableObjectOrNull<Locale>();
      await tester.pumpWidget(_greetingApp(locale: chosen));
      await tester.pumpAndSettle();
      final state = _greetings.single;

      // Act
      chosen.value = const Locale('fr');
      await tester.pumpAndSettle();
      final shownWhenChosen = find.text('Bonjour').evaluate().length;
      chosen.value = null;
      await tester.pumpAndSettle();

      // Assert
      expect(shownWhenChosen, 1);
      expect(find.text('Hello'), findsOneWidget);
      expect(_greetings, <State<_Greeting>>[state]);
    });

    testWidgets('starts in the language the user chose before', (tester) async {
      // Arrange
      _deviceSpeaks(tester: tester, locales: const <Locale>[Locale('en')]);
      final chosen = ObservableObjectOrNull<Locale>(value: const Locale('fr'));

      // Act
      await tester.pumpWidget(_greetingApp(locale: chosen));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Bonjour'), findsOneWidget);
    });

    testWidgets('keeps a phone upright unless told otherwise', (tester) async {
      // Arrange
      final calls = _orientationCalls(tester);

      // Act
      await tester.pumpWidget(_app());

      // Assert
      expect(calls, <Object?>[
        <String>['DeviceOrientation.portraitUp'],
      ]);
    });

    testWidgets('lets a phone turn every way when asked', (tester) async {
      // Arrange
      final calls = _orientationCalls(tester);

      // Act
      await tester.pumpWidget(App(router: _router(), title: _title, orientation: ScreenOrientation.any));

      // Assert
      expect(calls, <Object?>[<String>[]]);
    });

    testWidgets('leaves the orientation of a computer alone', (tester) async {
      // Arrange
      final calls = _orientationCalls(tester);

      // Act
      await tester.pumpWidget(_app());

      // Assert
      expect(calls, isEmpty);
    }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

    testWidgets('shows the standard mobile theme when given none', (tester) async {
      // Act
      await tester.pumpWidget(_app());

      // Assert
      expect(ShownTheme.current.theme, same(BaseTheme.standard));
      expect(ShownTheme.current.family, PlatformFamily.mobile);
    });

    testWidgets('shows the standard mobile theme on a computer too', (tester) async {
      // Act
      await tester.pumpWidget(_app());

      // Assert
      expect(ShownTheme.current.theme, same(BaseTheme.standard));
      expect(ShownTheme.current.family, PlatformFamily.mobile);
    }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

    testWidgets('shows the mobile theme it is given', (tester) async {
      // Arrange
      const theme = BaseTheme.standard;

      // Act
      await tester.pumpWidget(App(router: _router(), title: _title, theme: theme));

      // Assert
      expect(ShownTheme.current.theme, same(theme));
      expect(ShownTheme.current.theme, isA<BaseTheme>());
    });

    testWidgets('asks a phone for a new orientation when it changes', (tester) async {
      // Arrange
      final calls = _orientationCalls(tester);
      final router = _router();
      await tester.pumpWidget(App(router: router, title: _title));

      // Act
      await tester.pumpWidget(App(router: router, title: _title, orientation: ScreenOrientation.landscape));

      // Assert
      expect(calls.last, <String>['DeviceOrientation.landscapeLeft', 'DeviceOrientation.landscapeRight']);
    });

    testWidgets('puts its pages under an AnalytikaRoot', (tester) async {
      // Act
      await tester.pumpWidget(_app());

      // Assert
      expect(find.descendant(of: find.byType(AnalytikaRoot), matching: find.byType(RootWidgetsApp)), findsOneWidget);
    });

    testWidgets('leaves its router to the app when it leaves the tree', (tester) async {
      // Arrange
      final router = _router();
      await tester.pumpWidget(_app(router: router));

      // Act
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(_app(router: router));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text(_home), findsOneWidget);
    });
  });
}
