import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/base_providers.dart';
import '../../../core/utils/typed_text.dart';

/// What was searched for last, newest first. It stays on this phone.
class RecentSearches extends AsyncNotifier<List<String>> {
  static const most = 8;
  static const _key = 'searches';

  @override
  Future<List<String>> build() async {
    final raw = await ref.watch(deviceStoreProvider).read(_key);
    return raw == null ? const [] : (jsonDecode(raw) as List<dynamic>).cast<String>();
  }

  Future<void> add(String query) async {
    final words = query.trim();
    if (words.length < 2) return;
    await _change(
      (before) => [
        words,
        for (final old in before)
          if (searchKey(old) != searchKey(words)) old,
      ],
    );
  }

  Future<void> remove(String query) => _change((before) => [...before]..remove(query));

  Future<void> clear() => _change((_) => const []);

  /// The page may be closed before this is done.
  Future<void> _change(List<String> Function(List<String> before) change) async {
    final device = ref.read(deviceStoreProvider);
    final kept = change(await future).take(most).toList();
    if (ref.mounted) state = AsyncData(kept);
    await device.write(_key, jsonEncode(kept));
  }
}

final recentSearchesProvider = AsyncNotifierProvider.autoDispose<RecentSearches, List<String>>(
  RecentSearches.new,
);
