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
import 'dart:typed_data';

import 'package:fiber_app/mobile.dart';
import 'package:fiber_app/src/theme/families/mobile/standard_fonts.dart';
import 'package:fiber_app/testing.dart';
import 'package:flutter/services.dart' show StandardMessageCodec;
import 'package:flutter/widgets.dart' show Text;

import '../../../support/theme_values.dart';

const List<String> _variants = <String>[
  'Thin',
  'ExtraLight',
  'Light',
  'Regular',
  'Medium',
  'SemiBold',
  'Bold',
  'ExtraBold',
  'Black',
];

final class _InterFonts extends StandardFonts {
  const _InterFonts();

  @override
  ThemeFontFamily get family => FontFamily.inter;
}

final class _Interaction extends BaseInteraction {
  const _Interaction();
}

final class _InterTheme extends BaseTheme {
  const _InterTheme()
    : super(
        colors: const TestColors(),
        fonts: const _InterFonts(),
        interaction: const _Interaction(),
        transitions: const TestTransitions(),
      );
}

/// The files of Inter, as an app ships them in `assets/google_fonts/`, every
/// one of them a real font, so that Google Fonts loads them from the assets
/// and never asks the network.
List<String> _interFiles() => <String>[
  for (final variant in _variants) ...<String>[
    'assets/google_fonts/Inter-$variant.ttf',
    'assets/google_fonts/Inter-${variant == 'Regular' ? '' : variant}Italic.ttf',
  ],
];

/// Serves [files] and the manifest that lists them in place of the assets
/// of the package, for the rest of the test.
void _bundle({required WidgetTester tester, required List<String> files}) {
  final font = File('fonts/yaru/yaru_icons.otf').readAsBytesSync();
  final manifest = const StandardMessageCodec().encodeMessage(<String, Object>{
    for (final file in files)
      file: <Object>[
        <String, Object>{'asset': file},
      ],
  });
  tester.binding.defaultBinaryMessenger.setMockMessageHandler('flutter/assets', (message) async {
    final key = utf8.decode(message!.buffer.asUint8List(message.offsetInBytes, message.lengthInBytes));
    if (key == 'AssetManifest.bin') return manifest;
    if (files.contains(key)) return ByteData.sublistView(font);
    return null;
  });
  addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMessageHandler('flutter/assets', null));
}

AppRouter _router() => AppRouter(
  initialLocation: '/home',
  routes: [ViewRoute(path: '/home', view: Text, build: (_) => const Text('home'))],
);

void main() {
  testWidgets('pumpApp waits for the fonts of Google Fonts the app ships, so that none lands after the test', (
    tester,
  ) async {
    // Arrange
    _bundle(tester: tester, files: _interFiles());
    final router = _router();
    addTearDown(router.dispose);

    // Act
    await tester.pumpApp(App(router: router, title: () => 'Home', theme: const _InterTheme()));

    // Assert
    expect(find.text('home'), findsOneWidget);
    expect(tester.binding.transientCallbackCount, 0);
  });
}
