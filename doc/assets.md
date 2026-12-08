# assets

The assets of `fiber_app` give your Flutter app typed access to its assets. You drop files in
`assets/`, run one command, and you get a generated `Assets` class where every
file is a getter, and each getter knows what kind of file it gives:

```dart
Assets.images.logo.image(height: 48);
Assets.icons.cart.svg(width: 24);
final products = await Assets.data.products.get();
```

The same command adds the folders you forgot to `pubspec.yaml`, and two more
commands find and remove the assets your code no longer uses.

## Why

An asset path is a plain string. Nothing checks it. A typo, a renamed file or
a folder missing from `pubspec.yaml` compiles fine and only fails at run time,
often on a screen nobody opened before the release.

The assets turn those strings into code:

- a file that does not exist has no getter, so a wrong name does not compile;
- deleting or renaming a file breaks the build where it is used, not the app;
- every folder that holds assets is declared in `pubspec.yaml` for you, since
  Flutter needs one line per folder and does not include sub-folders;
- the assets nothing uses are listed, and can be deleted in one command.

## Install

An app gets the assets through `fiber_app`, with nothing to add to its
pubspec. The commands run under the names of `fiber_app`:

| Command | What it does |
| --- | --- |
| `dart run fiber_app:assets` | Writes `lib/gen/assets.g.dart` and declares the folders in `pubspec.yaml` |
| `dart run fiber_app:assets_unused` | Lists the assets the code never uses |
| `dart run fiber_app:assets_clean` | Deletes them, after asking |

The [fiber_app README](../README.md) shows the whole setup.

The commands only run on your machine or in CI. Your app compiles the
generated file and the typed assets it imports from
`package:fiber_app/fiber_app.dart`, never the code of the commands.

The commands are also classes of `fiber_app`, in `lib/src/tooling/assets/command`
(`GenerateAssetsCommand`, `UnusedAssetsCommand`, `CleanAssetsCommand`),
which the scripts of `bin/` run. `run` works on the current folder and sets
the exit code of the process; `execute` works on any folder, writes to the
`CommandConsole` you give it and returns the `CommandExit`, which is handy
in a test:

```dart
final exit = await const GenerateAssetsCommand().execute(
  arguments: const [],
  project: 'path/to/app',
  console: CommandConsole(out: out, err: err, confirm: (_) => false),
);
```

## Usage

### Generating the accessors

Put your files under `assets/`:

```
assets/
  data/products.json
  images/logo.png
  images/2.0x/logo.png
  images/icons/cart.png
  images/icons/search.png
```

Then run, from the root of the app:

```sh
dart run fiber_app:assets
```

It writes `lib/gen/assets.g.dart`:

```dart
import 'package:fiber_app/fiber_app.dart';

abstract final class Assets {
  static const _Data data = _Data._();
  static const _Images images = _Images._();

  /// Every asset, to precache them for instance.
  static const List<String> all = [
    'assets/data/products.json',
    'assets/images/logo.png',
    'assets/images/icons/cart.png',
    'assets/images/icons/search.png',
  ];

  /// Every image, to precache them before a screen opens.
  static const List<GenAssetImage> allImages = [
    GenAssetImage('assets/images/logo.png'),
    GenAssetImage('assets/images/icons/cart.png'),
    GenAssetImage('assets/images/icons/search.png'),
  ];
}

final class _Images {
  const _Images._();

  _ImagesIcons get icons => const _ImagesIcons._();

  GenAssetImage get logo => const GenAssetImage('assets/images/logo.png');
}
```

Each getter gives a typed asset, which does what its kind of file is for:

```dart
import 'package:my_app/gen/assets.g.dart';

Assets.images.icons.cart.image(width: 24);

final products = await Assets.data.products.get();
products.list.length;
```

`.path` still gives the path, for an API that wants one:
`Image.asset(Assets.images.logo.path)` works as before.

Run the command again each time you add, rename or remove an asset. Commit the
generated file with the rest of your code.

### The typed assets

The extension of a file decides what its getter gives. The types live in
`lib/src/media/assets`, and `package:fiber_app/fiber_app.dart` exports them:

