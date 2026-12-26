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

import 'package:fiber_app/mobile.dart';
import 'package:fiber_app/src/values/feedback/native/feedback_api.g.dart';
import 'package:fiber_app/src/values/feedback/native/native_feedback.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

final class _FakeHost extends FeedbackHostApi {
  final List<NativeHaptic> haptics = <NativeHaptic>[];
  final List<SoundMessage> sounds = <SoundMessage>[];
  bool isFailing = false;

  @override
  Future<void> playHaptic(NativeHaptic haptic) async {
    if (isFailing) throw PlatformException(code: 'channel-error');
    haptics.add(haptic);
  }

  @override
  Future<void> playSound(SoundMessage sound) async {
    if (isFailing) throw MissingPluginException();
    sounds.add(sound);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _FakeHost host;
  late List<String> flutterCalls;

  setUp(() {
    host = _FakeHost();
    feedbackHost = host;
    flutterCalls = <String>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        flutterCalls.add('${call.method} ${call.arguments}');
        return null;
      },
    );
  });

  tearDown(() {
    feedbackHost = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    );
  });

  test('every HapticKind reaches the device under its own name, with nothing played by Flutter', () async {
    // Act
    for (final kind in HapticKind.values) {
      await kind.play();
    }

    // Assert
    expect(host.haptics.map((haptic) => haptic.name), HapticKind.values.map((kind) => kind.name));
    expect(NativeHaptic.values, hasLength(HapticKind.values.length));
    expect(flutterCalls, isEmpty);
  });

  test('a host that fails lets Flutter play the nearest vibration', () async {
    // Arrange
    host.isFailing = true;

    // Act
    await HapticKind.toggleOn.play();

    // Assert
    expect(flutterCalls, <String>['HapticFeedback.vibrate HapticFeedbackType.mediumImpact']);
  });

  test('without a host, as off iOS and Android, Flutter plays the nearest vibration', () async {
    // Arrange
    feedbackHost = null;

    // Act
    await HapticKind.confirm.play();

    // Assert
    expect(flutterCalls, <String>['HapticFeedback.vibrate HapticFeedbackType.successNotification']);
  });

  test('a sound file of the app reaches the device with its volume and its silent mode', () async {
    // Act
    await const SoundRef.asset('assets/sounds/pop.wav').play(volume: 0.4, isSilentModeRespected: false);
    await const SoundRef.asset('assets/sounds/tick.wav').play();

    // Assert
    expect(host.sounds.map((sound) => '${sound.asset} ${sound.volume} ${sound.isSilentModeRespected}'), <String>[
      'assets/sounds/pop.wav 0.4 false',
      'assets/sounds/tick.wav 1.0 true',
    ]);
  });

  test('a host that fails to play a sound file stays quiet', () async {
    // Arrange
    host.isFailing = true;

    // Act
    await const SoundRef.asset('assets/sounds/pop.wav').play();

    // Assert
    expect(host.sounds, isEmpty);
    expect(flutterCalls, isEmpty);
  });

  test('a system sound plays through Flutter, never through the host', () async {
    // Act
    await const SoundRef.system(SystemSoundKind.click).play(volume: 0.2);

    // Assert
    expect(host.sounds, isEmpty);
    expect(flutterCalls, <String>['SystemSound.play SystemSoundType.click']);
  });
}
