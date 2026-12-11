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
import 'package:fiber_app/theme/mobile.dart';

/// An app written with `fiber_app.dart` alone, as an app of Fiber is: it
/// names every part of Flutter that `flutter_surface.dart` exports, the way
/// a screen uses it.
///
/// It compiles only while the surface holds what such an app needs, such
/// as the `TextStyle` a `FiberText` takes: a name removed from the surface, or a
/// widget added without the types it asks for, breaks this file first.
final class WitnessApp extends StatefulWidget {
  /// The app, on its one screen.
  const WitnessApp({super.key});

  /// How a `main` starts a Fiber app.
  static const Future<void> Function(FiberApp app) start = runApp;

  @override
  State<WitnessApp> createState() => _WitnessAppState();
}

final class _WitnessAppState extends State<WitnessApp> {
  final TextEditingController _title = TextEditingController();
  final FocusNode _focus = FocusNode();
  final ScrollController _scroll = ScrollController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: WitnessView(title: _title, focus: _focus, scroll: _scroll),
    );
  }

  @override
  void dispose() {
    _title.dispose();
    _focus.dispose();
    _scroll.dispose();
    super.dispose();
  }
}

/// The screen of [WitnessApp]: a list, its fields and its buttons.
final class WitnessView extends StatelessWidget {
  static const TextStyle _style = TextStyle(fontSize: 16);

  /// What each button of the screen does.
  final VoidCallback onPressed;

  /// The text of the field of the title.
  final TextEditingController title;

  /// The focus of the field of the title.
  final FocusNode focus;

  /// Where the list is scrolled.
  final ScrollController scroll;

  /// The screen, whose buttons do nothing.
  const WitnessView({
    super.key,
    required this.title,
    required this.focus,
    required this.scroll,
    this.onPressed = _nothing,
  });

  static const Curve _curve = Curves.easeInOut;

  static void _nothing() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const FiberText('Witness', style: _style),
        actions: [
          IconButton(
            onPressed: onPressed,
            icon: const FiberIcon(FiberIcons.gear, size: 24, color: Color(0xFF1C1D27)),
          ),
        ],
      ),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/missing.png',
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const SizedBox(),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: FiberText(
              listEquals(<int>[1], <int>[1]) ? 'Same' : 'Different',
              style: const TextStyle(fontSize: 28),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              decoration: TextDecoration.underline,
            ),
          ),
          const Padding(
            padding: EdgeInsetsDirectional.only(start: 8),
            child: ClipRRect(borderRadius: BorderRadius.all(Radius.circular(8)), child: SizedBox(width: 8, height: 8)),
          ),
          _WitnessWipe(progress: _curve.transform(0.5)),
          const FiberGap(8, axis: Axis.horizontal),
          const FiberText('Total', style: TextStyle(fontSize: 12)),
          const FiberSeparator(color: Color(0xFF999999)),
          FiberPressable(
            onTap: onPressed,
            cursor: SystemMouseCursors.basic,
            child: FiberBounceable(
              onTap: onPressed,
              disabledCursor: MouseCursor.defer,
              child: const FiberText('Press', style: _style),
            ),
          ),
          const TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'Cost'),
          ),
          TextField(controller: title, focusNode: focus),
          Expanded(
            child: ListView(
              controller: scroll,
              children: [
                const ListTile(
                  key: ValueKey<int>(1),
                  title: FiberText('Tile', style: _style),
                ),
                CheckboxListTile(
                  value: true,
                  onChanged: (value) {},
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const FiberText('Done', style: _style),
                ),
                SwitchListTile(
                  value: false,
                  onChanged: (value) {},
                  title: const FiberText('Sync', style: _style),
                ),
                Center(
                  child: FilledButton(
                    onPressed: onPressed,
                    child: const FiberText('Save', style: _style),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onPressed,
        child: const FiberIcon(FiberIcons.add, size: 24, color: Color(0xFFFFFFFF)),
      ),
    );
  }
}

/// What still shows of a screen at [progress] of a change of mode, drawn
/// with the names a `ThemeChangeAnimation.custom` uses.
final class _WitnessWipe extends StatelessWidget {
  final double progress;

  const _WitnessWipe({required this.progress});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: ClipRect(
        child: Align(
          alignment: Alignment.bottomCenter,
          heightFactor: 1 - progress,
          child: Opacity(
            opacity: 1 - progress,
            child: Transform.translate(
              offset: Offset(0, -8 * progress),
              child: const ClipPath(
                clipper: _WitnessClipper(),
                child: ClipOval(child: SizedBox(width: 8, height: 8)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A clip of the left half of its box.
final class _WitnessClipper extends CustomClipper<Path> {
  const _WitnessClipper();

  @override
  Path getClip(Size size) => Path()..addRect(Rect.fromLTWH(0, 0, size.width / 2, size.height));

  @override
  bool shouldReclip(_WitnessClipper oldClipper) => false;
}
