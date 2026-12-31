import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../database/app_database.dart';
import '../database/aside_vaults.dart';
import '../database/backup_service.dart';
import '../database/device_store.dart';
import '../database/key_store.dart';
import '../database/open_database.dart';
import '../database/tag_store.dart';
import '../database/trash_store.dart';
import '../database/unsaved_texts.dart';
import '../domain/day.dart';
import '../domain/tag.dart';
import '../domain/trash.dart';
import '../files/file_store.dart';
import '../files/folder_store.dart';
import '../files/photo_store.dart';
import '../notifications/local_notification_gateway.dart';
import '../notifications/notification_gateway.dart';
import '../system/system_bridge.dart';
import '../utils/clock.dart';

final clockProvider = Provider<Clock>((ref) => DateTime.now);

/// Measures time that nobody can change by setting the clock of the phone.
final stopwatchProvider = Provider<Stopwatch Function()>((ref) => Stopwatch.new);

/// The current minute. Everything that depends on "now" listens to this.
class NowNotifier extends Notifier<DateTime> {
  Timer? _timer;

  @override
  DateTime build() {
    ref.onDispose(() => _timer?.cancel());
    final now = ref.watch(clockProvider)();
    _arm(now);
    return now;
  }

  void _arm(DateTime now) {
    _timer?.cancel();
    final wait = Duration(seconds: 60 - now.second, milliseconds: 40 - now.millisecond);
    _timer = Timer(wait, refresh);
  }

  /// Also called when the app returns to the foreground.
  void refresh() {
    final now = ref.read(clockProvider)();
    state = now;
    _arm(now);
  }
}

final nowProvider = NotifierProvider<NowNotifier, DateTime>(NowNotifier.new);
final todayProvider = Provider<Day>((ref) => Day.of(ref.watch(nowProvider)));

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase(openVault(ref.watch(appFolderProvider)));
  ref.onDispose(db.close);
  return db;
});

/// Where Android lets the app keep files that nobody else can read.
final appFolderProvider = Provider<Future<Directory> Function()>(
  (ref) => getApplicationSupportDirectory,
);

/// For files that only exist for a moment.
final scratchFolderProvider = Provider<Future<Directory> Function()>(
  (ref) => getTemporaryDirectory,
);

final fileStoreProvider = Provider<FileStore>((ref) => const SystemFileStore());
final folderStoreProvider = Provider<FolderStore>((ref) => const AndroidFolderStore());
final photoStoreProvider = Provider<PhotoStore>((ref) => const AndroidPhotoStore());

final asideVaultsProvider = Provider(
  (ref) => AsideVaults(ref.watch(appFolderProvider), ref.watch(clockProvider)),
);

final systemBridgeProvider = Provider<SystemBridge>((ref) => AndroidSystemBridge());

final notificationGatewayProvider = Provider<NotificationGateway>(
  (ref) => LocalNotificationGateway(),
);

final backupServiceProvider = Provider(
  (ref) => BackupService(ref.watch(databaseProvider), ref.watch(clockProvider)),
);

final unsavedTextsProvider = Provider((ref) {
  final folder = ref.watch(appFolderProvider);
  final texts = UnsavedTexts(
    folder: folder,
    key: () async => loadVaultKey(roomOf(await folder(), vaultFileName), databaseExists: true),
  );
  ref.onDispose(texts.close);
  return texts;
});

final deviceStoreProvider = Provider((ref) => DeviceStore(ref.watch(databaseProvider)));
final tagRepositoryProvider = Provider<TagRepository>(
  (ref) => TagStore(ref.watch(databaseProvider)),
);
final trashRepositoryProvider = Provider<TrashRepository>(
  (ref) => TrashStore(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final trashProvider = StreamProvider<List<TrashItem>>(
  (ref) => ref.watch(trashRepositoryProvider).watchAll(),
);

final use24HourProvider = Provider(
  (ref) => WidgetsBinding.instance.platformDispatcher.alwaysUse24HourFormat,
);
