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

import 'package:fiber_app/src/widgets/style/values/shadow/fiber_shadow_layer.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The shadows of a widget: a list of layers, or an elevation that Fiber turns into layers.
///
/// ```dart
/// FiberShadowLayers(layers: <FiberShadowLayer>[FiberShadowLayer(color: soft, offset: Offset(0, 2), blurRadius: 8)]);
/// FiberShadowLayers(elevation: 4, elevationColor: Theme.colors.shadow.soft);
/// ```
final class FiberShadowLayers with Parity {
  /// The shadows, the first drawn at the bottom.
  final List<FiberShadowLayer>? layers;

  /// How high the widget seems to float, in logical pixels, used when [layers] is null.
  final double? elevation;

  /// The color of the shadows of [elevation], black when null.
  final Color? elevationColor;

  /// Each value left unset unless given.
  const FiberShadowLayers({this.layers, this.elevation, this.elevationColor});

  /// The shadows to draw: [layers], or two shadows that grow with [elevation].
  List<FiberShadowLayer> get resolvedLayers {
    final layers = this.layers;
    if (layers != null) return layers;
    final elevation = this.elevation ?? 0;
    if (elevation <= 0) return const <FiberShadowLayer>[];
    final color = elevationColor ?? const Color(0xFF000000);
    return <FiberShadowLayer>[
      FiberShadowLayer(
        color: color.withValues(alpha: color.a * 0.2),
        offset: Offset(0, elevation * 0.5),
        blurRadius: elevation,
      ),
      FiberShadowLayer(
        color: color.withValues(alpha: color.a * 0.12),
        offset: Offset(0, elevation * 0.25),
        blurRadius: elevation * 2.5,
        spreadRadius: -elevation * 0.25,
      ),
    ];
  }

  /// The shadows cast outside of the shape.
  List<FiberShadowLayer> get outerLayers => <FiberShadowLayer>[
    for (final layer in resolvedLayers)
      if (layer.isInner != true) layer,
  ];

  /// The shadows cast inside of the shape.
  List<FiberShadowLayer> get innerLayers => <FiberShadowLayer>[
    for (final layer in resolvedLayers)
      if (layer.isInner ?? false) layer,
  ];

  /// The shadows between [a] and [b] at [t], from 0, [a], to 1, [b]; a shadow with no match fades in or out.
  factory FiberShadowLayers.lerp(FiberShadowLayers a, FiberShadowLayers b, double t) {
    final from = a.resolvedLayers;
    final to = b.resolvedLayers;
    final count = from.length > to.length ? from.length : to.length;
    return FiberShadowLayers(
      layers: <FiberShadowLayer>[
        for (var index = 0; index < count; index++)
          FiberShadowLayer.lerp(
            index < from.length ? from[index] : _faded(to[index]),
            index < to.length ? to[index] : _faded(from[index]),
            t,
          ),
      ],
    );
  }

  static FiberShadowLayer _faded(FiberShadowLayer layer) =>
      layer.copyWith(color: () => (layer.color ?? const Color(0x00000000)).withValues(alpha: 0));

  /// These values with those given changed; a function given sets its value, to null too.
  FiberShadowLayers copyWith({
    List<FiberShadowLayer>? Function()? layers,
    double? Function()? elevation,
    Color? Function()? elevationColor,
  }) => FiberShadowLayers(
    layers: layers == null ? this.layers : layers(),
    elevation: elevation == null ? this.elevation : elevation(),
    elevationColor: elevationColor == null ? this.elevationColor : elevationColor(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberShadowLayers merge(FiberShadowLayers? other) => other == null
      ? this
      : FiberShadowLayers(
          layers: other.layers ?? layers,
          elevation: other.elevation ?? elevation,
          elevationColor: other.elevationColor ?? elevationColor,
        );

  @override
  void props(ParityProps props) => props
    ..value('layers', layers)
    ..value('elevation', elevation)
    ..value('elevationColor', elevationColor);
}
