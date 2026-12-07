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

import 'package:fiber_app/src/assets/types/errors/gen_asset_exception.dart';
import 'package:fiber_app/src/assets/types/file/asset_text.dart';
import 'package:fiber_app/src/assets/types/file/gen_asset_content.dart';
import 'package:fiber_parity/parity.dart';
import 'package:flutter/services.dart';

/// A JSON file of the app read into one of its models, whose `get()`
/// gives the model itself.
///
/// A JSON asset usually holds data the app has a model for: a catalog, a
/// list of countries, settings. Mapping the file to the model in
/// `pubspec.yaml` makes `get()` read it, with no cast and no `fromJson` to
/// call:
///
/// ```yaml
/// fiber_app:
///   assets:
///     json:
///       assets/data/shop.json:
///         model: Shop
///         import: package:services/services.dart
/// ```
///
/// ```dart
/// final shop = await Assets.data.shop.get(); // Shop
/// ```
///
/// The model is a `@Json` model, or any class whose `fromJson` takes an
/// `Object?`. A file holding an array gives a [GenAssetModelListFile]
/// instead.
final class GenAssetModelFile<M> with Parity {
  /// The file, from the root of the app (`assets/data/shop.json`).
  final String path;

  /// The `fromJson` of the model.
  final M Function(Object? json) _decode;

  /// The JSON file at [path], read by `decode`, the `fromJson` of the
  /// model.
  const GenAssetModelFile(this.path, {required this._decode});

  /// Loads the file from [bundle], the bundle of the app when not given,
  /// and reads it into its model.
  ///
  /// Throws a [GenAssetException] when the file is not valid JSON, or
  /// does not fit the model: its message names the key at fault, such as
  /// `assets/data/shop.json does not fit its model at products[2].price:
  /// expected a whole number, found "free" (String).`
  Future<M> get({AssetBundle? bundle}) async {
    final json = decodeAssetJson(
      path: path,
      text: await loadAssetText(path: path, bundle: bundle),
    );
    try {
      return _decode(json);
    } on Exception catch (cause, stackTrace) {
      Error.throwWithStackTrace(
        GenAssetException.jsonModelMismatch(path: path, cause: cause),
        stackTrace,
      );
    }
  }

  @override
  void props(ParityProps props) => props.value('path', path);
}

/// A JSON file of the app holding an array, each item read into one of its
/// models: `get()` gives the list of models.
///
/// ```dart
/// final products = await Assets.data.products.get(); // List<Product>
/// ```
///
/// It is what [GenAssetModelFile] gives for a file whose content is an
/// array, as the generator saw it.
final class GenAssetModelListFile<M> with Parity {
  /// The file, from the root of the app (`assets/data/products.json`).
  final String path;

  /// The `fromJson` of the model of each item.
  final M Function(Object? json) _decode;

  /// The JSON file at [path], each item read by `decode`, the `fromJson`
  /// of the model.
  const GenAssetModelListFile(this.path, {required this._decode});

  /// Loads the file from [bundle], the bundle of the app when not given,
  /// and reads each item into its model, in the order of the file.
  ///
  /// The list cannot be changed. Throws a [GenAssetException] when the
  /// file is not valid JSON, holds no array, or an item does not fit the
  /// model: its message names the item and the key at fault, such as
  /// `[2].price`.
  Future<List<M>> get({AssetBundle? bundle}) async {
    final items = GenAssetJson(
      path,
      value: decodeAssetJson(
        path: path,
        text: await loadAssetText(path: path, bundle: bundle),
      ),
    ).list;
    return List.unmodifiable([
      for (var index = 0; index < items.length; index++)
        _itemAt(index: index, json: items[index]),
    ]);
  }

  /// The model of the item at [index], whose JSON is [json].
  M _itemAt({required int index, required Object? json}) {
    try {
      return _decode(json);
    } on Exception catch (cause, stackTrace) {
      Error.throwWithStackTrace(
        GenAssetException.jsonModelMismatch(
          path: path,
          cause: cause,
          index: index,
        ),
        stackTrace,
      );
    }
  }

  @override
  void props(ParityProps props) => props.value('path', path);
}
