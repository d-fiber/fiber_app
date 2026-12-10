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

import 'package:fiber_app/src/media/assets/errors/gen_asset_exception.dart';
import 'package:flutter/services.dart';

/// The byte order mark some editors write at the start of a file.
const String _byteOrderMark = '\uFEFF';

/// The text of the asset at [path], loaded from [bundle], the bundle of
/// the app when not given, without the byte order mark an editor may have
/// written first.
///
/// Throws a `FlutterError` when the bundle does not hold the asset.
Future<String> loadAssetText({required String path, AssetBundle? bundle}) async {
  final text = await (bundle ?? rootBundle).loadString(path);
  return text.startsWith(_byteOrderMark) ? text.substring(1) : text;
}

/// The JSON of the asset at [path], loaded from [bundle] as
/// [loadAssetText] loads it, then decoded.
///
/// Throws a [GenAssetException] that names the line at fault when the
/// text is not valid JSON, and a `FlutterError` when the bundle does not
/// hold the asset.
Future<Object?> loadAssetJson({required String path, AssetBundle? bundle}) async => decodeAssetJson(
  path: path,
  text: await loadAssetText(path: path, bundle: bundle),
);

/// The JSON [text] of the asset at [path], decoded.
///
/// Throws a [GenAssetException] that names the line at fault when [text]
/// is not valid JSON.
Object? decodeAssetJson({required String path, required String text}) {
  try {
    return jsonDecode(text);
  } on FormatException catch (cause) {
    throw GenAssetException.invalidJson(path: path, cause: cause);
  }
}
