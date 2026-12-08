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

import 'package:fiber_app/fiber_app.dart' hide runApp;
import 'package:flutter/material.dart';
import 'package:network_image_example/download_on_demand.dart';

/// An image kept on the device once downloaded.
final Uri owl = Uri.parse(
  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
);

/// An image kept for one hour only.
final Uri owlForAnHour = Uri.parse(
  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
);

void main() {
  NetworkImageCache.configure(ttl: const Duration(days: 7));
  NetworkImageCache.initialize();
  runApp(const ImageExample());
}

/// One page: an image, an image with its own time to live and an error
/// widget, an image downloaded on demand with its progress, and a button
/// that empties the cache.
final class ImageExample extends StatelessWidget {
  /// The page of the example.
  const ImageExample({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: const Text('network_image'),
        actions: [
          IconButton(
            tooltip: 'Clear the cache',
            icon: const Icon(Icons.delete_outline),
            onPressed: NetworkImageCache.instance.clear,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          NetworkImageView(url: owl, height: 200),
          const SizedBox(height: 16),
          NetworkImageView(
            url: owlForAnHour,
            height: 200,
            ttl: const Duration(hours: 1),
            errorBuilder: (context, error) =>
                Center(child: Text(error.message)),
          ),
          const SizedBox(height: 16),
          const DownloadOnDemand(),
        ],
      ),
    ),
  );
}