| Files | Getter | What it does |
| --- | --- | --- |
| `.png`, `.jpg`, `.jpeg`, `.webp`, `.gif`, `.bmp`, `.wbmp` | `GenAssetImage` | `image(...)` builds an `Image` with the options of `Image.asset`; `provider` gives the `AssetImage`; `precache(context)` loads it ahead |
| `.svg` | `GenAssetSvg` | `svg(...)` draws it, with `width`, `height`, `fit`, `color` and more; `precache(context)` parses it ahead |
| `.json` | `GenAssetJsonFile` | `await get()` gives a `GenAssetJson`: `value` as decoded, `map` or `list` with their type |
| `.csv`, `.tsv` | `GenAssetCsvFile` | `await get()` gives a `GenAssetCsv`: `header`, `rows`, and `records` keyed by the header |
| `.txt`, `.md`, `.yaml`, `.yml`, `.xml`, `.html`, `.htm` | `GenAssetTextFile` | `await get()` gives a `GenAssetText`: `text` and `lines` |
| `.ttf`, `.otf` | `GenAssetFont`, one per family | `family` gives its name; `style(...)` a `TextStyle` in it. The files are declared under `fonts:` for you |
| `.frag` | `GenAssetShader` | `await program()` gives the `FragmentProgram`. The file is declared under `shaders:` for you |
| `.json` that is a Lottie animation, `.lottie` | `GenAssetLottie` | `lottie(...)` builds the widget that plays it |
| `.json` mapped to a model | `GenAssetModelFile`, `GenAssetModelListFile` | `await get()` gives the model, or the list of models of an array |
| `.mp3`, `.wav`, `.m4a`, `.aac`, `.ogg`, `.flac` | `GenAssetAudio` | `await bytes()` gives the bytes, for the player of your choice |
| anything else (`.mp4`, `.pdf`, `.riv`, `.bin`...) | `GenAssetBinary` | `await bytes()` gives the bytes |

Every typed asset has `path`, and two of them with the same path are equal.

An image shows itself with the options you would give `Image.asset`:

```dart
Assets.images.banner.image(width: 320, fit: BoxFit.cover);
CircleAvatar(backgroundImage: Assets.images.avatar.provider);
```

An SVG draws itself, and `color` paints its shapes in one color, as an icon
of the theme:

```dart
Assets.icons.cart.svg(width: 24, color: Colors.indigo);
```

A data file loads from the bundle of the app and decodes itself. Its `get()`
gives the content of its own kind, so there is no cast:

```dart
final settings = await Assets.data.settings.get(); // GenAssetJson
final isDark = settings.map['dark'] == true;

final prices = await Assets.data.prices.get(); // GenAssetCsv
final tea = prices.records.firstWhere((record) => record['name'] == 'tea');
```

The three contents belong to the sealed class `GenAssetContent`, so code that
takes any file can `switch` over `GenAssetJson`, `GenAssetCsv` and
`GenAssetText`, and the compiler checks that each case is handled.

A test gives `get()` its own bundle, so the file does not have to be bundled:

```dart
final json = await Assets.data.products.get(bundle: fakeBundle);
```

The CSV reader handles what spreadsheets write: cells between double quotes
that hold the delimiter, a line break or a doubled quote (`"say ""hi"""`),
`\n`, `\r\n` and `\r` line ends, a byte order mark, and empty lines. Without
a delimiter given, it picks the one the first line uses most among `,`, `;`
and tab, so a CSV saved by a French spreadsheet reads the same as an English
one. A `.tsv` file is always split by tabs.

A file that does not decode throws a `GenAssetException`, whose `code` says
why and whose message names the file and the line:

```
assets/data/products.json is not valid JSON: Unexpected character (line 3, column 1).
```

HEIC and HEIF images are binary files on purpose: they only decode on some
platforms, and an `image()` that works on one phone and not on another would
be a trap.

### Fonts

A font file is not used by its path but by its family, so the getter is the
family, and every file of the family sits behind it:

```dart
Text('Welcome', style: Assets.fonts.poppins.style(fontSize: 24));
ThemeData(fontFamily: Assets.fonts.poppins.family);
```

The command reads the family, the weight and the style inside each file (its
`name`, `OS/2` and `head` tables), so `Poppins-SemiBoldItalic.ttf`,
`Poppins-Bold.otf` and `Poppins-Regular.ttf` are one family, `Poppins`, and
it declares them under `fonts:`:

