# The history of assets

assets was the package `fiber_assets`, in `packages/app/gen/assets`, until it moved into `fiber_app`,
under `lib/src/assets`. Its changes from then on are in the
[CHANGELOG of fiber_app](../CHANGELOG.md). Below is its own changelog as
it was when it moved: the paths, the imports and the package names it
gives are those of the former package.

## Last changes before the move

- The package moves from `packages/gen/assets` to `packages/app/gen/assets`. Its name does not change: imports stay the same.
- Fonts: the `.ttf` and `.otf` files of a family give one getter, a `GenAssetFont` with `family` and `style(...)`. The command reads the family, weight and style from the tables of each file, or from its name when they cannot be read, and declares the files under `flutter: fonts:`, appending to a family declared by hand and leaving its entries as they are.
- Shaders: a `.frag` file gives a `GenAssetShader`, whose `program()` loads the `FragmentProgram`, and is declared under `flutter: shaders:`. A folder that holds a shader gets its other files one by one under `assets:`, and the command stops on a shader under a folder declared by hand, which Flutter refuses (`ShaderDeclaredAsAsset`).
- Lottie: a `.lottie` file, and a `.json` file with the keys `v`, `fr`, `ip`, `op` and `layers`, give a `GenAssetLottie`, whose `lottie(...)` builds the widget that plays it. fiber_assets now depends on `lottie`, written in Dart only.
- Sounds: `.mp3`, `.wav`, `.m4a`, `.aac`, `.ogg` and `.flac` give a `GenAssetAudio`, with `bytes()`.
- Typed JSON: the new `fiber_assets: json:` section of `pubspec.yaml` maps a JSON file to a `@Json` model and its library. Its getter is a `GenAssetModelFile`, or a `GenAssetModelListFile` for an array, whose `get()` gives the model; a file that does not fit throws a `GenAssetException` with the code `jsonModelMismatch`, naming the file and the key. fiber_assets now depends on `fiber_json`.
- **Breaking**: a file of no known kind gives a `GenAssetBinary`, with `path` and `bytes()`, instead of its `String` path: write `Assets.videos.intro.path` where the path was used.
- **Breaking**: Rive support is removed, with the companion package `fiber_assets_rive`, `GenAssetRive` and `GenAssetRiveRenderer`. A `.riv` file is now a `GenAssetBinary`, like any file of no known kind, and the command no longer warns about it.
- **Breaking**: `unused` counts a font as used when the code names its family or reaches its getter; its line in `fonts:` alone no longer keeps it. `clean` removes the fonts and shaders it deletes from `fonts:` and `shaders:`, and a family left empty.

## 1.0.0

- **Breaking**: a getter gives a typed asset, from the new library `package:fiber_assets/asset_types.dart`, for the files whose kind it knows: `GenAssetImage` for `.png`, `.jpg`, `.jpeg`, `.webp`, `.gif`, `.bmp` and `.wbmp`, with `image()`, `provider` and `precache()`; `GenAssetSvg` for `.svg`, with `svg()` and `precache()`; `GenAssetJsonFile`, `GenAssetCsvFile` (`.csv`, `.tsv`) and `GenAssetTextFile` (`.txt`, `.md`, `.yaml`, `.yml`, `.xml`, `.html`, `.htm`), whose `get()` loads the file and gives a `GenAssetJson`, a `GenAssetCsv` or a `GenAssetText`, members of the sealed `GenAssetContent`. A file of another kind keeps its `String` path, and `Assets.all` stays a `List<String>`. `Assets.allImages` lists every image, and the name `allImages` is taken at the root like `all`.
- The generated file imports the typed assets from `package:fiber_app/fiber_app.dart` when the app depends on `fiber_app`, else from `package:fiber_assets/asset_types.dart`; the new option `--import <library>` names another library. `assetsSourceOf` takes `root` and `runtimeImport`, and `AssetsInput` gains `runtimeImport`.
- fiber_assets now depends on Flutter and `flutter_svg`, for the typed assets only: the commands and `package:fiber_assets/assets.dart` and `commands.dart` still import neither, so `dart run fiber_assets:generate` runs as before. Its tests run with `flutter test`.
- **Breaking**: the package assets is renamed fiber_assets: import `package:fiber_assets/...` and declare `fiber_assets` in the pubspec. No class changes its name.
- A name whose accent is stored apart from its letter, as macOS can store
  `crème`, now gives the same getter as the name written whole
  (`Assets.creme`), instead of splitting the word (`Assets.creMe`).
