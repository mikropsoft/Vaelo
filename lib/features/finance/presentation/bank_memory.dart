import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/base_providers.dart';
import '../domain/bank_file.dart';
import '../domain/statement.dart';

/// What the user has said about the files of a bank the last time.
class BankMemory {
  const BankMemory({this.plan, this.accountId});

  static Future<BankMemory?> of(WidgetRef ref, BankFile file) async {
    if (file.mark == null) return null;
    final raw = await ref.read(deviceStoreProvider).read('$_key${file.mark}');
    if (raw == null) return null;
    final json = jsonDecode(raw) as Map<String, dynamic>;
    return BankMemory(
      plan: switch ((file, json['plan'])) {
        (BankTable(:final statement), final Map<String, dynamic> plan) =>
          StatementPlan.fromJson(plan, columns: statement.columns),
        _ => null,
      },
      accountId: json['account'] as int?,
    );
  }

  static const _key = 'bank:';

  final StatementPlan? plan;
  final int? accountId;

  Future<void> keep(WidgetRef ref, BankFile file) async {
    if (file.mark == null) return;
    await ref
        .read(deviceStoreProvider)
        .write('$_key${file.mark}', jsonEncode({'plan': plan?.toJson(), 'account': accountId}));
  }
}
