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
import 'package:fiber_app/src/navigator/runtime/matching/route_matcher.dart';
import 'package:fiber_app/src/navigator/runtime/navigation/resolution/route_redirector.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a redirect to the location itself lets the navigation through', () {
    // Arrange
    final redirector = RouteRedirector(
      matcher: RouteMatcher(const []),
      redirect: (state) => '${state.uri}',
    );

    // Act
    final target = redirector.targetOf(Uri.parse('/a'));

    // Assert
    expect(target, isNull);
  });

  test('a chain of redirects ends on its last location', () {
    // Arrange
    final redirector = RouteRedirector(
      matcher: RouteMatcher(const []),
      redirect: (state) => switch (state.uri.path) {
        '/a' => '/b',
        '/b' => '/c',
        _ => null,
      },
    );

    // Act
    final target = redirector.targetOf(Uri.parse('/a'));

    // Assert
    expect(target, Uri.parse('/c'));
  });

  test('a redirect that loops throws a RedirectLoopError', () {
    // Arrange
    final redirector = RouteRedirector(
      matcher: RouteMatcher(const []),
      redirect: (state) => state.uri.path == '/a' ? '/b' : '/a',
    );

    // Act
    Uri? targetOf() => redirector.targetOf(Uri.parse('/a'));

    // Assert
    expect(
      targetOf,
      throwsA(
        isA<RedirectLoopError>().having(
          (error) => error.maxRedirects,
          'maxRedirects',
          RouteRedirector.maxRedirects,
        ),
      ),
    );
  });
}
