import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/l10n/l10n.dart';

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

  test('Vaelo asks for nothing beyond its reminders', () {
    final permissions = RegExp(r'<uses-permission android:name="android\.permission\.(\w+)"')
        .allMatches(manifest)
        .map((match) => match.group(1))
        .toSet();
    expect(permissions, {
      'POST_NOTIFICATIONS',
      'RECEIVE_BOOT_COMPLETED',
      'SCHEDULE_EXACT_ALARM',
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

  test('the release APK is named after the app and its version', () {
    final gradle = File('android/app/build.gradle.kts').readAsStringSync();
    expect(gradle, contains(r'"Vaelo-v$it$suffix.apk"'));
    expect(File('pubspec.yaml').readAsStringSync(), contains('\nversion: 1.0.0+1'));
  });

  test('signing secrets stay out of the repository', () {
    final ignored = File('android/.gitignore').readAsStringSync();
    expect(
      ignored,
      allOf(contains('key.properties'), contains('*.jks'), contains('*.keystore')),
    );
  });
}
