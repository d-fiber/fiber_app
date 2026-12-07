# assets example

One screen that reads its assets through the typed assets `fiber_app` generates in `lib/gen/assets.g.dart`:

- `Assets.data.message.get()` loads a text file, `Assets.data.products.get()` a JSON file, and `Assets.data.cities.get()` a CSV file whose cells are split by `;`, one of them quoted;
- `Assets.images.icons.star.image(height: 24)` shows an image, and its subfolder becomes a getter of its own;
- `logo.png` and `logo.svg` share a name, so `Assets.images.logo` has one getter per extension: `.png` builds an image, `.svg` draws the SVG;
- `assets/images/2.0x/logo.png` is a resolution variant: it gets no getter, and Flutter picks it by itself on a dense screen;
- `Assets.fonts.poppins.style(fontSize: 24)` writes in the font of `assets/fonts/Poppins-Bold.ttf`, which the command declared under `fonts:` with its weight, read from the file;
- `Assets.animations.dot.lottie(height: 48)` plays a Lottie animation, told from the other JSON files by its keys;
- `Assets.all` lists every asset, here shown on the screen, and `Assets.allImages` every image.

## Run it

```sh
flutter test
flutter create --empty .
flutter run
```

The example has no platform folders, which is why `flutter create` comes first.

## Try the commands

From this folder, add or remove a file under `assets/`, then:

```sh
dart run fiber_app:assets               # writes lib/gen/assets.g.dart again
dart run fiber_app:assets_unused        # lists the assets nothing uses
dart run fiber_app:assets_clean --dry-run  # shows what clean would delete
```

Every asset is used by the screen, so `unused` lists nothing until you add a file.

The font is a subset of Poppins, under the SIL Open Font License, whose text is in `licenses/Poppins-OFL.txt`.
