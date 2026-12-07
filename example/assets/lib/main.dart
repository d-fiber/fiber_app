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

import 'package:assets_example/gen/assets.g.dart';
import 'package:fiber_app/fiber_app.dart' hide runApp;
import 'package:flutter/material.dart';

/// Loads a text, a JSON and a CSV asset, then shows them with an image, an
/// SVG, a text in a font of the assets, an animation and the list of every
/// asset, all through the typed assets the assets package generates.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final message = await Assets.data.message.get();
  final products = await Assets.data.products.get();
  final cities = await Assets.data.cities.get();
  runApp(ExampleApp(message: message, products: products, cities: cities));
}

/// The single screen of the example.
final class ExampleApp extends StatelessWidget {
  /// The text of `assets/data/message.txt`.
  final GenAssetText message;

  /// The products of `assets/data/products.json`.
  final GenAssetJson products;

  /// The cities of `assets/data/cities.csv`.
  final GenAssetCsv cities;

  /// The screen, showing [message], [products] and [cities].
  const ExampleApp({
    required this.message,
    required this.products,
    required this.cities,
    super.key,
  });

  @override
  Widget build(BuildContext context) => MaterialApp(
    home: Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(message.text.trim()),
          Assets.images.logo.png.image(height: 48),
          Assets.images.logo.svg.svg(height: 48),
          Assets.images.icons.star.image(height: 24),
          Text('A', style: Assets.fonts.poppins.style(fontSize: 24)),
          Assets.animations.dot.lottie(height: 48),
          for (final product in products.list)
            if (product case {'name': final String name}) Text(name),
          for (final city in cities.records) Text(city['city'] ?? ''),
          for (final path in Assets.all) Text(path),
        ],
      ),
    ),
  );
}
