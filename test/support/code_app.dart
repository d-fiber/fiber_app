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

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

/// The few classes of Flutter the commands of the code read.
const String _flutter = '''
abstract class Widget {
  const Widget({Key? key});
}

class Key {
  const Key(String value);
}

abstract class StatelessWidget extends Widget {
  const StatelessWidget({super.key});
}
''';

/// The library an app imports, with the annotation of the views.
const String _fiberApp = '''
export 'package:flutter/widgets.dart';

final class NavigatorView {
  const NavigatorView({required String name, bool isInitial = false});
}
''';

/// An app in a temporary folder that holds [files], by path from its root,
/// and resolves `package:fiber_app/mobile.dart` and
/// `package:flutter/widgets.dart`, deleted after the test. Returns the
/// folder of the app.
String codeAppWith(Map<String, String> files) {
  final root = Directory.systemTemp.createTempSync('fiber_app_code_');
  addTearDown(() => root.deleteSync(recursive: true));
  void write({required String path, required String content}) => File(p.join(root.path, path))
    ..createSync(recursive: true)
    ..writeAsStringSync(content);
  write(path: 'flutter/lib/widgets.dart', content: _flutter);
  write(path: 'fiber_app/lib/mobile.dart', content: _fiberApp);
  write(path: 'app/pubspec.yaml', content: 'name: app\n');
  write(
    path: 'app/.dart_tool/package_config.json',
    content: jsonEncode(<String, Object>{
      'configVersion': 2,
      'packages': const <String>['app', 'fiber_app', 'flutter']
          .map<Object>(
            (name) => <String, String>{
              'name': name,
              'rootUri': name == 'app' ? '../' : p.toUri(p.join(root.path, name)).toString(),
              'packageUri': 'lib/',
            },
          )
          .toList(),
    }),
  );
  for (final MapEntry(key: path, value: code) in files.entries) {
    write(path: 'app/$path', content: code);
  }
  return p.join(root.path, 'app');
}
