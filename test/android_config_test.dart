import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/l10n/l10n.dart';

import 'support/app_version.dart';

/// Android settings that fail silently on a phone when they are wrong.
void main() {
  const main = 'android/app/src/main';
  final manifest = File('$main/AndroidManifest.xml').readAsStringSync();

  test('release builds keep the notification icon', () {
    final gateway = File('lib/core/notifications/local_notification_gateway.dart')
        .readAsStringSync();
    final icon = RegExp(r"AndroidInitializationSettings\('(\w+)'\)")
        .firstMatch(gateway)!
        .group(1)!;
    expect(File('$main/res/drawable/$icon.xml').existsSync(), isTrue);
    expect(File('$main/res/raw/keep.xml').readAsStringSync(), contains('@drawable/$icon'));
  });

  test('Vaelo asks for nothing beyond its reminders and its lock', () {
    final permissions = RegExp(r'<uses-permission android:name="android\.permission\.(\w+)"')
        .allMatches(manifest)
        .map((match) => match.group(1))
        .toSet();
    expect(permissions, {
      'POST_NOTIFICATIONS',
      'RECEIVE_BOOT_COMPLETED',
      'SCHEDULE_EXACT_ALARM',
      'USE_BIOMETRIC',
      'VIBRATE',
    });
  });

  test('reminders return after a restart and data stays out of cloud backups', () {
    expect(manifest, contains('ScheduledNotificationBootReceiver'));
    expect(manifest, contains('android.intent.action.BOOT_COMPLETED'));
    expect(manifest, contains('android:allowBackup="false"'));
  });

  test('Android offers the same languages as the app', () {
    expect(manifest, contains('android:localeConfig="@xml/locales_config"'));
    expect(manifest, contains('android:supportsRtl="true"'));
    final offered = RegExp('<locale android:name="([^"]+)"')
        .allMatches(File('$main/res/xml/locales_config.xml').readAsStringSync())
        .map((match) => matchLocale(parseLocale(match.group(1)!)))
        .toList();
    expect(offered, hasLength(AppLocalizations.supportedLocales.length));
    expect(offered.toSet(), AppLocalizations.supportedLocales.toSet());
  });

  test('release APKs are named after the app and share the number of their version', () {
    final gradle = File('android/app/build.gradle.kts').readAsStringSync();
    expect(gradle, contains(r'"Vaelo-v$it$abi$suffix.apk"'));
    expect(
      File('android/gradle.properties').readAsStringSync(),
      contains('\nforce-version-code-ignoring-abi=true\n'),
    );
  });

  test('the version comes from pubspec.yaml, and the documents name the same one', () {
    final (:version, build: _) = appVersion();
    final changes = RegExp(
      r'^## (.+?)\r?$',
      multiLine: true,
    ).allMatches(File('CHANGELOG.md').readAsStringSync()).map((match) => match.group(1));
    expect(changes, [version]);
    final files = RegExp(r'Vaelo-v(\d+\.\d+\.\d+)')
        .allMatches(File('README.md').readAsStringSync())
        .map((match) => match.group(1));
    expect(files.toSet(), {version});
  });

  test('only sharing, the launcher and the quick settings open the app from outside', () {
    final open = {
      for (final match in RegExp(
        r'<(?:activity|receiver|service|provider)\s[^>]*?android:name="([^"]+)"[^>]*>',
      ).allMatches(manifest))
        if (match[0]!.contains('android:exported="true"')) match[1]!: match[0]!,
    };
    expect(open.keys, ['.MainActivity', '.ShareActivity', '.NewTaskTile']);
    expect(
      open['.NewTaskTile'],
      contains('android:permission="android.permission.BIND_QUICK_SETTINGS_TILE"'),
    );
  });

  test('signing secrets stay out of the repository', () {
    final ignored = File('android/.gitignore').readAsStringSync();
    expect(
      ignored,
      allOf(contains('key.properties'), contains('*.jks'), contains('*.keystore')),
    );
  });
}
