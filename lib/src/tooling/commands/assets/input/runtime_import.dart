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

import 'package:fiber_app/src/tooling/shared/project/entry_library.dart';

/// The library a mobile Fiber app imports everything from, which exports
/// the typed assets, as the libraries of the other families do.
const String appLibrary = 'package:fiber_app/mobile.dart';

/// The library the generated file imports `GenAssetImage` and the other
/// typed assets from.
///
/// [option] is the value of `--import`, which wins when given, for an app
/// whose design package re-exports the typed assets. Without it, the
/// generated file imports the library of the family [pubspec], the text of
/// the `pubspec.yaml` of the app, names under `fiber: family:`, the one
/// library a Fiber app may import, [appLibrary] when it names none:
///
/// ```dart
/// runtimeImportOf(null, pubspec: 'name: shop\nfiber:\n  family: web\n'); // package:fiber_app/web.dart
/// runtimeImportOf(null); // package:fiber_app/mobile.dart
/// ```
String runtimeImportOf({required String? option, String? pubspec}) => option ?? entryLibraryOf(pubspec);
