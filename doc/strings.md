# strings

The strings of `fiber_app` turn one CSV file of translations into typed Dart getters. You
keep every string of your app in a spreadsheet, one row per string and one
column per language, and one command writes a class `S` you use like this:

```dart
Text(S.common.next) // Next, or Suivant on a phone in French
```

No ARB files, no `flutter gen-l10n`, and `flutter_localizations` only if you
want the Material widgets translated too.

## Why

Translations usually live in one file per language. They drift apart: a key
added in English and forgotten in Portuguese, a typo in a key that only shows
as a blank label, strings nobody uses anymore that translators keep paying
for.

A single CSV fixes most of that:

- every language of a string sits on the same row, so a missing translation is
  an empty cell you can see;
- a spreadsheet is something translators and product people already know how
  to edit;
- the generated getters are checked by the compiler, so a wrong key does not
  build;
- two commands list and remove the strings your code no longer reaches.

## Install

An app gets the strings through `fiber_app`, with nothing to add to its
pubspec. The commands run under the names of `fiber_app`:

| Command | What it does |
| --- | --- |
| `dart run fiber_app:strings` | Writes `lib/gen/strings.g.dart` from the CSV file |
| `dart run fiber_app:strings_unused` | Lists the strings the code never uses |
| `dart run fiber_app:strings_clean` | Removes their rows, after asking |
| `dart run fiber_app:strings_common` | Moves the texts written on several rows to `common` |

The [fiber_app README](../README.md) shows the whole setup.

The generated file only needs Flutter, and `fiber_app` when the app has
it. Your app never imports the code of the commands.

The commands are also classes of `fiber_app`, in `lib/src/tooling/strings`
(`GenerateStringsCommand`, `UnusedStringsCommand`, `CleanStringsCommand`,
`CommonStringsCommand`), which the scripts of `bin/` run.

## Usage

### Writing the CSV

In an app, the file lives at `lib/src/common/strings/strings.csv`, in a
folder of its own among what the screens share; the lints of the app report
a CSV of texts anywhere else. Create it:

```csv
group;id;en;fr;pt_BR
common;next;Next;Suivant;Próximo
common;cancel;Cancel;Annuler;Cancelar
welcome;title;Shelf;Shelf;Shelf
welcome;next;Get started;Commencer;Começar
auth;sign_in;Sign in;Se connecter;Entrar
auth;password_hint;At least 8 characters.;Au moins 8 caractères.;
settings;language_hint;"Choose a language; the app changes at once.";"Choisissez une langue ; l'app change tout de suite.";"Escolha um idioma; o app muda na hora."
```

The first row is always `group;id`, then one column per language. Each next
row is one string. The group becomes a field of `S`, the id a getter of that
group.

### Generating `S`

From the root of the app:

```sh
dart run fiber_app:strings lib/src/common/strings/strings.csv
```

It writes `lib/gen/strings.g.dart`. Use another path with `--output`:

```sh
dart run fiber_app:strings lib/src/common/strings/strings.csv --output lib/gen/strings.g.dart
```

Then read your strings:

```dart
import 'package:my_app/gen/strings.g.dart';

Text(S.welcome.title);
Text(S.auth.signIn);
Text(S.settings.languageHint);
```

Run the command again after each change of the CSV, and commit both files.

### The language of the phone

With nothing else to set up, every getter answers in the first language of the
phone that your CSV has. When the exact tag is missing, the closest column of
the same language wins: the same script counts more than the same region, and
a column without script or region fits any. So a phone in `fr-CA` gets `fr`,
`zh-Hant-TW` gets `zh-Hant` rather than `zh-Hans`, and `pt-PT` gets `pt` rather
than `pt-BR`. A phone in a language you do not have gets the first column of
the file.

### Following the language of the app

To let Flutter resolve the language and rebuild the widgets when it changes,
add `S.delegate` to your app:

```dart
MaterialApp(
  localizationsDelegates: const [
    S.delegate,
    ...GlobalMaterialLocalizations.delegates,
  ],
  supportedLocales: S.delegate.supportedLocales,
  home: const WelcomePage(),
)
```

`GlobalMaterialLocalizations` comes from `flutter_localizations` and
translates the Material widgets (the back button, the text fields). `S`
itself does not need it.

A widget that must rebuild when the language changes calls `S.of(context)`
once in its `build`, which makes it depend on the language:

```dart
@override
Widget build(BuildContext context) {
  S.of(context);
  return Scaffold(
    appBar: AppBar(title: Text(S.common.settings)),
  );
}
```

### Letting the user pick a language

