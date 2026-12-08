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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// A screen that shows [label] and closes with [result] when tapped.
abstract base class LabelScreen extends StatelessWidget {
  /// The text shown.
  final String label;

  /// What the screen closes with.
  final Object? result;

  /// A screen showing [label].
  const LabelScreen({required this.label, super.key, this.result});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: ListView(
      children: [
        Text(label),
        TextButton(
          onPressed: () => AppRouter.of(context).pop(result),
          child: Text('close $label'),
        ),
      ],
    ),
  );
}

/// The screen at `/`.
final class RootScreen extends LabelScreen {
  /// The root screen.
  const RootScreen({super.key}) : super(label: 'root');
}

/// The screen at `/home`.
final class HomeScreen extends LabelScreen {
  /// The home screen.
  const HomeScreen({super.key}) : super(label: 'home');
}

/// The screen at `/item/:id`, with an `int` id.
final class ItemScreen extends LabelScreen {
  /// The item [id].
  const ItemScreen({required int id, super.key, String? tab})
    : super(label: 'item $id tab $tab', result: id);
}

/// The screen at `/text/:value`, with a `String` value and a `q` query.
final class TextScreen extends LabelScreen {
  /// The text [value] with the query [query].
  const TextScreen({required String value, required String? query, super.key})
    : super(label: 'text <$value> q <$query>');
}

/// A color, read from the path by name.
enum Shade {
  /// Light.
  light,

  /// Dark.
  dark,
}

/// The screen at `/shade/:shade`.
final class ShadeScreen extends LabelScreen {
  /// The [shade].
  ShadeScreen({required Shade shade, super.key})
    : super(label: 'shade ${shade.name}');
}

/// The screen at `/date/:date`.
final class DateScreen extends LabelScreen {
  /// The [date].
  DateScreen({required DateTime date, super.key})
    : super(label: 'date ${date.toIso8601String()}');
}

/// The screen at `/a`, `/b`, `/c`... for the redirects.
final class LetterScreen extends LabelScreen {
  /// The screen of [letter].
  const LetterScreen({required String letter, super.key})
    : super(label: letter);
}

/// The screen at `/fade`, `/instant` and `/grow`, with their transition.
final class AnimatedScreen extends LabelScreen {
  /// The screen [label].
  const AnimatedScreen({required super.label, super.key});
}

/// The screen at `/locked`, which the back swipe cannot close.
final class LockedScreen extends LabelScreen {
  /// The locked screen.
  const LockedScreen({super.key}) : super(label: 'locked');
}

/// The screen at `/note`, which shows the `note` of its query.
final class NoteScreen extends LabelScreen {
  /// The screen of [note].
  const NoteScreen({required String? note, super.key})
    : super(label: 'note <$note>');
}

/// Grows the screen in, for the custom transition.
Widget growIn(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) => ScaleTransition(scale: animation, child: child);

/// The routes of the scenarios, written as the builder writes them.
List<ViewRoute> sampleRoutes() => [
  ViewRoute(path: '/', view: RootScreen, build: (_) => const RootScreen()),
  ViewRoute(path: '/home', view: HomeScreen, build: (_) => const HomeScreen()),
  ViewRoute(
    path: '/item/:id',
    view: ItemScreen,
    build: (state) => switch (parseRouteInt(state.path('id'))) {
      final id? => ItemScreen(id: id, tab: state.query('tab')),
      null => null,
    },
  ),
  ViewRoute(
    path: '/text/:value',
    view: TextScreen,
    build: (state) =>
        TextScreen(value: state.path('value'), query: state.query('q')),
  ),
  ViewRoute(
    path: '/shade/:shade',
    view: ShadeScreen,
    build: (state) => switch (parseRouteEnum(
      values: Shade.values,
      text: state.path('shade'),
    )) {
      final shade? => ShadeScreen(shade: shade),
      null => null,
    },
  ),
  ViewRoute(
    path: '/date/:date',
    view: DateScreen,
    build: (state) => switch (parseRouteDateTime(state.path('date'))) {
      final date? => DateScreen(date: date),
      null => null,
    },
  ),
  for (final letter in 'abcdefghijklmnop'.split(''))
    ViewRoute(
      path: '/$letter',
      view: LetterScreen,
      build: (_) => LetterScreen(letter: letter),
    ),
  ViewRoute(
    path: '/fade',
    view: AnimatedScreen,
    transition: NavigatorTransition.fade,
    build: (_) => const AnimatedScreen(label: 'fade'),
  ),
  ViewRoute(
    path: '/instant',
    view: AnimatedScreen,
    transition: NavigatorTransition.none,
    build: (_) => const AnimatedScreen(label: 'instant'),
  ),
  ViewRoute(
    path: '/grow',
    view: AnimatedScreen,
    transition: const NavigatorTransition.custom(
      builder: growIn,
      duration: Duration(milliseconds: 400),
      reverseDuration: Duration(milliseconds: 100),
    ),
    build: (_) => const AnimatedScreen(label: 'grow'),
  ),
  ViewRoute(
    path: '/locked',
    view: LockedScreen,
    transition: NavigatorTransition.cupertino,
    gesturePop: false,
    build: (_) => const LockedScreen(),
  ),
  ViewRoute(
    path: '/note',
    view: NoteScreen,
    build: (state) => NoteScreen(note: state.query('note')),
  ),
];

/// A router of [sampleRoutes] on [initialLocation], disposed at the end of
/// the test.
AppRouter sampleRouter({
  String initialLocation = '/home',
  RouteRedirect? redirect,
  Observable<Object?>? refresh,
  RouteViewBuilder? notFound,
  List<NavigatorObserver> observers = const [],
  NavigatorTransition transition = NavigatorTransition.none,
}) {
  final router = AppRouter(
    routes: sampleRoutes(),
    initialLocation: initialLocation,
    redirect: redirect,
    refresh: refresh,
    notFound: notFound,
    observers: observers,
    transition: transition,
  );
  addTearDown(router.dispose);
  return router;
}

/// Shows [router] in an app and lets it settle.
Future<AppRouter> pumpRouter({
  required WidgetTester tester,
  required AppRouter router,
}) async {
  await tester.pumpWidget(MaterialApp.router(routerConfig: router));
  await tester.pumpAndSettle();
  return router;
}

/// Opens [location] as the platform does for a deep link, and lets the
/// app settle.
Future<void> openDeepLink({
  required WidgetTester tester,
  required String location,
}) async {
  await tester.binding.handlePushRoute(location);
  await tester.pumpAndSettle();
}

/// The labels of the screens of [router], bottom first.
List<String> labelsOf(AppRouter router) => [
  for (final state in router.stack.value) state.location,
];
