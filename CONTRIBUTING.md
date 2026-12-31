# Contributing to Vaelo

Thank you for helping to make Vaelo better. This guide keeps changes easy to review and the app calm to use.

## Before you start

- **Bugs:** open an issue with the steps, what you expected, what happened, your phone and your Android version. The error list, which you find in the settings under About, holds nothing you wrote and helps a lot. Please do not attach a backup file, because it contains your personal data.
- **Ideas:** open an issue before you build something larger, so that we can agree on the direction.
- **Security problems:** report them privately, as described in [SECURITY.md](SECURITY.md), not in a public issue.

## Setup

See [Getting started](README.md#getting-started). In short:

```bash
flutter pub get
flutter run
```

## Principles

1. **Offline and private.** Vaelo has no internet permission and never will. Changes that need a server, analytics or an account cannot be accepted.
2. **One source of truth.** Features read from the database and never keep a second copy of the same fact.
3. **An own look.** Use the widgets in `lib/core/widgets`. Material and Cupertino widgets are not used, and a test makes sure of it.
4. **No hard-coded texts.** Every text lives in `lib/l10n/app_en.arb` with a description.
5. **Finished or not there.** Please do not add placeholders for features that do not work yet.

## Code

- Keep rules in `domain`, storage in `data` and widgets in `presentation`.
- Widgets show state and pass on events. Calculations belong in the domain, where they can be tested.
- Prefer small files with one purpose, and names over comments.
- Handle the empty, loading and error state of every screen.
- Ask before deleting anything the user has created.

### Changing the database

1. Change the tables in `lib/core/database/tables.dart`.
2. Increase `currentSchema` in `lib/core/database/app_database.dart`.
3. Run `dart run drift_dev make-migrations` and write the step in `migrations.dart`.
4. Write the same step for older backup files into `backupSteps` in that file.
5. Run `dart run build_runner build`.
6. Add tests that open the old version with data and restore an old backup, and read both with the new version.

Never change a schema version that has been released.

### Adding or changing texts

1. Add the key and its description to `lib/l10n/app_en.arb`. Use placeholders and ICU plurals instead of joining strings.
2. Add the key to every other `app_<code>.arb`. A missing text fails the tests.
3. Run `flutter gen-l10n`.

Use `FitText` for short labels in tight places. It makes long translations a little smaller instead of cutting them. Use `EdgeInsetsDirectional`, `AlignmentDirectional` and `start`/`end`, so that Arabic is mirrored correctly.

### Languages

**Improving a translation:** change the text in `lib/l10n/app_<code>.arb`, run `flutter gen-l10n` and describe in the pull request why the new wording is better. The `@` entries in `app_en.arb` explain where each text appears. Write the way the language's own apps do, not word for word.

**Adding a language:**

1. Copy `lib/l10n/app_en.arb` to `lib/l10n/app_<code>.arb` and remove the `@` entries except `"@@locale"`.
2. Set `"@@locale"` to the same code, write the name of the language into `settingsLanguageName` and translate the other values.
3. If the language has more plural forms than `one` and `other`, use them and add them to `_pluralForms` in `test/localization_test.dart`.
4. Add the language to `android/app/src/main/res/xml/locales_config.xml`.
5. Translate the names and the examples of the widgets in `android/app/src/main/res/values/strings.xml` into a folder `values-<code>` next to it.
6. Run `flutter gen-l10n` and `flutter test`. The tests visit every screen in the new language by themselves.

The new language appears in the settings by itself.

### Changing the look

Check your screen in light and dark, on a small phone, with the largest text and in Arabic. Everything that can be tapped needs an area of 48 by 48. `flutter test tool/capture_screens_test.dart` renders the real app into `build/screens`. The pictures in `assets/screenshots/raw` are the same ones, saved as WebP.

## Before you open a pull request

```bash
dart format lib test tool
dart analyze lib test tool
flutter test
```

All three must pass without warnings. Please also:

- add tests for new rules and for every bug you fix,
- keep a pull request to one topic,
- describe what changed for the user, with a screenshot if it is visible.

By contributing you agree that your work is released under the [MIT License](LICENSE).