The generated enum `Language` has one value per column, each with its
BCP 47 `tag` and its `locale`. `S.languages` lists them, first column first.

The strings always follow the language of the app: there is no second
setting to keep in sync with it. To let the user pick one, give its locale
to `MaterialApp.locale`, and `null` to follow the phone again. Flutter
resolves it, `S.delegate` hands it to `S`, and the widgets rebuild:

```dart
final class AppLanguage extends ChangeNotifier {
  Language? _choice;

  Language? get choice => _choice;

  Locale? get locale => _choice?.locale;

  void choose(Language? choice) {
    _choice = choice;
    notifyListeners();
  }
}
```

```dart
ListenableBuilder(
  listenable: language,
  builder: (context, _) => MaterialApp(
    locale: language.locale,
    localizationsDelegates: const [
      S.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ],
    supportedLocales: S.delegate.supportedLocales,
    home: WelcomePage(language: language),
  ),
)
```

### The language shown, and one string in another language

```dart
S.current;                            // the language shown
S.languageOf(Language.fr).home.title; // one string in a given language
```

`S.current` is the language the app resolved through `S.delegate`. Code
that runs before the delegate loads, or an app without the delegate, gets
the first language of the phone the CSV has, else the first column.

Sometimes a text must not follow the app: a notification sent to someone
who reads French, while this phone shows English. `S.languageOf` gives every
group in the language you name, and `S.home.title` keeps following
`S.current`:

```dart
final title = S.languageOf(receiver.language).home.title;
```

Dates, prices and units do the same with `Format.languageOf`, which takes
the same `Language`:

```dart
Format.languageOf(receiver.language).date.long(order.date);
```

### Listing the unused strings

```sh
dart run fiber_app:strings_unused lib/src/common/strings/strings.csv
dart run fiber_app:strings_unused lib/src/common/strings/strings.csv --include-test --fail
```

A string is used when the code of `lib/` reaches it (`S.common.next`,
`strings.S.common.next` through an import prefix, or
`S.languageOf(Language.fr).common.next`), or reaches its whole group
(`final group = S.common;`, or `S.common` given to a function).
`final french = S.languageOf(Language.fr);` may read any string later, so
it keeps them all, and `common` moves nothing while the code holds it.
`S.common?.next` counts like `S.common.next`. Only code
counts: commented code and doc comment references such as `[S.common.next]`
do not. `--include-test` also reads `test/`, and
`--fail` makes the command exit with an error when something is unused, for CI.

Run it from the root of the package: without a `lib` folder the command stops,
since every string would look unused.

### Removing the unused strings

```sh
dart run fiber_app:strings_clean lib/src/common/strings/strings.csv            # asks first
dart run fiber_app:strings_clean lib/src/common/strings/strings.csv --dry-run  # shows only
dart run fiber_app:strings_clean lib/src/common/strings/strings.csv --yes      # for CI
```

`clean` removes the rows of the unused strings from the CSV, keeping every
other character of the file as it was, then writes `lib/gen/strings.g.dart`
again. When `--dry-run` and `--yes` are both given, the dry run wins.

### Moving repeated texts to `common`

Two screens often end up writing the same words, each in its own group:

```
tasks;settings;Settings;Réglages
settings;title;Settings;Réglages
```

When two rows or more have the same text in every language, they are one
text, and it belongs in `common`:

```sh
dart run fiber_app:strings_common lib/src/common/strings/strings.csv            # asks first
dart run fiber_app:strings_common lib/src/common/strings/strings.csv --dry-run  # shows only
dart run fiber_app:strings_common lib/src/common/strings/strings.csv --yes      # for CI
```

```
2 texts to move to common:
  S.app.title, S.tasks.title -> S.common.tasks
  S.tasks.settings, S.settings.title -> S.common.settings
```

`common` replaces those rows with one row of `common`, renames every
`S.tasks.settings` and `S.settings.title` of `lib/` and `test/` to
`S.common.settings`, then writes `lib/gen/strings.g.dart` again. A text
that `common` already holds keeps its row there. Otherwise the new id is the
text itself when it is short (`Settings` gives `settings`), or the id of
the first row. A family whose group some code reads whole, as
`final texts = S.tasks;`, is left alone, since renaming could not reach that
code.

The rows only count as the same text when every language agrees: `Open` as
`Ouvrir` and `Open` as `Ouvert` stay apart.

### Options

