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

import 'dart:io';

import 'package:fiber_app_lints/assets.dart';
import 'package:path/path.dart' as p;

/// The files to delete for [unused], in the app at [project]: each asset
/// followed by its resolution variants (`assets/images/2.0x/logo.png` for
/// `assets/images/logo.png`), as paths from the app.
///
/// The variant folders of each folder are listed once, however many of
/// its assets go.
List<AssetPath> filesToDelete({
  required String project,
  required List<AssetFile> unused,
}) {
  final variantFoldersByFolder = <String, List<String>>{};
  final files = <AssetPath>[];
  for (final asset in unused) {
    final folder = p.posix.dirname(asset.path);
    final name = p.posix.basename(asset.path);
    files.add(asset.path);
    final variantFolders = variantFoldersByFolder.putIfAbsent(
      folder,
      () => _variantFoldersIn(Directory(p.join(project, folder))),
    );
    for (final variantFolder in variantFolders) {
      if (File(p.join(project, folder, variantFolder, name)).existsSync()) {
        files.add(AssetPath(folder).child(variantFolder).child(name));
      }
    }
  }
  return files;
}

/// The names of the resolution variant folders (`2.0x`) right inside
/// [folder], sorted, none when [folder] does not exist.
List<String> _variantFoldersIn(Directory folder) {
  if (!folder.existsSync()) return const [];
  return [
    for (final entity in folder.listSync())
      if (entity is Directory && isVariantFolder(entity.path))
        p.basename(entity.path),
  ]..sort();
}
