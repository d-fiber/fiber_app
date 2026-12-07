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

/// A mistake in how the app sets up or uses its `AppRouter`, found at run
/// time.
///
/// Like any [Error], it is not meant to be caught: the app is fixed
/// instead. The subclasses tell the cases apart in a test.
sealed class AppRouterError extends Error {
  /// Creates the error.
  AppRouterError();

  /// What went wrong, and how to fix it.
  String get message;

  @override
  String toString() => message;
}

/// `AppRouter.of` was called from a context with no `AppRouter` above it.
final class MissingAppRouterError extends AppRouterError {
  /// Creates the error.
  MissingAppRouterError();

  @override
  String get message =>
      'No AppRouter above this context.\n'
      'Build the app with MaterialApp.router(routerConfig: router).';
}

/// A navigation was asked of an `AppRouter` after its `dispose`.
///
/// A disposed router shows nothing and would never complete the navigation.
/// This is usually a callback (a timer, a stream) that outlives the widget
/// owning the router: cancel it in the same `dispose`.
final class DisposedAppRouterError extends AppRouterError {
  /// Creates the error.
  DisposedAppRouterError();

  @override
  String get message =>
      'This AppRouter was disposed: it cannot navigate any more.\n'
      'Cancel the timers and subscriptions that navigate when you dispose '
      'of the router.';
}

/// The `redirect` of the router kept sending [uri] elsewhere, more than
/// [maxRedirects] times in a row.
final class RedirectLoopError extends AppRouterError {
  /// The location the redirects started from.
  final Uri uri;

  /// How many redirects in a row the router allows.
  final int maxRedirects;

  /// Creates the error for [uri], redirected more than [maxRedirects]
  /// times.
  RedirectLoopError({required this.uri, required this.maxRedirects});

  @override
  String get message =>
      'The redirect of AppRouter sent $uri more than $maxRedirects times in '
      'a row: it loops.';
}

/// A generated method was given a path parameter whose text a URL cannot
/// hold: empty, `.` or `..`.
///
/// A URL drops such a segment, so the location would open another screen
/// or none. Give a value with text, or make the parameter nullable so that
/// it goes in the query, where any text is kept.
final class UnwritablePathValueError extends AppRouterError {
  /// The text of the value.
  final String text;

  /// Creates the error for the path parameter whose text is [text].
  UnwritablePathValueError(this.text);

  @override
  String get message =>
      'A path parameter cannot be "$text": a URL drops an empty, "." or ".." '
      'segment. Give a value with text, or make the parameter nullable so '
      'that it goes in the query.';
}
