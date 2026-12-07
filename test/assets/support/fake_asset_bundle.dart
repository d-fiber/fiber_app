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

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// A one pixel PNG image, as an asset of [FakeAssetBundle].
final List<int> onePixelPng = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR4nGP4z8DwHwAFAAH/iZk9HQAAAABJRU5ErkJggg==',
);

/// A small SVG image, as an asset of [FakeAssetBundle].
const String squareSvg =
    '<svg xmlns="http://www.w3.org/2000/svg" width="10" height="10"> '
    '<rect width="10" height="10" fill="#ff0000"/></svg>';

/// A bundle that holds only the assets a test gives it, by path.
final class FakeAssetBundle extends CachingAssetBundle {
  /// The bytes of each asset, by path.
  final Map<String, List<int>> _assets;

  /// A bundle holding [assets], the bytes of each by path.
  FakeAssetBundle(Map<String, List<int>> assets) : _assets = assets;

  /// A bundle holding [texts], each encoded in UTF-8, by path.
  FakeAssetBundle.texts(Map<String, String> texts)
    : _assets = {
        for (final MapEntry(key: path, value: text) in texts.entries)
          path: utf8.encode(text),
      };

  @override
  Future<ByteData> load(String key) async {
    if (key == 'AssetManifest.bin') return _manifest;
    final bytes = _assets[key];
    if (bytes == null) throw FlutterError('Unable to load asset: "$key".');
    return ByteData.sublistView(Uint8List.fromList(bytes));
  }

  /// The manifest of the assets, as `Image.asset` reads it to pick the
  /// resolution of an image: each asset is its only variant.
  ByteData get _manifest =>
      const StandardMessageCodec().encodeMessage(<String, Object>{
        for (final path in _assets.keys)
          path: [
            <String, Object>{'asset': path},
          ],
      }) ??
      ByteData(0);
}
