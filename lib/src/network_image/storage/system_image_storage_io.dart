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

import 'package:fiber_app/src/network_image/download/http/image_http_client.dart';
import 'package:fiber_app/src/network_image/storage/files/file_image_storage.dart';
import 'package:fiber_app/src/network_image/storage/image_storage.dart';
import 'package:meta/meta.dart';
import 'package:path_provider/path_provider.dart';

/// The name of the folder of the files, inside the cache folder of the app.
///
/// It keeps the name the package had before it was renamed, so that the
/// files an app already holds stay where the entries of the table expect
/// them.
const String _folderName = 'network_media_cache';

/// The storage of a device: files in `network_media_cache/`, inside the
/// folder the system may empty when it runs out of space, so that the
/// images never count as data of the user in a backup.
@internal
ImageStorage systemImageStorage(ImageHttpClient client) =>
    FileImageStorage(_folder);

Future<Directory> _folder() async {
  final cache = await getApplicationCacheDirectory();
  return Directory('${cache.path}${Platform.pathSeparator}$_folderName');
}