| Option | Default | Used by |
| --- | --- | --- |
| `<strings.csv>` | required, first | all |
| `--output <file.dart>` | `lib/gen/strings.g.dart` | all |
| `--include-test` | off | `unused`, `clean` |
| `--fail` | off | `unused` |
| `--dry-run` | off | `clean`, `common` |
| `--yes` | off | `clean`, `common` |

The CSV file and the options may come in any order. A command refuses an
option it does not use (`unused --yes`), with its usage line, rather than
ignoring it.

## CSV rules

- Cells are separated by `;`, not `,`, so commas in a sentence need no quotes.
  A file separated by commas is refused with a hint, rather than read as one
  column.
- A cell that starts with a double quote may hold `;` and line breaks up to
  its closing quote, and `""` inside it stands for one `"`. A quote elsewhere
  in a cell is a plain character: `Say "hi"` needs no quoting.
- The first row is `group;id` followed by at least one language. The first
  language is the one used when nothing else fits. Empty cells at the end of a
  row, as some spreadsheets export them, are ignored.
- A language is a BCP 47 tag a Flutter `Locale` can hold: a language, then
  optionally a script and a region (`en`, `pt-BR`, `zh-Hant-TW`, `es-419`). It
  may be written `pt_BR`, `pt-BR` or `pt-br`: it is read as `pt-BR`, and its
  enum value is `Language.ptBr`. A tag that cannot name an enum value gets
  `language` in front (`is` gives `Language.languageIs`). The same language
  twice is refused.
- Groups and ids are written in lowerCamelCase in the code: `sign_in`,
  `sign-in` and `sign in` all give `signIn`. They must start with a letter, use
  letters, digits and `_`, and not be a Dart keyword. Keys do not nest: put
  `home.title` in the group `home` and the id `title`, since a dot in a cell
  is refused.
- The same id may appear in two groups (`common.next` and `welcome.next`), but
  only once in each group.
- An empty cell is not an empty string: the getter falls back to the first
  translated text of its row. In the CSV above, `S.auth.passwordHint` gives
  the English text on a phone in Portuguese.
