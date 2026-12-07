# strings example

One screen in English and French. Every text comes from `assets/strings.csv` through the generated `S` in `lib/gen/strings.g.dart`. It shows:

- the texts following the language of the phone, with nothing to set up;
- `S.delegate` in `MaterialApp`, next to `GlobalMaterialLocalizations`, so the Material widgets switch language too;
- a button per language of `S.languages`, which sets `MaterialApp.locale` (the strings follow it through `S.delegate`, and `S.current` tells which language is shown), and one that goes back to the language of the phone;
- in its test, `S.languageOf(Language.fr).home.title`: one text in a given language whatever the app shows, as a notification for someone else would need;
- the same id in two groups (`S.common.next` and `S.home.next`) with two different texts;
- an empty cell (`home.english_only` in French) falling back to the first text of its row;
- a quoted cell holding a `;`.

## Run it

```sh
flutter test
flutter create --empty .
flutter run
```

The example has no platform folders, which is why `flutter create` comes first.

## Change a string

Edit `assets/strings.csv`, then from this folder:

```sh
dart run fiber_app:strings assets/strings.csv
dart run fiber_app:strings_unused assets/strings.csv
```

The first command writes `lib/gen/strings.g.dart` again, the second lists the strings the code does not use.
