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

import 'package:fiber_app/src/media/assets/bytes/asset_bytes.dart';
import 'package:fiber_parity/parity.dart';
import 'package:flutter/services.dart';

/// A file of the app that no other typed asset reads, such as a video, a
/// PDF or a model for a machine learning library: its getter loads its
/// bytes.
///
/// The bytes come as a [Uint8List], the type the packages that take a
/// file in memory expect (a PDF viewer, a video player, `Image.memory`):
///
/// ```dart
/// final bytes = await Assets.docs.terms.bytes();
/// pdfViewer.open(bytes);
/// ```
///
/// [path] still gives the path, for an API that takes one.
final class GenAssetBinary with Parity {
  /// The file, from the root of the app (`assets/docs/terms.pdf`).
  final String path;

  /// The file at [path].
  const GenAssetBinary(this.path);

  /// Loads the bytes of this file from [bundle], the bundle of the app
  /// when not given, as a test may give its own.
  ///
  /// Throws a `FlutterError` when the bundle does not hold the file.
  Future<Uint8List> bytes({AssetBundle? bundle}) =>
      loadAssetBytes(path: path, bundle: bundle);

  @override
  void props(ParityProps props) => props.value('path', path);
}
