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

import 'package:path/path.dart' as p;

/// Deletes the folders of the app at [project] that held one of
/// [deletedFiles] and no longer hold any file, hidden files (`.DS_Store`,
/// `.gitkeep`) aside, the deepest first, and returns them.
///
/// Only folders under [root] (`assets`) go, never [root] itself, never a
/// symbolic link, and never a folder the deletion did not empty, such as a
/// placeholder that only holds a `.gitkeep`. A folder that cannot be
/// deleted stays.
List<String> deleteEmptyFolders({
  required String project,
  required String root,
  required List<String> deletedFiles,
}) {
  final deleted = <String>[];
  for (final folder in _foldersOf(files: deletedFiles, root: root)) {
    final directory = Directory(p.join(project, folder));
    if (!directory.existsSync() ||
        FileSystemEntity.isLinkSync(directory.path) ||
        _holdsFiles(directory)) {
      continue;
    }
    try {
      directory.deleteSync(recursive: true);
      deleted.add(folder);
    } on FileSystemException {
      continue;
    }
  }
  return deleted;
}

/// Every folder under [root] that holds one of [files], at any depth, the
/// deepest first.
List<String> _foldersOf({required List<String> files, required String root}) {
  final folders = <String>{};
  for (final file in files) {
    for (
      var folder = p.posix.dirname(file);
      p.posix.isWithin(root, folder);
      folder = p.posix.dirname(folder)
    ) {
      folders.add(folder);
    }
  }
  return folders.toList()
    ..sort((first, second) => second.length.compareTo(first.length));
}

/// Whether [directory] holds a file or a link at any depth, hidden files
/// aside.
bool _holdsFiles(Directory directory) => directory
    .listSync(recursive: true, followLinks: false)
    .any(
      (entity) =>
          entity is Link ||
          (entity is File && !p.basename(entity.path).startsWith('.')),
    );
