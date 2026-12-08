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

import 'package:analyzer/dart/analysis/analysis_context.dart';
import 'package:analyzer/dart/analysis/analysis_context_collection.dart';
import 'package:analyzer/dart/analysis/results.dart';
import 'package:analyzer/diagnostic/diagnostic.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

/// A package `app` on disk that depends on the real `fiber_app`, resolved
/// by the analyzer, to read what a file of an app may call.
final class _AppPackage {
  final String root;
  final AnalysisContext context;

  const _AppPackage({required this.root, required this.context});

  static Future<_AppPackage> create() async {
    final root = (await Directory.systemTemp.createTemp('provider_log'))
        .resolveSymbolicLinksSync();
    final source = File('.dart_tool/package_config.json');
    final json = jsonDecode(source.readAsStringSync()) as Map<String, Object?>;
    final packages = <Map<String, Object?>>[
      for (final package
          in (json['packages']! as List<Object?>).cast<Map<String, Object?>>())
        <String, Object?>{
          ...package,
          'rootUri': '${source.absolute.uri.resolve('${package['rootUri']}')}',
        },
      <String, Object?>{'name': 'app', 'rootUri': '../', 'packageUri': 'lib/'},
    ];
    File(p.join(root, '.dart_tool', 'package_config.json'))
      ..createSync(recursive: true)
      ..writeAsStringSync(
        jsonEncode(<String, Object?>{'configVersion': 2, 'packages': packages}),
      );
    File(p.join(root, 'pubspec.yaml')).writeAsStringSync('name: app\n');
    final flutter = packages.firstWhere(
      (package) => package['name'] == 'flutter',
    );
    final sdk = p.join(
      p.fromUri(Uri.parse('${flutter['rootUri']}')),
      '..',
      '..',
      'bin',
      'cache',
      'dart-sdk',
    );
    final collection = AnalysisContextCollection(
      includedPaths: <String>[root],
      sdkPath: p.normalize(sdk),
    );
    return _AppPackage(root: root, context: collection.contextFor(root));
  }

  /// The errors of `lib/<name>.dart` holding [code].
  Future<List<String>> errorsOf({
    required String name,
    required String code,
  }) async {
    final path = p.join(root, 'lib', '$name.dart');
    File(path)
      ..createSync(recursive: true)
      ..writeAsStringSync(code);
    context.changeFile(path);
    await context.applyPendingFileChanges();
    final result = await context.currentSession.getErrors(path);
    if (result is! ErrorsResult) return <String>['$result'];
    return <String>[
      for (final diagnostic in result.diagnostics)
        if (diagnostic.severity == Severity.error) diagnostic.message,
    ];
  }
}

/// A provider of the app whose method `write` runs [body].
String _provider(String body) =>
    '''
import 'package:fiber_app/fiber_app.dart';

final class CartProvider extends ProviderNotifier<int> {
  CartProvider() : super(0);

  void write() {
    $body
  }
}
''';

void main() {
  late _AppPackage app;

  setUpAll(() async => app = await _AppPackage.create());
  tearDownAll(() => Directory(app.root).deleteSync(recursive: true));

  test('the log of a provider offers its groups of messages', () async {
    // Act
    final errors = await app.errorsOf(
      name: 'groups',
      code:
          '''
${_provider('log.cart.paid(items: 3);')}

@LogMessages(tag: 'cart')
abstract final class CartLogs {
  @InfoLog('Cart paid: {items} items.')
  void paid({required int items});
}

extension CartLogsExtension on LogGroups {
  CartLogs get cart => const _CartLogsWriter();
}

final class _CartLogsWriter extends LogGroupWriter implements CartLogs {
  const _CartLogsWriter() : super('cart');

  @override
  void paid({required items}) => super.writeInfo(
    message: 'Cart paid: \${items} items.',
    data: <String, Object?>{'items': items},
  );
}
''',
    );

    // Assert
    expect(errors, isEmpty);
  });

  test('the log of a provider writes no free text', () async {
    // Act
    final errors = await app.errorsOf(
      name: 'free_text',
      code: _provider('''
log.trace(message: 'Cart read.');
    log.debug(message: 'Cart read.');
    log.info(message: 'Cart paid.');
    log.warning(message: 'Cart late.');
    log.error(message: 'Cart lost.');
    log.fatal(message: 'Cart broken.');
    log.tag;'''),
    );

    // Assert
    expect(errors, <String>[
      for (final member in <String>[
        'trace',
        'debug',
        'info',
        'warning',
        'error',
        'fatal',
        'tag',
      ])
        "The member '$member' isn't defined for the type 'LogGroups'.",
    ]);
  });

  test('an app cannot build a writer of its own', () async {
    // Act
    final errors = await app.errorsOf(
      name: 'own_writer',
      code: '''
import 'package:fiber_app/fiber_app.dart';

void write() => const LogWriter().info(message: 'Cart paid.');
''',
    );

    // Assert
    expect(errors, hasLength(1));
    expect(errors.single, contains('LogWriter'));
  });
}