```yaml
flutter:
  fonts:
    - family: Poppins
      fonts:
        - asset: assets/fonts/Poppins-Bold.otf
          weight: 700
        - asset: assets/fonts/Poppins-Regular.ttf
        - asset: assets/fonts/Poppins-SemiBoldItalic.ttf
          weight: 600
          style: italic
```

A file whose tables cannot be read falls back on its name: the part before
the last `-` is the family, the part after it the weight (`Thin`, `Light`,
`Medium`, `SemiBold`, `Black`...) and `Italic`. A weight rounds to the
nearest hundred, between 100 and 900.

What you wrote by hand wins: a file you declared in a family stays in that
family, under its getter, and a new file joins the family of its name after
the files already there. Running the command again changes nothing.

### Shaders

A `.frag` file is a fragment shader, which Flutter compiles at build time. Its
getter loads the compiled program:

```dart
final program = await Assets.shaders.ripple.program();
final shader = program.fragmentShader()..setFloat(0, time);
```

The command declares it under `shaders:`. Flutter refuses a shader that also
sits under a folder of `assets:`, so a folder that holds a shader and other
files gets its other files one by one, and the command stops, naming the line
to remove, when you declared such a folder by hand.

### Lottie animations

A `.lottie` file, and a `.json` file whose top level has the keys `v`, `fr`,
`ip`, `op` and `layers`, is a Lottie animation, which plays itself:

```dart
Assets.animations.success.lottie(height: 120, repeat: false);
```

`lottie(...)` takes the options of a Lottie widget: `controller`,
`isAnimated`, `repeat`, `reverse`, `fit`, `alignment`, `onLoaded` (which gives
the duration) and `errorBuilder`. A `.lottie` file is a zip of one or more
animations: the first one plays. The player is written in Dart, with nothing
native, so it plays the same on every platform, and an app that has no
animation does not ship it.

### Sounds and other files

A sound and any other file give their bytes, loaded from the bundle:

```dart
final ding = await Assets.sounds.ding.bytes(); // Uint8List
final terms = await Assets.legal.terms.bytes(); // a PDF, say
```

`GenAssetAudio` is a type of its own, so that a function can ask for a sound
and nothing else. Give its `path` to a player that loads assets by path.

### JSON read into a model

A JSON file can map to a `@Json` model of [json](../../../packages/services/json/README.md),
written in the services of the project, in `pubspec.yaml`:

```yaml
fiber_app:
  assets:
    json:
      assets/data/shop.json:
        model: Shop
        import: package:services/services.dart
      assets/data/products.json:
        model: Product
        import: package:services/services.dart
```

Its getter then reads the file into the model, through the `fromJson` of the
model; a file that holds an array gives a list of models:

```dart
final Shop shop = await Assets.data.shop.get();
final List<Product> products = await Assets.data.products.get();
```

A file that does not fit its model throws a `GenAssetException` whose code is
`jsonModelMismatch`, and whose message names the file and the key at fault:

```
assets/data/products.json does not fit its model at [1].price: the key "price" is missing.
```

Its `cause` is the exception that `fromJson` threw, so a `catch` in the
services can tell more from it. A `fromJson` written by hand may throw any
`Exception`: when its text names no key, the message shows it whole, at the
item of the array or at `$` for the file. An `Error` thrown by `fromJson` is
a bug of the model and goes through as it is.

`model` is the name of the class and `import` the library that exports it.
The mapping lives in `pubspec.yaml` rather than in an option of the command
so that `fiber build`, `fiber watch` and the lint of unused assets, which run
the command without options, all see it. A JSON file left out of it keeps
`GenAssetJsonFile`.

### Files that share a name

A logo often ships twice: a PNG for older screens, an SVG that stays sharp.
When two files of a folder have the same name and differ by their extension,
`Assets.images.logo` gives a small class with one getter per extension, each
typed by its own extension:

```
assets/
  images/logo.png
  images/logo.svg
  images/icons/home.png
```

```dart
Assets.images.logo.png.image(height: 48);
Assets.images.logo.svg.svg(height: 48);

Assets.images.icons.home.image(); // alone with its name: one getter
```

