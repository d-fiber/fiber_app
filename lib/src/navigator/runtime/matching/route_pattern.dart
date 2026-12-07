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

import 'package:fiber_parity/parity.dart';
import 'package:flutter/foundation.dart';

/// A path with parameters, like `/shop/product/:id`, matched against the
/// path of a URL.
///
/// Each `:name` matches one segment of the path; the rest must be equal.
@immutable
final class RoutePattern with Parity {
  static final RegExp _parameter = RegExp(r':(\w+)');

  /// The pattern itself.
  final String path;
  @ParityIgnore()
  final List<String> _parameters = [];
  @ParityIgnore()
  late final RegExp _regExp;

  /// The pattern [path], starting with `/`.
  RoutePattern(this.path) {
    final buffer = StringBuffer('^');
    var start = 0;
    for (final match in _parameter.allMatches(path)) {
      buffer.write(RegExp.escape(path.substring(start, match.start)));
      final name = match[1] ?? '';
      buffer.write('(?<$name>[^/]+)');
      _parameters.add(name);
      start = match.end;
    }
    buffer
      ..write(RegExp.escape(path.substring(start)))
      ..write(r'/?$');
    _regExp = RegExp(buffer.toString());
  }

  /// The names of the parameters, in the order of the path.
  List<String> get parameters => List.unmodifiable(_parameters);

  /// The parameters of [location] when it matches this pattern, decoded,
  /// `null` when it does not match.
  ///
  /// A parameter with a broken escape (`%E0`, which is not UTF-8) does not
  /// match either: the location then shows the not found screen instead of
  /// failing.
  Map<String, String>? match(String location) {
    final match = _regExp.firstMatch(location);
    if (match == null) return null;
    final parameters = <String, String>{};
    for (final name in _parameters) {
      final value = _decoded(match.namedGroup(name) ?? '');
      if (value == null) return null;
      parameters[name] = value;
    }
    return parameters;
  }

  /// [segment] decoded, `null` when its escapes are broken.
  static String? _decoded(String segment) {
    try {
      return Uri.decodeComponent(segment);
    } on FormatException {
      return null;
    }
  }

  @override
  void props(ParityProps props) => props..value('path', path);
}
