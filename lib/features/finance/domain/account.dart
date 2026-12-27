import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import 'finance.dart';

/// A place where money lies, such as a bank account, a card or a wallet.
class Account {
  const Account({
    required this.id,
    required this.name,
    required this.hue,
    required this.icon,
    required this.openingBalance,
    required this.sortOrder,
    required this.createdAt,
  });

  final int id;
  final String name;
  final Hue hue;
  final String icon;

  /// What was on it before the first entry. Below zero for a debt.
  final int openingBalance;
  final int sortOrder;
  final DateTime createdAt;
}

/// Money that moved from one account to another. It is neither spent nor
/// earned. A side whose account was deleted is null.
class Transfer {
  const Transfer({
    required this.id,
    required this.fromId,
    required this.toId,
    required this.amount,
    required this.day,
    required this.description,
    required this.createdAt,
  });

  final int id;
  final int? fromId;
  final int? toId;
  final int amount;
  final Day day;
  final String description;
  final DateTime createdAt;
}

class AccountDraft {
  const AccountDraft({
    this.id,
    required this.name,
    required this.hue,
    required this.icon,
    this.openingBalance = 0,
  });

  final int? id;
  final String name;
  final Hue hue;
  final String icon;
  final int openingBalance;
}

class TransferDraft {
  const TransferDraft({
    this.id,
    required this.fromId,
    required this.toId,
    required this.amount,
    required this.day,
    this.description = '',
  });

  final int? id;
  final int? fromId;
  final int? toId;
  final int amount;
  final Day day;
  final String description;
}

/// What lies on every account today. Entries of days to come do not count yet.
class AccountBalances {
  AccountBalances({
    required Iterable<Account> accounts,
    required Iterable<LedgerEntry> entries,
    required Iterable<Transfer> transfers,
    required Day today,
  }) : _byAccount = {for (final account in accounts) account.id: account.openingBalance} {
    if (_byAccount.isEmpty) return;
    for (final entry in entries) {
      if (!entry.day.isAfter(today)) _add(entry.accountId, entry.signedAmount);
    }
    for (final transfer in transfers) {
      if (transfer.day.isAfter(today)) continue;
      _add(transfer.fromId, -transfer.amount);
      _add(transfer.toId, transfer.amount);
    }
  }

  final Map<int, int> _byAccount;

  void _add(int? account, int amount) {
    final before = _byAccount[account];
    if (before != null) _byAccount[account!] = before + amount;
  }

  int of(int account) => _byAccount[account] ?? 0;
  int get total => _byAccount.values.fold(0, (sum, balance) => sum + balance);
}

/// The account that new entries most likely belong to: the one of the entry
/// that was added last, or the first one there is.
int? usualAccount(Iterable<Account> accounts, Iterable<LedgerEntry> entries) {
  if (accounts.isEmpty) return null;
  final known = {for (final account in accounts) account.id};
  LedgerEntry? last;
  for (final entry in entries) {
    if (entry.subscriptionId == null &&
        known.contains(entry.accountId) &&
        (last == null || entry.id > last.id)) {
      last = entry;
    }
  }
  return last?.accountId ?? accounts.first.id;
}