- Texts are kept exactly as written, spaces included, and anything is allowed
  in them: `$`, `\`, quotes, braces, emoji, right to left scripts, HTML.
- Blank rows are skipped. Line ends may be `\n`, `\r\n` (Windows) or `\r`
  (old Mac files), and a byte order mark at the start is ignored.
- The file is UTF-8, which a spreadsheet writes when you export as
  "CSV UTF-8". Another encoding is refused with the line of its first wrong
  character, rather than turning accents into garbage in every text.

When a rule is broken, `strings` stops with the line number and what is wrong,
and writes nothing: it never writes a strings file that guesses. Each refusal
is a typed `FormatException` (a `CsvSyntaxException`, a `StringTableException`,
an `UnsupportedLanguageTag` or a `NotUtf8CsvFile`), for a tool that reads the CSV file through
`package:fiber_app_lints/strings.dart`, the reading of the strings that the
commands and the analyzer plugin share.

## FAQ

### Does the CSV ship with the app?

No. Every text is compiled into `lib/gen/strings.g.dart`, so the CSV does not
need to be declared in `pubspec.yaml` and nothing is loaded at start up.

### Why a getter and not `S.of(context).common.next`?

Because most code that needs a string is not a widget: a view model, a
notification, an error message. The getters read `S.current`, which works
anywhere. `S.of(context)` is only there to make a widget rebuild:
`S.of(context).common.next` does not compile, since the groups are static
fields of `S`.

### How do I show the name of each language in the settings?

Keep the names in their own group, with the same text in every column, so a
user lost in a language they cannot read still finds their own:

```csv
language_names;english;English;English;English
language_names;french;Français;Français;Français
```

```dart
String labelOf(Language language) => switch (language) {
  Language.en => S.languageNames.english,
  Language.fr => S.languageNames.french,
  Language.ptBr => S.languageNames.portugueseBrazil,
};
```

The switch is exhaustive, so adding a column to the CSV tells you where to add
its name.

### How do dates and prices follow the same language?

On their own. When your package depends on `fiber_app`,
the generated `S.delegate` also gives the language to `format` each time
Flutter resolves it: it calls `Format.set(() => S.current.tag)`, and
ties `Currency.current` to the region of the phone and to `S.current`. There
is nothing to write in `main`, as long as `S.delegate` is in the
`localizationsDelegates` of the app.

The region is read from `PlatformDispatcher.instance`, which exists before
the binding of Flutter, so a test that calls `S.delegate.load` on its own
works too. A package that does not depend on `fiber_app` gets a delegate
that only tells `S` the language.

For one date or price in another language, pass the generated `Language` to
`Format.languageOf`:

```dart
Format.languageOf(Language.fr).currency.format(money: total); // 12,50 €
```

This works because `Language` implements `TaggedLanguage`, an interface of
`format` with one getter, `tag`. The command adds `implements TaggedLanguage`
only when the app can see `format`: it reads the `dependencies` of the
`pubspec.yaml` above the generated file, and imports `TaggedLanguage` from
`package:fiber_app/fiber_app.dart` when `fiber_app` is there. A package
without it gets a `Language` that implements nothing, and its file compiles
as before.

### What does the tool refuse, and why?

Everything it would otherwise have to guess. Each case stops with the line and
the reason, exit code 65 for a CSV with a mistake:

| In the CSV | Why it is refused |
| --- | --- |
| An empty file, or a header that is not `group;id;<languages>` | There is nothing to generate. |
| A row with more filled cells than the header | Usually a `;` in a text that should have been quoted. |
| A quote that never closes, or text after a closing quote | The rest of the file would be swallowed into one cell. |
| A language like `english`, `fr fr` or `sl-rozaj` | A Flutter `Locale` cannot hold it. |
| The same language twice (`pt_BR` and `pt-br`) | Two enum values would have the same name. |
| An id twice in a group, even spelled differently (`sign_in`, `signIn`) | Both would be the same getter. The error names both lines. |
| A group named `current`, `languages`, `delegate`, `of` or `language_of` | `S` already has a member of that name. |
| A group named `int` or `identical` | The code of `S` reads that name, which the group would hide. |
| A file that is not UTF-8 (`Café` saved as Latin-1) | Its accents would be read wrong. |
| A Dart keyword, a name starting with a digit, or with accents (`class`, `1st`, `café`) | It cannot name a getter. |

A CSV at `lib/src/common/strings.csv`, where apps kept it before, is not read
either, whether the command names it or names
`lib/src/common/strings/strings.csv` while the file is still at the former
place. The command stops with exit code 66 and the move to run from the app
folder:

```sh
mkdir -p lib/src/common/strings && git mv lib/src/common/strings.csv lib/src/common/strings/strings.csv
```

Two groups spelled differently but equal in lowerCamelCase (`sign_in` and
`signIn`) are one group, since the code writes them the same way.

### Does `unused` see strings used by another package?

No. It reads the `lib` folder (and `test` with `--include-test`) of the
package it runs in. If a feature package reads the strings of the app, run
`unused` there too before trusting `clean`, or keep those strings in the CSV
of that package.

### How big can the CSV get?

10,000 strings in three languages are read in under 0.1 s and generated in
about 1 s, and `unused` or `clean` take a few seconds, most of it reading the
Dart code.

### Are plurals or placeholders supported?

Not in the CSV. A getter returns a fixed `String`, and `{name}` in a text stays
`{name}`. Build a sentence with a number in your code, or use `format` for relative times, durations and units,
which handle the plural forms of every language.

## How the code is organized

The words below mean one thing each, in the code as in this README:

| Word | Meaning |
| --- | --- |
| group | a family of strings, the first column (`common`), a field of `S` |
| id | the name of a string in its group, the second column (`next`), a getter |
| key | a group and an id together (`common.next`), which names one string |
| language | a column after the id, as a BCP 47 tag (`pt-BR`) |
| text | what one cell holds: a string in one language |
| fallback | the first text of a row that is not empty, shown in a language without its own |

`lib/src/tooling/strings` of `fiber_app` has one folder per step of the work. The
steps the analyzer plugin also needs, such as `csv`, `table`, `usage`, the
generation and the sharing of repeated texts, live in `lib/src/strings` of
`fiber/app/lints`, the package `fiber_app_lints`, so the strings rules and
the commands always agree:

| Folder | What it holds |
| --- | --- |
| `csv` | reading the CSV file, and removing rows from it |
| `languages` | `LanguageTag`, a column of the CSV as a language |
| `naming` | turning the cells into Dart names |
| `table` | `StringTable`, the strings by group and id, and the mistakes it refuses |
| `generation` | the source of `strings.g.dart` |
| `usage` | finding the strings the code reaches |
| `generate`, `unused`, `clean`, `common`, `options`, `shared` | the command line and the commands |

The tests follow the same tree under `test/src/tooling/strings`, and
`test/strings/scenarios` holds
the end to end cases, some of which compile a real Flutter app.

## Related guides

- [format](format.md) writes dates, prices, durations and units in the
  same language as your strings.
- [assets](assets.md) generates typed accessors for your assets, with
  the same `unused` and `clean` commands.
