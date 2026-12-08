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

import 'package:flutter/foundation.dart';

/// `#3      CartVM.toggle (package:app/cart_vm.dart:42:5)` (VM).
final _vmFrame = RegExp(r'^#\d+\s+(.+?) \((.+)\)$');

/// `package:app/cart_vm.dart 42:5     toggle` (web, as printed by the
/// Flutter web test runner and by `package:stack_trace`).
final _webFrame = RegExp(r'^(\S+)\s+(\d+:\d+)\s+(.+)$');

/// `at CartVM.toggle (http://localhost/cart_vm.dart.js:42:5)` (raw
/// JavaScript, Chrome).
final _jsFrame = RegExp(r'^at (?:async )?(.+?) \((.+)\)$');

/// The VM frame number at the start of a line: `#3      `.
final _frameNumber = RegExp(r'^#\d+\s+');

/// The most frames [debugNotifyFrames] keeps.
const _maxFrames = 5;

/// A stack frame: the member, its location (`uri:line:column`), and whether
/// the line could be parsed (otherwise `member` is the raw line and
/// `location` is empty).
@immutable
final class _Frame {
  /// The member that runs, for example `CartVM.toggle`.
  final String member;

  /// Where the member runs, `uri:line:column`, or empty.
  final String location;

  /// Whether the line could be parsed.
  final bool parsed;

  /// The frame of [member] at [location], [parsed] or not.
  const _Frame({
    required this.member,
    required this.location,
    required this.parsed,
  });
}

/// The method that called `notifyListeners()`, read from [stack], as
/// `CartVM.toggle (cart_vm.dart:42:5)`, or `<unknown>`.
///
/// Use it to name the line that notified, in a listener or an override of
/// `notifyListeners`:
///
/// ```dart
/// @override
/// void notifyListeners() {
///   debugPrint('notify from ${debugNotifyOrigin(StackTrace.current)}');
///   super.notifyListeners();
/// }
/// ```
String debugNotifyOrigin(StackTrace stack) {
  final frames = debugNotifyFrames(stack);
  return frames.isEmpty ? '<unknown>' : frames.first;
}

/// The callers of `notifyListeners()` in [stack], nearest first, at most 5,
/// formatted as `Member (file.dart:line:column)`.
///
/// The notify itself and the SDK are left out. On the web, members have no
/// class: `toggle (cart_vm.dart:42:5)`.
@internal
List<String> debugNotifyFrames(StackTrace stack) {
  final frames = <String>[];
  var isAfterNotify = false;
  for (final rawLine in stack.toString().split('\n')) {
    final line = rawLine.trim();
    if (line.isEmpty ||
        line == '<asynchronous suspension>' ||
        line.startsWith('=====')) {
      continue;
    }
    final frame = _parseFrame(line);
    if (_isNotifyFrame(frame)) {
      isAfterNotify = true;
      continue;
    }
    if (!isAfterNotify || _isSkippedCallerFrame(frame: frame, line: line)) {
      continue;
    }
    final file = frame.location.split('/').last;
    frames.add(frame.parsed ? '${frame.member} ($file)' : line);
    if (frames.length == _maxFrames) break;
  }
  return frames;
}

/// The frame of [stackTrace] that called `notifyListeners()`, with its full
/// location: `ProviderServer.<anonymous closure> (package:app/server.dart:12:7)`.
///
/// It keeps the whole URI, for the warning of a notify after dispose.
@internal
String debugNotifyCallSite(StackTrace stackTrace) {
  final frames = stackTrace
      .toString()
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .toList();
  // The first notifyListeners frame is the one that warned; overrides
  // calling super are consecutive notifyListeners frames.
  final notify = frames.indexWhere(
    (frame) => frame.contains('notifyListeners'),
  );
  var caller = notify + 1;
  while (caller < frames.length && frames[caller].contains('notifyListeners')) {
    caller++;
  }
  if (notify < 0 || caller >= frames.length) {
    return frames.isEmpty ? '<unknown>' : frames.first;
  }
  final frame = frames[caller];
  if (_webFrame.firstMatch(frame) case final web?) {
    return '${web.group(3)?.trim()} (${web.group(1)}:${web.group(2)})';
  }
  return frame.replaceFirst(_frameNumber, '');
}

_Frame _parseFrame(String line) {
  // A group of a pattern that matched is never null: interpolating it reads
  // it without a null check.
  if (_vmFrame.firstMatch(line) case final match?) {
    return _Frame(
      member: '${match.group(1)}',
      location: '${match.group(2)}',
      parsed: true,
    );
  }
  if (_webFrame.firstMatch(line) case final match?) {
    return _Frame(
      member: '${match.group(3)}'.trim(),
      location: '${match.group(1)}:${match.group(2)}',
      parsed: true,
    );
  }
  if (_jsFrame.firstMatch(line) case final match?) {
    return _Frame(
      member: '${match.group(1)}',
      location: '${match.group(2)}',
      parsed: true,
    );
  }
  return _Frame(member: line, location: '', parsed: false);
}

/// Whether [frame] is part of the notify itself: this package's listener,
/// `ChangeNotifier`, or an override of `notifyListeners()`.
bool _isNotifyFrame(_Frame frame) {
  final _Frame(:member, :location) = frame;
  return location.contains('fiber_app/src/state/debug/') ||
      location.contains('fiber_app/src/state/propagation/') ||
      location.contains('foundation/change_notifier.dart') ||
      member == 'notifyListeners' ||
      member.endsWith('.notifyListeners') ||
      member.endsWith('[notifyListeners]');
}

/// Whether [frame], a caller of `notifyListeners()`, is left out: an SDK
/// internal (on the web, a tear-off trampoline), or a web frame without
/// location.
bool _isSkippedCallerFrame({required _Frame frame, required String line}) {
  final location = frame.location;
  if (location.startsWith('dart:') || location.startsWith('dart-sdk/')) {
    return true;
  }
  return !frame.parsed &&
      (line.startsWith('package:') ||
          line.startsWith('dart:') ||
          line.startsWith('dart-sdk/'));
}
