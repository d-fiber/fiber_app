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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../analytika/support/read_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() {
    AnalytikaCapture.stop();
    AnalytikaCapture.configure();
  });

  group('configure', () {
    test('a capture never configured starts every part', () {
      // Act
      AnalytikaCapture.start();

      // Assert
      expect(AnalytikaCapture.running.value, CapturePart.every);
    });

    test('start starts the parts of configure', () {
      // Arrange
      AnalytikaCapture.configure(
        parts: [CapturePart.screens, CapturePart.taps],
      );

      // Act
      AnalytikaCapture.start();

      // Assert
      expect(AnalytikaCapture.running.value, {
        CapturePart.screens,
        CapturePart.taps,
      });
    });

    test('the parts given to start win over the ones of configure', () {
      // Arrange
      AnalytikaCapture.configure(parts: [CapturePart.screens]);

      // Act
      AnalytikaCapture.start(parts: {CapturePart.frames});

      // Assert
      expect(AnalytikaCapture.running.value, {CapturePart.frames});
    });

    test('configure while a part runs is refused and changes nothing', () {
      // Arrange
      AnalytikaCapture.configure(parts: [CapturePart.screens]);
      AnalytikaCapture.frames.start();

      // Act
      void configure() => AnalytikaCapture.configure(parts: [CapturePart.taps]);

      // Assert
      expect(
        configure,
        throwsA(
          isA<AnalytikaCaptureException>().having(
            (error) => error.code,
            'code',
            AnalytikaCaptureErrorCode.alreadyRunning,
          ),
        ),
      );
      AnalytikaCapture.stop();
      AnalytikaCapture.start();
      expect(AnalytikaCapture.running.value, {CapturePart.screens});
    });

    test('configure after stop applies to the next start', () {
      // Arrange
      AnalytikaCapture.start();
      AnalytikaCapture.stop();

      // Act
      AnalytikaCapture.configure(parts: [CapturePart.fields]);
      AnalytikaCapture.start();

      // Assert
      expect(AnalytikaCapture.running.value, {CapturePart.fields});
    });
  });

  group('the capture', () {
    test('gives whether it runs', () async {
      // Arrange
      final heard = Heard(AnalytikaCapture.isRunning.stream);
      await settle();

      // Act
      AnalytikaCapture.start();
      await settle();
      AnalytikaCapture.start();
      await settle();
      AnalytikaCapture.stop();
      await settle();

      // Assert
      expect(heard.values, [false, true, false]);
      await heard.cancel();
    });
    test('gives the running parts once per burst of changes', () async {
      // Arrange
      final heard = Heard(AnalytikaCapture.running.stream);
      await settle();

      // Act
      AnalytikaCapture.taps.start();
      AnalytikaCapture.scrolls.start();
      await settle();
      AnalytikaCapture.stop();
      AnalytikaCapture.taps.start();
      AnalytikaCapture.scrolls.start();
      await settle();
      AnalytikaCapture.stop();
      await settle();

      // Assert
      expect(heard.values, [
        <CapturePart>{},
        {CapturePart.taps, CapturePart.scrolls},
        <CapturePart>{},
      ]);
      await heard.cancel();
    });

    test('gives each listener of a part its own results', () async {
      // Arrange
      final isRunning = AnalytikaCapture.taps.isRunning;
      final first = Heard(isRunning.stream);
      final second = Heard(isRunning.stream);
      await settle();

      // Act
      AnalytikaCapture.taps.start();
      await settle();
      AnalytikaCapture.taps.stop();
      await settle();

      // Assert
      expect(first.values, [false, true, false]);
      expect(second.values, [false, true, false]);
      await first.cancel();
      await second.cancel();
    });
  });
}