- `generate` warns about each file in a sub-folder of a resolution variant
  folder (`images/2.0x/icons/home.png`), which Flutter never loads and which
  used to be left out silently. `AssetFolder` gains
  `variantSubfolderFiles` and `allVariantSubfolderFiles`.
- `clean` lists the resolution variants of a file by the name of their
  folder (`1.5x`, `2.0x`, `3.0x`), whatever order the disk lists them in.

- **Breaking**: the commands share one vocabulary. The base class
  `AssetsTool` is `AssetsCommand`, and the `generate` command, which was
  `AssetsCommand`, is `GenerateAssetsCommand`, next to `UnusedAssetsCommand`
  and `CleanAssetsCommand`. `AssetsCommand.execute` is no longer overridden:
  it reads and checks the app, then calls the new `perform(input, console)`
  of each command, which also declares its `optionsUsage` and `access`.
- **Breaking**: `CommandExit.of(exception)` is replaced by
  `AssetsException.exit`. The cases of `AssetsException` fall in four new
  sealed families, one per exit code: `AssetNamingException` (65),
  `MissingInputException` (66), `UnsafeProjectException` (78), and
  `WriteFailure` (73) on its own.
- **Breaking**: `AssetFolder`, `AssetGroup` and `AssetFile` are the cases of
  the new sealed `AssetMember`, folders and groups through the new sealed
  `AssetContainer`, whose `members` list the getters of its class.
  `AssetFolder` has a public constructor. Paths are `AssetPath` and chains
  `AssetChain`, two extension types of `String` (`child`, `member`,
  `starts`).
- **Breaking**: `writeAssets` is `assetsSourceOf`, since it returns the
  source and writes nothing. `findUnusedAssets` takes the `AssetsInput` of
  the command, now exported with `readAssetsInput` and `CommandAccess`, and
  `AssetsInput.root` is `assets`; the input no longer holds the pubspec
  text. `AssetOptions.includeTests` is `includesTests`, `failOnUnused` is
  `failsOnUnused`, and the new `codeFolders` lists the folders `unused`
  reads. `renamedChains` returns a `Map<AssetChain, AssetChain>`.
- `AssetUsages` decides with the new sealed `UsageEvidence`: `ReachedChains`,
  `WrittenPaths`, `PathStarts` and `PathEnds`.
- The library is organized by role under `lib/src/` (`command`, `input`,
  `tree`, `naming`, `generation`, `pubspec`, `usage`, `clean`, `io`,
  `errors`), and the tests mirror it. The output, messages and exit codes of
  the commands are unchanged.
- **Breaking**: the package bundle is renamed assets (`package:fiber_assets/assets.dart`, `package:fiber_assets/commands.dart`), in `packages/app/gen/assets`. Its executables are `assets:generate`, `assets:unused` and `assets:clean`, `BundleCommand` is `AssetsCommand`, `BundleException` is `AssetsException`, and the generated file starts with `// Generated by assets`.
- **Breaking**: two files or folders of a folder that ask for the same
  getter (`logo_dark.png` and `logo-dark.png`, `photo.JPG` and `photo.jpg`,
  two CJK names) now stop `generate`, `unused` and `clean` with exit code 65
  and the new `AssetNameCollision`, instead of a number that hung on the
  order of the names (`png2`, `asset2`). Private class names still get a
  number.
- **Breaking**: `AssetNameConflict` is now one case of the new sealed
  `AssetsException`, with `AssetNameCollision`, `AssetSymlinkLoop`,
  `AssetsRootNotFound`, `AssetsRootOutsideProject`, `AssetsRootHoldsCode`,
  `PubspecNotFound`, `InvalidPubspec`, `FolderDeclaredAsFile`,
  `InvalidOutput`, `ForeignOutput`, `UnreadableSource` and `WriteFailure`.
  `readAssetTree` throws `AssetsRootNotFound` instead of a
  `FileSystemException`.
- **Breaking**: the commands take their name positionally:
  `const GenerateAssetsCommand(CommandName('fiber_app:assets'))`. Each command has a
  new `execute(arguments, project:, console:)` that works on any folder,
  writes to a `CommandConsole` and returns the `CommandExit`; `run` uses it on
  the current folder and the terminal. `CommandExit` gains `success` (0),
  `cannotWrite` (73) and `invalidProject` (78), and each `AssetsException`
  gives its code through `exit`.
- `generate` and `clean` check the whole project before writing anything:
  they need a `pubspec.yaml` (from a sub-folder, the message names the root
  of the app), refuse a `--root` that is `.`, outside the app or holds code,
  an `--output` that is not a `.dart` file of the app or was not written by
  the assets package, an invalid pubspec (YAML error, `flutter: assets:` that is not a
  list...) and a folder declared without its trailing slash. Before, a
  wrong `--root .` let `clean` delete `lib/` and `pubspec.yaml`, and an
  `assets:` written as a text was replaced.
