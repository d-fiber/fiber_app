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
/// as the `TextStyle` a `RawText` takes: a name removed from the surface, or a
/// widget added without the types it asks for, breaks this file first.
final class WitnessApp extends StatefulWidget {
  /// The app, on its one screen.
  const WitnessApp({super.key});

  /// How a `main` starts a Fiber app.
  static const Future<void> Function(AppRoot app) start = runApp;

  /// The texts of Material an app with Material widgets adds to its own.
  static const delegates = GlobalMaterialLocalizations.delegates;

  @override
  State<WitnessApp> createState() => _WitnessAppState();
}

final class _WitnessAppState extends State<WitnessApp> {
  final TextEditingController _title = TextEditingController();
  final FocusNode _focus = FocusNode();
  final ScrollController _scroll = ScrollController();
  late final AppRouter _router = AppRouter(
    initialLocation: '/witness',
    routes: [
      ViewRoute(
        path: '/witness',
        view: WitnessView,
        build: (_) => WitnessView(title: _title, focus: _focus, scroll: _scroll),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) => AppRoot(router: _router, title: () => 'Witness');

  @override
  void dispose() {
    _router.dispose();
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
        title: const RawText('Witness', style: _style),
        actions: [
          RawPressable(
            onTap: onPressed,
            child: const RawIcon(FamilyIcons.gear, size: 24, color: Color(0xFF1C1D27)),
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
            child: RawText(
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
          const RawGap(8, axis: Axis.horizontal),
          const Row(
            children: [
              Expanded(child: RawText('Total', style: TextStyle(fontSize: 12))),
              RawText('3', style: TextStyle(fontSize: 12)),
            ],
          ),
          const RawSeparator(color: Color(0xFF999999)),
          RawPressable(
            onTap: onPressed,
            cursor: SystemMouseCursors.basic,
            child: RawBounceable(
              onTap: onPressed,
              disabledCursor: MouseCursor.defer,
              child: const RawText('Press', style: _style),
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
              physics: const NeverScrollableScrollPhysics(),
              children: [
                const ListTile(
                  key: ValueKey<int>(1),
                  title: RawText('Tile', style: _style),
                ),
                RawCheckbox(isChecked: true, onChanged: (isChecked) {}, style: const CheckboxStyle()),
                RawSwitch(isOn: false, onChanged: (isOn) {}, style: const SwitchStyle()),
                RawRadioButton(isSelected: true, onSelected: () {}, style: const RadioStyle()),
                RawSegmentedControl(
                  segments: const <Segment>[
                    Segment(label: 'Day'),
                    Segment(label: 'Week'),
                  ],
                  selectedIndex: 0,
                  onSelected: (index) {},
                  style: const SegmentedControlStyle(),
                ),
                Center(
                  child: RawButton('Save', style: const ButtonStyle(), onTap: onPressed),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: RawIconButton(
        icon: const RawIcon(FamilyIcons.add, size: 24, color: Color(0xFFFFFFFF)),
        style: const IconButtonStyle(),
        onTap: onPressed,
      ),
    );
  }
}

const Key _witnessKey = ValueKey<int>(2);
const EdgeInsetsGeometry _inset = EdgeInsetsDirectional.only(start: 4);
const BorderRadiusGeometry _radius = BorderRadiusDirectional.all(Radius.circular(4));
const AlignmentGeometry _alignment = AlignmentDirectional.centerStart;
const Gradient _gradient = LinearGradient(colors: <Color>[Color(0xFF000000), Color(0xFFFFFFFF)]);
const List<Gradient> _gradients = <Gradient>[
  RadialGradient(colors: <Color>[Color(0xFF000000), Color(0xFFFFFFFF)]),
  SweepGradient(colors: <Color>[Color(0xFF000000), Color(0xFFFFFFFF)]),
];
const List<ImageProvider> _images = <ImageProvider>[
  AssetImage('assets/paper.png'),
  NetworkImage('https://example.com/paper.png'),
];
const List<ShortcutActivator> _shortcuts = <ShortcutActivator>[
  SingleActivator(LogicalKeyboardKey.keyS, control: true),
  CharacterActivator('?'),
];

/// A surface a theme file writes with `fiber_app.dart` alone, setting the Flutter values of a box.
const SurfaceStyle witnessSurface = SurfaceStyle(
  sizing: SizingFacet(flexFit: FlexFit.tight, alignSelf: CrossAxisAlignment.center, hitInsets: _inset),
  spacing: SpacingFacet(
    padding: _inset,
    alignment: _alignment,
    mainAlignment: MainAxisAlignment.center,
    runAlignment: WrapAlignment.start,
    textBaseline: TextBaseline.alphabetic,
  ),
  background: BackgroundFacet(fill: States<Fill>.all(Fill.gradient(_gradient)), blendMode: BlendMode.srcOver),
  border: BorderFacet(
    sides: States<StrokeSides>.all(
      StrokeSides.all(
        StrokeSide(fill: Fill.color(Color(0xFF000000)), width: 1, cap: StrokeCap.round, join: StrokeJoin.round),
      ),
    ),
  ),
  shadow: ShadowFacet(
    layers: States<ShadowLayers>.all(
      ShadowLayers(layers: <ShadowLayer>[ShadowLayer(blurRadius: 4, blurStyle: BlurStyle.normal)]),
    ),
  ),
  foreground: ForegroundFacet(iconShadows: <Shadow>[Shadow(blurRadius: 1)]),
  typography: TypographyFacet(
    strut: StrutStyle(height: 1.2),
    textHeightBehavior: TextHeightBehavior(applyHeightToFirstAscent: false),
    textWidthBasis: TextWidthBasis.longestLine,
  ),
  effects: EffectsFacet(
    clip: Clip.antiAlias,
    imageFilter: States<ContentFilter>.all(ContentFilter.blur(sigmaX: 1, sigmaY: 1, tileMode: TileMode.decal)),
  ),
  keyboard: KeyboardFacet(shortcuts: _shortcuts),
  activation: ActivationFacet(hitTestBehavior: HitTestBehavior.opaque, dragStartBehavior: DragStartBehavior.down),
  accessibility: AccessibilityFacet(labelLocale: Locale('fr')),
);

/// The facets of other widgets, and the values of the styles, that take the other Flutter types.
const List<Object> witnessFacets = <Object>[
  _witnessKey,
  ImageFacet(repeat: ImageRepeat.noRepeat, filterQuality: FilterQuality.medium),
  PlaceholderFacet(radius: _radius),
  InputFacet(
    textAlignVertical: TextAlignVertical.center,
    selectionHeightStyle: BoxHeightStyle.tight,
    selectionWidthStyle: BoxWidthStyle.tight,
  ),
  SystemBarsFacet(statusBarIconBrightness: Brightness.dark),
  ResolveContext(orientation: Orientation.portrait),
  ImagePaint(image: AssetImage('assets/paper.png'), colorFilter: ColorFilter.mode(Color(0xFF000000), BlendMode.srcIn)),
  _gradients,
  _images,
  SemanticsRole.none,
  AppLifecycleState.resumed,
  SystemSoundType.click,
];

/// What the values of the styles give, the way a widget of the app reads them.
List<Object> witnessConversions() => <Object>[
  _named<OutlinedBorder>(const RoundedShape(radius: BorderRadius.all(Radius.circular(4))).toBorder()),
  _named<Matrix4>(const Transformation(scale: 2).toMatrix(size: const Size(8, 8), textDirection: TextDirection.ltr)),
  _named<ImageFilter>(const ContentFilter.blur(sigmaX: 1, sigmaY: 1).toImageFilter()),
  _named<SpringDescription>(const SpringMotion(bounce: 0.2).toSpringDescription()),
  PointerKind.of(PointerDeviceKind.mouse),
];

/// [value], named by its type [T].
T _named<T extends Object>(T value) => value;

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
