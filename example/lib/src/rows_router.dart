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

import 'package:fiber_app_example/src/row_page.dart';
import 'package:fiber_app_example/src/rows_page.dart';
import 'package:flutter/widgets.dart';

/// The two pages of the example and their addresses: the list at `/`, a row
/// at `/rows/12`.
///
/// It stands in for the `AppRouter` a Fiber app generates, so that the
/// example needs no generated routes. In a browser, the address
/// bar follows the open row, and the back button of the browser closes it.
final class RowsRouter extends RouterDelegate<RouteInformation>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin<RouteInformation>
    implements RouterConfig<RouteInformation> {
  @override
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  final PlatformRouteInformationProvider routeInformationProvider =
      PlatformRouteInformationProvider(
        initialRouteInformation: RouteInformation(
          uri: Uri.parse(
            WidgetsBinding.instance.platformDispatcher.defaultRouteName,
          ),
        ),
      );

  @override
  final RouteInformationParser<RouteInformation> routeInformationParser =
      const _Addresses();

  @override
  final BackButtonDispatcher backButtonDispatcher = RootBackButtonDispatcher();

  int? _openRow;

  @override
  RouterDelegate<RouteInformation> get routerDelegate => this;

  @override
  RouteInformation get currentConfiguration => RouteInformation(
    uri: Uri(path: _openRow == null ? '/' : '/rows/$_openRow'),
  );

  /// Opens the page of [row] over the list.
  void open(int row) {
    _openRow = row;
    notifyListeners();
  }

  @override
  Future<void> setNewRoutePath(RouteInformation configuration) async {
    final segments = configuration.uri.pathSegments;
    _openRow = segments.length == 2 && segments.first == 'rows'
        ? int.tryParse(segments.last)
        : null;
    notifyListeners();
  }

  @override
  Widget build(BuildContext context) => Navigator(
    key: navigatorKey,
    pages: <Page<Object?>>[
      _PlainPage(key: const ValueKey<String>('rows'), child: RowsPage(this)),
      if (_openRow case final row?)
        _PlainPage(key: ValueKey<int>(row), child: RowPage(row)),
    ],
    onDidRemovePage: (page) {
      _openRow = null;
      notifyListeners();
    },
  );

  @override
  void dispose() {
    routeInformationProvider.dispose();
    super.dispose();
  }
}

final class _Addresses extends RouteInformationParser<RouteInformation> {
  const _Addresses();

  @override
  Future<RouteInformation> parseRouteInformation(
    RouteInformation routeInformation,
  ) async => routeInformation;

  @override
  RouteInformation restoreRouteInformation(RouteInformation configuration) =>
      configuration;
}

final class _PlainPage extends Page<Object?> {
  final Widget child;

  const _PlainPage({required super.key, required this.child});

  @override
  Route<Object?> createRoute(BuildContext context) => PageRouteBuilder<Object?>(
    settings: this,
    pageBuilder: (context, animation, secondaryAnimation) => child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        FadeTransition(opacity: animation, child: child),
  );
}
