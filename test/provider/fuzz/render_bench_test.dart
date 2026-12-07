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

// ignore_for_file: avoid_print, do_not_use_environment

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Whether the benchmarks run, with `--dart-define=BENCH=true`.
///
/// They compare the render-level widgets (`ProviderOpacity`,
/// `ProviderPaint`) and `ProviderBuilder.child` with the equivalent
/// `ProviderBuilder` rebuild, with 200 instances on screen and one notify
/// per frame that changes every value. `flutter test` runs in debug mode:
/// compare the numbers with each other, not with a release build.
const _enabled = bool.fromEnvironment('BENCH');

final class Model extends ChangeNotifier {
  int counter = 0;
  double opacity = 0.5;
  double progress = 0;

  void bump() {
    counter++;
    opacity = 0.2 + (counter % 7) / 10;
    progress = (counter % 100) / 100;
    notifyListeners();
  }
}

/// The widgets on screen.
const _instances = 200;

final class Heavy extends StatelessWidget {
  const Heavy({super.key});

  @override
  Widget build(BuildContext context) => Container(
    width: 40,
    height: 8,
    decoration: BoxDecoration(
      color: Colors.amber,
      borderRadius: BorderRadius.circular(3),
      boxShadow: const [BoxShadow(blurRadius: 2)],
    ),
    child: const Text('x', style: TextStyle(fontSize: 4)),
  );
}

final _bg = Paint()..color = const Color(0xFFDDDDDD);
final _fg = Paint()..color = const Color(0xFF2196F3);

void _bar({required double value, required Canvas canvas, required Size size}) {
  canvas
    ..drawRect(Offset.zero & size, _bg)
    ..drawRect(Offset.zero & Size(size.width * value, size.height), _fg);
}

final class _BarPainter extends CustomPainter {
  final double value;

  _BarPainter(this.value);

  @override
  void paint(Canvas canvas, Size size) =>
      _bar(value: value, canvas: canvas, size: size);

  @override
  bool shouldRepaint(_BarPainter oldDelegate) => oldDelegate.value != value;
}

Widget _screen({required Model m, required Widget Function(int i) item}) =>
    MaterialApp(
      home: Provider<Model>.value(
        value: m,
        builder: (context, provider, child) => Scaffold(
          body: SingleChildScrollView(
            child: Wrap(
              children: [for (var i = 0; i < _instances; i++) item(i)],
            ),
          ),
        ),
      ),
    );

final class _Phases {
  double notify = 0;
  double build = 0;
  double layout = 0;
  double paint = 0;
  double frame = 0;
  int n = 0;

  double get total => (notify + build + layout + paint) / n;
}

/// The time of each phase of a frame after a notify, averaged over [iters]
/// frames after [warm] frames.
///
/// The notify runs the selects right away, since no frame is scheduled;
/// then the build, layout and paint phases are timed separately, then a
/// full `pump()`.
Future<_Phases> _run({
  required WidgetTester tester,
  required Model m,
  required Widget app,
  int warm = 40,
  int iters = 300,
}) async {
  await tester.pumpWidget(app);
  await tester.pump();
  final binding = tester.binding;
  final owner = binding.buildOwner!;
  final pipeline = binding.rootPipelineOwner;
  final p = _Phases();
  for (var it = 0; it < warm + iters; it++) {
    final sw = Stopwatch()..start();
    m.bump();
    final tNotify = sw.elapsedMicroseconds;
    owner
      ..buildScope(binding.rootElement!)
      ..finalizeTree();
    final tBuild = sw.elapsedMicroseconds;
    pipeline.flushLayout();
    final tLayout = sw.elapsedMicroseconds;
    pipeline
      ..flushCompositingBits()
      ..flushPaint();
    final tPaint = sw.elapsedMicroseconds;
    await tester.pump();
    final tFrame = sw.elapsedMicroseconds - tPaint;
    if (it >= warm) {
      p
        ..n += 1
        ..notify += tNotify
        ..build += tBuild - tNotify
        ..layout += tLayout - tBuild
        ..paint += tPaint - tLayout
        ..frame += tFrame;
    }
  }
  await tester.pumpWidget(const SizedBox());
  return p;
}

final _rows = <String>[];

