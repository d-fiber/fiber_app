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

import 'dart:async';

import 'package:clock/clock.dart';
import 'package:fiber_analytika/recording.dart';
import 'package:fiber_app/src/analytika/analytika_capture.dart';
import 'package:fiber_app/src/analytika/capture/capture_part.dart';
import 'package:fiber_app/src/analytika/capture_state.dart';
import 'package:fiber_app/src/analytika/screen/section/screen_scanner.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// The one widget an app places at its top, around its `MaterialApp`, so
/// that Analytika follows each screen with no code in the views.
///
/// Use it to learn what users actually see of a screen: which sections
/// they reach, how far they scroll, and where errors show up.
///
/// ```dart
/// runApp(AnalytikaRoot(child: MaterialApp.router(routerConfig: router)));
/// ```
///
/// On the screen on top, it follows:
///
/// - the sections: each widget inside a scrollable or a column that
///   carries a `ValueKey<String>`, a `Semantics` label or an
///   `AnalytikaName`, seen once it shows enough for long enough, as the
///   `sections` of `AnalytikaCapture.configure` say;
/// - the depth of each scrollable, and the first scroll of the user;
/// - the keyboard of the system coming up;
/// - the snack bars shown and the errors appearing under text fields,
///   counted, never their text.
///
/// The navigator still needs an `AnalytikaNavigatorObserver`, which every
/// `AppRouter` gets after the `runApp` of fiber_app, to tell which screen is
/// on top. It starts the capture when no part runs, and stops what it
/// started when it leaves the tree. It takes no option: what it records,
/// the parameters it leaves out and when a section counts as seen come
/// from `AnalytikaCapture.configure`, every part and each default when
/// `main` never calls it. Nothing is recorded without the consent, a
/// stopped part records nothing, and nothing inside an `AnalytikaIgnore`
/// is measured.
///
/// It changes nothing in the layout or in the gestures of [child].
final class AnalytikaRoot extends StatefulWidget {
  /// The app.
  final Widget child;

  /// Follows the screens of the app [child].
  const AnalytikaRoot({required this.child, super.key});

  @override
  State<AnalytikaRoot> createState() => _AnalytikaRootState();
}

final class _AnalytikaRootState extends State<AnalytikaRoot>
    with WidgetsBindingObserver {
  final ScreenScanner _scanner = ScreenScanner();
  bool _startedCapture = false;
  Timer? _scanTimer;
  Timer? _seenTimer;
  bool _isScanScheduled = false;
  DateTime? _lastScanAt;
  Route<Object?>? _scannedRoute;
  bool _isKeyboardUp = false;

  @override
  void initState() {
    super.initState();
    if (!AnalytikaCapture.isRunning.value) {
      AnalytikaCapture.start();
      _startedCapture = true;
    }
    CaptureState.scans.addListener(_requestScan);
    WidgetsBinding.instance
      ..addObserver(this)
      ..addTimingsCallback(_onTimings);
    _isKeyboardUp = _keyboardIsUp();
    _requestScan();
  }

  @override
  void dispose() {
    _scanTimer?.cancel();
    _seenTimer?.cancel();
    CaptureState.scans.removeListener(_requestScan);
    WidgetsBinding.instance
      ..removeObserver(this)
      ..removeTimingsCallback(_onTimings);
    if (_startedCapture) {
      AnalytikaCapture.stop();
    }
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    final isUp = _keyboardIsUp();
    if (isUp && !_isKeyboardUp && CaptureState.captures(CapturePart.fields)) {
      AnalytikaRecording.keyboardShown();
    }
    _isKeyboardUp = isUp;
    _requestScan();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _requestScan();
    }
  }

  @override
  Widget build(BuildContext context) => NotificationListener<Notification>(
    onNotification: _onNotification,
    child: widget.child,
  );

  bool _onNotification(Notification notification) {
    switch (notification) {
      case ScrollNotification():
        _onScroll(notification);
      case ScrollMetricsNotification() || SizeChangedLayoutNotification():
        _requestScan();
      default:
        return false;
    }
    return false;
  }

  void _onScroll(ScrollNotification notification) {
    final context = notification.context;
    final scrollable = context?.findAncestorStateOfType<ScrollableState>();
    final name = scrollable == null
        ? null
        : _scanner.nameOf(scrollable: scrollable, root: _routeRoot());
    if (name != null) {
      if (notification is ScrollStartNotification &&
          notification.dragDetails != null) {
        CaptureState.interacted();
      }
      final metrics = notification.metrics;
      if (notification is ScrollUpdateNotification &&
          CaptureState.captures(CapturePart.scrolls) &&
          metrics.hasContentDimensions &&
          metrics.maxScrollExtent > metrics.minScrollExtent) {
        final percent =
            ((metrics.pixels - metrics.minScrollExtent) /
                    (metrics.maxScrollExtent - metrics.minScrollExtent) *
                    100)
                .clamp(0, 100)
                .round();
        AnalytikaRecording.scrolledIn(
          scrollable: name,
          percent: percent,
          isVertical: metrics.axis == Axis.vertical,
        );
      }
    }
    _requestScan();
  }

  void _onTimings(List<FrameTiming> timings) => _requestScan();

  /// Asks for a measure, at most once per scan interval.
  void _requestScan() {
    if (!mounted || _scanTimer != null || _isScanScheduled) return;
    final last = _lastScanAt;
    final interval = CaptureState.sectionOptions.scanInterval;
    final since = last == null ? interval : clock.now().difference(last);
    final delay = since >= interval ? Duration.zero : interval - since;
    _scanTimer = Timer(delay, _runScan);
  }

  /// Measures at the end of the next frame when one is coming, so that the
  /// layout is done, and now otherwise.
  void _runScan() {
    _scanTimer = null;
    if (!mounted) return;
    if (SchedulerBinding.instance.hasScheduledFrame) {
      _isScanScheduled = true;
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _isScanScheduled = false;
        _scan();
      });
    } else {
      _scan();
    }
  }

  void _scan() {
    if (!mounted) return;
    final route = AnalytikaRecording.screen?.route;
    if (!identical(route, _scannedRoute)) {
      _scannedRoute = route;
      _scanner.reset();
    }
    if (!AnalytikaRecording.isScreenVisible) return;
    _lastScanAt = clock.now();
    final root = _routeRoot() ?? context as Element;
    final scan = _scanner.scan(
      root: root,
      visibleFraction: CaptureState.sectionOptions.visibleFraction,
      maxSections: CaptureState.sectionOptions.maxSections,
    );
    for (var i = 0; i < scan.snackBars; i++) {
      AnalytikaRecording.snackBarShown();
    }
    for (var i = 0; i < scan.fieldErrors; i++) {
      AnalytikaRecording.fieldErrorShown();
    }
    final untilNextSeen = CaptureState.measureSections(scan.visible);
    _seenTimer?.cancel();
    _seenTimer = untilNextSeen == null
        ? null
        : Timer(untilNextSeen, () {
            _seenTimer = null;
            _requestScan();
          });
  }

  /// The element of the content of the route on top, `null` when no
  /// observer told one.
  Element? _routeRoot() => switch (AnalytikaRecording.screen?.route) {
    final ModalRoute<Object?> route => route.subtreeContext as Element?,
    _ => null,
  };

  bool _keyboardIsUp() {
    final dispatcher = WidgetsBinding.instance.platformDispatcher;
    final view = firstViewOf(dispatcher);
    return view != null && view.viewInsets.bottom > 0;
  }
}
