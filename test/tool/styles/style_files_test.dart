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

import 'package:fiber_app_spec/fiber_app_spec.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../tool/styles/style_files.dart';

void main() {
  test('the facets, their mixins, FacetKind and the styles are what fiber_app_spec describes', () {
    // Arrange
    final styles = StyleFiles(spec: Spec.current, root: Directory.current.path);

    // Act
    final files = styles.render();

    // Assert
    expect(styles.faults, isEmpty);
    for (final MapEntry(key: path, value: source) in files.entries) {
      expect(File(path).readAsStringSync(), source, reason: '$path: run dart run tool/generate_styles.dart');
    }
  });

  test('a facet of the description is written with its mixin and exported', () {
    // Arrange
    final styles = StyleFiles(spec: Spec.current, root: Directory.current.path);

    // Act
    final files = styles.render();

    // Assert
    expect(
      files.keys,
      containsAll(<String>[
        'lib/src/widgets/facets/box/sizing/sizing_facet.dart',
        'lib/src/widgets/facets/box/sizing/has_sizing.dart',
        'lib/src/widgets/style/core/facet_kind.dart',
        'lib/src/widgets/surface/surface_style.dart',
      ]),
    );
    expect(
      files['lib/src/libraries/common_api.dart'],
      contains("export 'package:fiber_app/src/widgets/facets/box/sizing/has_sizing.dart';"),
    );
  });

  test('a composed style extends ComposedStyle of the enum of its parts, and merges and lists each part', () {
    // Arrange
    final styles = StyleFiles(spec: Spec.current, root: Directory.current.path);

    // Act
    final source = styles.render()['lib/src/widgets/raw/control/styles/switch_style.dart']!;

    // Assert
    expect(source, isNot(contains('enum SwitchPart')));
    expect(source, contains("import 'package:fiber_app/src/widgets/raw/control/styles/switch_part.dart';"));
    expect(source, contains('final class SwitchStyle extends ComposedStyle<SwitchPart>'));
    expect(source, contains('  final ControlPartStyle? track;'));
    expect(source, contains('track: track?.merge(other.track) ?? other.track,'));
    expect(source, contains('if (track case final track?) Part<SwitchPart>(name: SwitchPart.track, style: track),'));
    expect(source, contains("import 'package:fiber_app/src/widgets/style/core/part.dart';"));
    expect(source, isNot(contains("import 'package:fiber_app/src/widgets/style/core/style.dart';")));
  });

  test('the enum of the parts of a composed style has a file of its own, exported by the library', () {
    // Arrange
    final styles = StyleFiles(spec: Spec.current, root: Directory.current.path);

    // Act
    final files = styles.render();

    // Assert
    final source = files['lib/src/widgets/raw/control/styles/switch_part.dart']!;
    expect(source, contains('enum SwitchPart {'));
    expect(source, contains('  track,'));
    expect(source, isNot(contains('import ')));
    expect(
      files['lib/src/libraries/common_api.dart'],
      contains("export 'package:fiber_app/src/widgets/raw/control/styles/switch_part.dart';"),
    );
  });
}