void _report({required String label, required _Phases p, _Phases? base}) {
  String f(double v) => (v / p.n).toStringAsFixed(0).padLeft(6);
  final ratio = base == null
      ? ''
      : '  x${(base.total / p.total).toStringAsFixed(1)}';
  final row =
      '${label.padRight(42)} notify${f(p.notify)} build${f(p.build)} '
      'layout${f(p.layout)} paint${f(p.paint)} | total '
      '${p.total.toStringAsFixed(0).padLeft(6)} us  pump() ${f(p.frame)} us'
      '$ratio';
  _rows.add(row);
  print(row);
}

void main() {
  tearDownAll(() {
    if (_rows.isNotEmpty) {
      print('\n${_rows.join('\n')}');
    }
  });

  testWidgets(
    'opacity: ProviderBuilder > Opacity vs ProviderOpacity',
    skip: !_enabled,
    (tester) async {
      // Act
      var m = Model();
      final rebuild = await _run(
        tester: tester,
        m: m,
        app: _screen(
          m: m,
          item: (i) => ProviderBuilder<Model>(
            select: (m) => m.opacity,
            builder: (m) => Opacity(opacity: m.opacity, child: const Heavy()),
          ),
        ),
      );
      _report(label: 'O ProviderBuilder > Opacity(Heavy)', p: rebuild);
      m = Model();
      final direct = await _run(
        tester: tester,
        m: m,
        app: _screen(
          m: m,
          item: (i) => ProviderOpacity<Model>(
            opacity: (m) => m.opacity,
            child: const Heavy(),
          ),
        ),
      );
      _report(label: 'O ProviderOpacity(Heavy)', p: direct, base: rebuild);
    },
  );

  testWidgets(
    'progress bar: ProviderBuilder > CustomPaint vs ProviderPaint',
    skip: !_enabled,
    (tester) async {
      // Act
      var m = Model();
      final rebuild = await _run(
        tester: tester,
        m: m,
        app: _screen(
          m: m,
          item: (i) => ProviderBuilder<Model>(
            select: (m) => m.progress,
            builder: (m) => SizedBox(
              width: 40,
              height: 4,
              child: CustomPaint(painter: _BarPainter(m.progress)),
            ),
          ),
        ),
      );
      _report(label: 'P ProviderBuilder > CustomPaint', p: rebuild);
      m = Model();
      final material = await _run(
        tester: tester,
        m: m,
        app: _screen(
          m: m,
          item: (i) => ProviderBuilder<Model>(
            select: (m) => m.progress,
            builder: (m) => SizedBox(
              width: 40,
              child: LinearProgressIndicator(value: m.progress),
            ),
          ),
        ),
      );
      _report(
        label: 'P ProviderBuilder > LinearProgressIndicator',
        p: material,
      );
      m = Model();
      final direct = await _run(
        tester: tester,
        m: m,
        app: _screen(
          m: m,
          item: (i) => ProviderPaint<Model>(
            select: (m) => m.progress,
            size: const Size(40, 4),
            painter: (provider, canvas, size) =>
                _bar(value: provider.progress, canvas: canvas, size: size),
          ),
        ),
      );
      _report(label: 'P ProviderPaint', p: direct, base: rebuild);
      _report(
        label: 'P ProviderPaint (vs LinearProgressIndicator)',
        p: direct,
        base: material,
      );
    },
  );

  testWidgets('subtree: rebuilt vs ProviderBuilder.child', skip: !_enabled, (
    tester,
  ) async {
    // Act
    var m = Model();
    final rebuilt = await _run(
      tester: tester,
      m: m,
      app: _screen(
        m: m,
        item: (i) => ProviderBuilder<Model>(
          select: (m) => m.counter,
          builder: (m) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('${m.counter}'),
              Column(
                children: [for (var j = 0; j < 5; j++) Heavy(key: ValueKey(j))],
              ),
            ],
          ),
        ),
      ),
    );
    _report(label: 'S ProviderBuilder, subtree rebuilt', p: rebuilt);
    m = Model();
    final child = await _run(
      tester: tester,
      m: m,
      app: _screen(
        m: m,
        item: (i) => ProviderBuilder<Model>.child(
          select: (m) => m.counter,
          child: Column(
            children: [for (var j = 0; j < 5; j++) Heavy(key: ValueKey(j))],
          ),
          builder: (provider, child) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [Text('${provider.counter}'), child],
          ),
        ),
      ),
    );
    _report(label: 'S ProviderBuilder.child', p: child, base: rebuilt);
  });
}