The generated code reads like the rest, and each getter documents its path:

```dart
final class _Images {
  /// assets/images/logo.png, assets/images/logo.svg
  _ImagesLogo get logo => const _ImagesLogo._();
}

/// assets/images/logo.png, assets/images/logo.svg, by extension.
final class _ImagesLogo {
  /// assets/images/logo.png
  GenAssetImage get png => const GenAssetImage('assets/images/logo.png');

  /// assets/images/logo.svg
  GenAssetSvg get svg => const GenAssetSvg('assets/images/logo.svg');
}
```

A file alone with its name keeps a getter of its own. `Assets.all` still
lists every file, grouped or not.

A few details:

- the extension is what follows the last dot: `backup.tar.gz` and
  `backup.tar.bz2` group as `Assets.backupTar.gz` and `Assets.backupTar.bz2`,
  while `archive.tar.gz` next to `archive.zip` gives two plain getters,
  `archiveTar` and `archive`;
- an extension follows the naming rules below: `.JPEG` gives `jpeg`, `.9patch`
  gives `asset9patch`, `.class` gives `assetClass`, and a file without
  extension gives `asset`;
- names are compared once turned into getters, so `logo-dark.png` and
  `logo_dark.svg` group as `Assets.images.logoDark`, while `logo-dark.png`
  and `logo_dark.png` would both be `Assets.images.logoDark.png` and stop the
  command (see [Edge cases](#edge-cases));
- a folder named like a group next to it (`images/logo/` beside `logo.png` and
  `logo.svg`) stops the command with exit code 65 and a message naming both.
  Merging them would let a file of the folder take the name of an extension,
  so the command asks you to rename one of them instead. A single `logo.png` next
  to `images/logo/` is not a group: it keeps the old rule and becomes
  `Assets.images.logoPng`.

### The folders in pubspec.yaml

`fiber_app:assets` also reads `pubspec.yaml` and adds every folder that
holds files and is not declared yet, keeping your layout and comments:

```yaml
flutter:
  assets:
    - assets/data/
    - assets/images/
    - assets/images/icons/
```

A folder counts as declared when its own line is there (`./assets/images/`
counts too), when each of its files is listed one by one, or when its files
are fonts or shaders, which have their own sections (declaring them again
would ship them twice). The `assets` key is created when it is missing, and so is the
`flutter` key, at the end of the file. Block lists, flow lists (`[a, b]`),
quotes, comments, blank lines, any indentation and CRLF line endings are
kept as they are.

### Resolution variants

Folders named like `2.0x` or `3.0x` hold the variants Flutter picks by itself
for the screen density. They get no getter and no line in `pubspec.yaml`: you
use `Assets.images.logo`, and Flutter loads `images/2.0x/logo.png` on a phone
that needs it.

### Listing the unused assets

```sh
dart run fiber_app:assets_unused
```

An asset counts as used when the code of `lib/`:

- reaches it through `Assets` (`Assets.images.logo`, or
  `Assets.images.logo.png` for a file of a group, which uses `logo.png` only),
  behind an import prefix too (`gen.Assets.images.logo`);
- reaches its whole folder or group (`Assets.images` or `Assets.images.logo`
  given to a function, or kept in a variable: `final images = Assets.images`
  uses every file of `images/`);
- writes its path (`'assets/images/logo.png'`, `'assets/' 'images/logo.png'`,
  or `'packages/my_app/assets/images/logo.png'`);
- starts an interpolated path with its folder (`'assets/images/$name.png'`);
- ends an interpolated path with its name from a slash (`'$folder/logo.png'`).

A font counts as used when the code names its family (`'Poppins'`) or
reaches its getter (`Assets.fonts.poppins`). A path named anywhere in
`pubspec.yaml` outside the `assets:`, `fonts:` and `shaders:` lists also
counts, so the files that `flutter_launcher_icons` or `flutter_native_splash`
point to are kept. The code is read from its syntax
tree, so commented code does not count, doc comments (`[Assets.images.logo]`)
included. `Assets.all` and `Assets.allImages` do not count either: they list
every asset by design, so precaching them does not make an asset used. A
call on a typed asset counts, as `Assets.images.logo.image()` does.

Two options help in CI:

```sh
dart run fiber_app:assets_unused --include-test --fail
```

`--include-test` also reads `test/` and `integration_test/`, and `--fail`
makes the command exit with 1 when something is unused.

### Deleting the unused assets

```sh
dart run fiber_app:assets_clean            # shows the list, asks, deletes
dart run fiber_app:assets_clean --dry-run  # shows the list, deletes nothing
dart run fiber_app:assets_clean --yes      # deletes without asking (CI)
```

`clean` deletes the unused files with their resolution variants, then the
folders it left empty, then their lines in `pubspec.yaml`, and generates
`lib/gen/assets.g.dart` again. When `--dry-run` and `--yes` are both given,
the dry run wins. Without a terminal to answer the question (CI), it deletes
nothing and asks for `--yes`.

When a deletion changes a getter, `clean` also renames it in your code.
Removing `logo.svg` leaves `logo.png` alone with its name, so
`Assets.images.logo.png` becomes `Assets.images.logo`. Removing the folder
`images/logo/` turns `Assets.images.logoPng` into `Assets.images.logo` the
same way. The rename follows the chain across line breaks, spaces, comments
and import prefixes, and keeps them. It covers every Dart file of the
package: `lib/`, `test/`, `integration_test/`, `bin/`, `tool/` and any other
folder, but not hidden folders (`.dart_tool`), `build/`, or a folder that is
a package of its own, such as an `example/` with its own `pubspec.yaml`.

### Options

Every command takes the same options:

| Option | Default | Used by |
| --- | --- | --- |
| `--root <folder>` | `assets` | all |
| `--output <file.dart>` | `lib/gen/assets.g.dart` | all |
| `--import <library>` | `package:fiber_app/fiber_app.dart` | `assets`, `clean` |
| `--include-test` | off | `unused`, `clean` |
| `--fail` | off | `unused` |
| `--dry-run` | off | `clean` |
| `--yes` | off | `clean` |

`--import` names the library the generated file imports the typed assets
from. Without it, the generated file imports `package:fiber_app/fiber_app.dart`,
the one import a Fiber app has. A project that re-exports the typed assets
from a library of its own passes that one:

```sh
dart run fiber_app:assets --import package:design/design.dart
```

## Naming rules

A getter is the name of its file or folder, without the extension, in
lowerCamelCase:

| On disk | In code |
| --- | --- |
| `images/app_logo.png` | `Assets.images.appLogo` |
| `images/sign-in.png` | `Assets.images.signIn` |
| `onboarding/step1.png` | `Assets.onboarding.step1` |
| `images/1x.png` | `Assets.images.asset1x` |
| `images/class.png` | `Assets.images.assetClass` |
| `images/crème brûlée.png` | `Assets.images.cremeBrulee` |
| `images/logo.png` and `images/logo.svg` | `Assets.images.logo.png`, `Assets.images.logo.svg` |

In detail:

- every character that is neither a letter nor a digit separates two words, and
  so does a capital in the middle of a camelCase name;
- a name that cannot be a Dart identifier (it starts with a digit, or it is a
  reserved word such as `class` or `toString`) gets `asset` in front;
- two files of a folder with the same name become a group, with a getter per
  extension (see [Files that share a name](#files-that-share-a-name));
- a file alone with its name takes its extension when a sub-folder already
  took that name (`logoPng` next to `logo/`);
- Latin letters lose their accent (`café.png` gives `cafe`, `straße.png`
  gives `strasse`), also when the disk stores the accent apart from its
  letter, as macOS can, so a name gives the same getter on every machine;
  other characters, such as CJK or emoji, separate words, so `日本.png`
  gives `asset`;
- `await` and `yield` get `asset` in front too, since no async function could
  read them;
- two files or folders that would still share a getter stop the command (see
  [Edge cases](#edge-cases)): the command never adds a number to a getter;
- only the names inside one folder must differ: a name can repeat the name
  of a parent or of a folder elsewhere, since each getter lives in the class
  of its own folder (`images/icons/icons/home.png` gives
  `Assets.images.icons.icons.home`, next to `Assets.icons.home`);
- `all` and `allImages` are reserved at the root, since `Assets.all` lists
  every asset and `Assets.allImages` every image, so `assets/all.png` gives
  `Assets.assetAll`;
- hidden files such as `.DS_Store` and folders without any asset are left out;
- each sub-folder and each group becomes a private class named after its path
  (`assets/images/icons` gives `_ImagesIcons`, the group `assets/images/logo.*`
  gives `_ImagesLogo`), with a number when two of them would share a name.

## Edge cases

The commands never guess when a guess could break your app silently. When it
cannot do a job safely, it stops before changing anything, says why on
stderr, and exits with a code a CI script can test:

| Exit code | Meaning |
| --- | --- |
| 0 | done |
| 1 | `unused --fail` found unused assets |
| 64 | wrong command line |
| 65 | two assets ask for the same getter |
| 66 | no assets folder, no `pubspec.yaml` (for `assets` and `clean`), or a Dart file that is not UTF-8 |
| 73 | a file cannot be written or deleted |
| 78 | a project the commands cannot change safely (below) |

### Names that collide

`logo_dark.png` and `logo-dark.png`, `Logo.png` and `logo.png` on a
case-sensitive disk, `photo.JPG` and `photo.jpg`, `my-icons/` and
`my_icons/`, `cafe.png` and `café.png`, or two names without any Latin
letter (`日本.png`, `🎉.png`) would all share a getter. Numbering them would
depend on the order of the names, so adding a file could silently point an
existing getter to another file. The command stops with exit code 65 and names
both files: rename one of them. A folder named like a group of files next to
it stops the same way.

### Projects the commands refuse to change

Each of these stops the command with exit code 78, before anything is
written:

- `--root` is `.`, outside the app (`../shared`) or absolute, or the folder
  holds Dart code or a `pubspec.yaml`: `clean` would delete code;
- `--output` is not a `.dart` file of the app outside the assets folder, or
  it names a file the commands did not write (its first lines say so), such as
  `lib/main.dart`;
- `pubspec.yaml` is not valid YAML, or `flutter:` is not a map, or
  `flutter: assets:` or `flutter: fonts:` is not a list, or an asset entry is
  neither a path nor a map with a `path`;
- `flutter: assets:` names a folder without its trailing slash
  (`- assets/images`): Flutter reads it as a file and the build fails, so
  write `- assets/images/`;
- a symbolic link under the assets folder points to a folder that holds it.

### Where to run the commands

From the root of the app, next to `pubspec.yaml`. Run from a sub-folder such
as `lib/`, `assets` and `clean` stop with exit code 66 and name the folder to
run from; `unused` only reads, so it runs anywhere an assets folder is. In a
monorepo, run them from the package that owns the assets: the root
`pubspec.yaml` is never touched.

### Symbolic links

Links are followed, as Flutter follows them: a link to a file or to a folder
gets its getter. `clean` deletes an unused link to a file (the link, not its
target), but keeps every file under a link to a folder and lists it: deleting
it would delete a file outside the app, maybe shared with another one. A
broken link is left out.

### Resolution variants without their main file

A file of `2.0x/` with no file of the same name in the folder above
(`images/2.0x/badge.png` without `images/badge.png`) is never loaded by
Flutter. `assets` warns about it on stderr and gives it no getter. So does a
file in a sub-folder of `2.0x/` (`images/2.0x/icons/home.png`): Flutter looks
for a variant right inside `2.0x/` only, so move the file out, next to the
files it belongs with.

### What `unused` cannot see

`unused` reads `lib/` (and `test/`, `integration_test/` with
`--include-test`) and `pubspec.yaml`, nothing else. An asset is reported, and
`clean` deletes it, when it is only used:

- from `bin/`, `tool/`, an `example/` or another package of a monorepo
  (`'packages/shop/assets/...'` in another package);
- by a test, without `--include-test`: the test then no longer compiles;
- through a name built at run time from scratch (`'$folder$name'`), or found
  by searching `Assets.all`.

Run `unused` and read its list before `clean --yes`, and keep a getter or a
literal path for what it cannot see.

### When `clean` cannot delete a file

A file in a read-only folder is reported with exit code 73. The rest of the
work is still done for the files it did delete, so the generated file and
`pubspec.yaml` always match what is on the disk. `clean` only deletes the
folders it emptied: a placeholder folder holding a `.gitkeep` stays.

### A file gaining a sibling

When `logo.svg` joins `logo.png`, `Assets.images.logo` turns from an image
into a group, so every use of it stops compiling until you pick
`Assets.images.logo.png`. That is on purpose: the compiler shows you each
place to look at.

### Editing the generated file

Do not: `assets` and `clean` write it again from scratch. A file read-only on
the disk stops them with exit code 73.

## FAQ

### Do I have to commit `lib/gen/assets.g.dart`?

Yes. It is plain Dart that your app compiles, and committing it means a fresh
clone builds without running anything first. It is formatted, and its header
reminds you which command writes it.

### Why a command and not build_runner?

The file only changes when your assets change, which is rare. One explicit
command is faster, easier to follow, and does not need a watcher or a build
step in CI.

### Do the commands load images or decode JSON?

Yes, for the kinds it knows (see [The typed assets](#the-typed-assets)). An
image builds its widget with `image()`, an SVG draws itself with `svg()`, and
a JSON, CSV or text file loads and decodes itself with `await get()`, and
a Lottie animation plays itself. Any other file gives its bytes
with `await bytes()`, and `.path` gives the path to an API that wants one.

### Do the new kinds work on every platform?

Yes: fonts, shaders, sounds, binary files, JSON models and Lottie animations
work on iOS, Android, macOS, Windows, Linux and the web.

### How do I precache every image?

`Assets.allImages` lists them:

```dart
Future<void> precacheImages(BuildContext context) => Future.wait([
  for (final image in Assets.allImages) image.precache(context),
]);
```

### Do the commands need Flutter?

No. Only the typed assets do: `image()` and `svg()` build widgets, and
`get()` reads the bundle of the app. The commands import neither Flutter nor
the typed assets, so `dart run fiber_app:assets` runs as a plain Dart
program; a test of `fiber_app` checks it. The reading of the assets folder,
of the pubspec and of the getters the code uses lives in `fiber_app_lints`,
the analyzer plugin nested in `fiber_app`, so the `unused_asset` rule and
`dart run fiber_app:assets_unused` always agree.

### My assets are not in `assets/`. Can I still use the commands?

Yes, pass `--root`, and the same `--root` to `unused` and `clean`:

```sh
dart run fiber_app:assets --root resources
```

### `unused` lists a file I load by building its name at run time

Write the start of the path with its folder, `'assets/flags/$code.png'`, and
every file of `assets/flags/` counts as used. A name built from scratch, with
no folder in the text, cannot be followed: keep a getter call or a literal path
somewhere for those files.

### Why did a getter change name after `clean`?

Because the reason for its longer name disappeared. If `logo.svg` is deleted,
`logo.png` is no longer part of a group, and `Assets.images.logo.png` becomes
`Assets.images.logo`. `clean` renames it in the Dart files of the package for
you.

## How the code is organized

Each folder of `lib/src/tooling/assets/` of `fiber_app` holds one step of the
work, the typed assets an app reads live in `lib/src/media/assets/`, and the
tests under `test/src/tooling/assets/` and `test/src/media/assets/` follow the
same layout. The steps the
analyzer plugin also needs, such as the reading of `tree/`, of
`pubspec/reading/`, of `naming/` and of `usage/`, live in `lib/src/assets/` of `fiber/app/lints`,
the package `fiber_app_lints`:

| Folder | What it holds |
| --- | --- |
| `command/` | the three commands, `generate`, `unused` and `clean`, and their exit codes |
| `input/` | the command line and the app, checked before anything changes |
| `tree/` | the assets folder as files, groups and folders |
| `naming/` | turning file names into getters |
| `generation/` | the source of `assets.g.dart` |
| `media/assets/` | the typed assets the generated file gives, for the app, one folder per kind |
| `pubspec/` | reading and editing `pubspec.yaml` |
| `usage/` | the search for unused assets |
| `clean/` | deleting files and folders, and renaming the getters that changed |
| `io/` | finding and writing the files of the app |
| `errors/` | `AssetsException`, one case per reason a command stops |

`test/assets/scenarios/` runs the commands end to end, the scale ones on 5,000
assets.

## Related guides

- [strings](strings.md) does the same for your
  translations: typed getters generated from a CSV file, with the same
  `unused` and `clean` commands.
