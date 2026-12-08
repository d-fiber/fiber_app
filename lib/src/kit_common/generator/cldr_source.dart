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

import 'package:fiber_app/src/kit_common/generator/json_values.dart';

/// The release of Unicode CLDR every generator of the kit reads, so that
/// running a generator again gives the same files until this changes, and
/// the currencies of money and the phrases of format come from one
/// release.
const String cldrVersion = '49.0.0';

/// The JSON files of the release [cldrVersion] of Unicode CLDR, downloaded
/// from the `cldr-json` repository of the Unicode Consortium on GitHub.
///
/// Nothing of CLDR is kept in this repository: each generator downloads
/// the files it reads when it runs, from the folder of the release such as
/// `cldr-core/supplemental/likelySubtags.json`. Use one source for a whole
/// run, and [close] it at the end.
///
/// ```dart
/// final source = CldrSource();
/// try {
///   final likely = await source.likelySubtags(); // pt: pt-Latn-BR, ...
///   final data = await source.fetch('cldr-core/supplemental/currencyData.json');
/// } finally {
///   source.close();
/// }
/// ```
final class CldrSource {
  /// A source that downloads up to [connections] files at once.
  CldrSource({int connections = 6})
    : _client = HttpClient()..maxConnectionsPerHost = connections;

  final HttpClient _client;

  /// Where the files of the release are downloaded from.
  static const String _base =
      'https://raw.githubusercontent.com/unicode-org/cldr-json/$cldrVersion/cldr-json';

  /// The folders CLDR has data for, such as `pt` and `pt-PT`.
  Future<Set<String>> availableLocales() async {
    final json = await fetch('cldr-core/availableLocales.json');
    final root = jsonObjectOf(json['availableLocales']);
    return {for (final locale in jsonArrayOf(root['full'])) locale.toString()};
  }

  /// The likely full tag of each tag, such as `pt` to `pt-Latn-BR`.
  Future<Map<String, String>> likelySubtags() async {
    final json = await fetch('cldr-core/supplemental/likelySubtags.json');
    final subtags = jsonObjectOf(
      jsonObjectOf(json['supplemental'])['likelySubtags'],
    );
    return {
      for (final entry in subtags.entries) entry.key: entry.value.toString(),
    };
  }

  /// The JSON object of the file at [path] in the release, such as
  /// `cldr-core/supplemental/plurals.json`.
  ///
  /// Throws an [HttpException] when the file does not download.
  Future<Map<String, Object?>> fetch(String path) async {
    final request = await _client.getUrl(Uri.parse('$_base/$path'));
    final response = await request.close();
    if (response.statusCode != HttpStatus.ok) {
      await response.drain<void>();
      throw HttpException('${response.statusCode} for $path');
    }
    final body = await response.transform(utf8.decoder).join();
    return jsonObjectOf(jsonDecode(body));
  }

  /// Closes the connections, once the run downloaded what it needs.
  void close() => _client.close();
}