- A file that cannot be written now stops the command with exit code 73 and
  a message instead of a stack trace. `clean` reports the files it cannot
  delete, finishes the work for the others and exits with 73.
- `clean` keeps the unused files under a symbolic link to a folder, which it
  used to delete outside the app, and a link loop under the assets folder
  stops the commands. `deleteEmptyFolders` takes the deleted files and only
  deletes the folders they emptied, never a link.
- `clean` renames the changed getters in every Dart file of the package
  (`integration_test/`, `bin/`, `tool/`... too, not hidden folders, `build/`
  or a nested package such as `example/`), across comments and import
  prefixes, keeping the layout of the chain.
- `unused` counts a chain behind an import prefix (`gen.Assets...`), a path
  in adjacent strings, a `packages/<name>/` path and the end of an
  interpolated path (`'$folder/logo.png'`), and no longer counts doc comment
  references. `--include-test` also reads `integration_test/`. A Dart file
  that is not UTF-8 stops it with exit code 66.
- Names: Latin letters lose their accent (`café` gives `cafe`), `await` and
  `yield` get `asset` in front, and `all.png` at the root gives `assetAll`.
- `generate` warns about resolution variants without their main file, adds a
  missing `flutter:` section at the end of the pubspec, and counts
  `./assets/images/` as `assets/images/`.
- `clean` removes many pubspec lines in one pass (2,500 lines out of 5,000:
  about 0.5 s instead of 8 s), keeping comments and line endings.

- **Breaking**: files of a folder that share a name and differ by their
  extension are grouped. `Assets.images.logo` now gives a class with one
  getter per extension, `Assets.images.logo.png` and `Assets.images.logo.svg`,
  instead of `Assets.images.logoPng` and `Assets.images.logoSvg`. A file alone
  with its name keeps its plain `String` getter, and `Assets.all` still lists
  every file. Replace `logoPng` with `logo.png` in your code, then run
  `dart run assets:generate` again.
- The extension of a group is what follows the last dot (`backup.tar.gz` gives
  `gz`), named by the same rules as the getters (`.9patch` gives
  `asset9patch`).
- A folder named like a group of files next to it now stops `generate`,
  `unused` and `clean` with the new exit code `CommandExit.nameConflict` (65)
  and a message; `readAssetTree` throws the new `AssetNameConflict`.
- **Breaking**: `AssetFile` takes a `chain` (`Assets.images.logo.png`), which
  replaces `AssetFolder.chainOf`. `AssetFolder.files` lists every file of the
  folder, the new `loneFiles` those with a getter of their own and the new
  `groups` the `AssetGroup`s. `AssetFolder.className` gets a number when two
  generated classes would share a name.
- `clean` follows the new shape: deleting `logo.svg` turns
  `Assets.images.logo.png` back into `Assets.images.logo` in the code, and
  `unused` counts `Assets.images.logo.png` as a use of `logo.png` only.
- `AssetOptions.cleanMode` (a `CleanMode`: `ask`, `confirmed`, `dryRun`)
  replaces `isConfirmed` and `isDryRun`; `--dry-run` still wins over
  `--yes`.
- `dart run assets:generate`: generates `lib/gen/assets.g.dart` from the
  assets folder (`Assets.images.icons.home`, `Assets.all`), and declares in
  `pubspec.yaml` the folders it does not list yet.
- `dart run assets:unused`: lists the assets nothing uses, read from the
  syntax tree of the code and from `pubspec.yaml`.
- `dart run assets:clean`: deletes the unused assets and their
  resolution variants after confirmation (`--yes`, `--dry-run`), deletes the
  folders left empty, removes their lines from `pubspec.yaml`, follows the
  getters renamed in the code, and generates the file again.
- The three commands are classes in the new library
  `package:fiber_assets/commands.dart`: `AssetsCommand`, `UnusedAssetsCommand` and
  `CleanAssetsCommand`, each with a `CommandName` for its usage line, and
  `CommandExit`. The scripts of `bin/` only run them, with the same
  arguments, output and exit codes, and `fiber_app` runs them as
  `fiber_app:assets`, `fiber_app:assets_unused` and `fiber_app:assets_clean`.
- Breaking: every function, method and constructor with two or more parameters takes them all named, and one parameter stays positional: `readAssetTree(project:, root:)`, `memberNameOf(text:, reserved:)`, `AssetsCommand.execute` and the helpers of the commands. The generated `assets.g.dart` is unchanged.
