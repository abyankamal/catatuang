import 'dart:io';

import 'package:catatuang/core/database/database_provider.dart';
import 'package:catatuang/features/transaction/data/recurring_transaction_repository.dart';
import 'package:catatuang/features/transaction/data/transaction_repository.dart';
import 'package:catatuang/features/wallet/domain/wallet.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar/isar.dart';

void main() {
  late Isar isar;
  late Directory tempDir;
  late TransactionRepository txRepo;
  late RecurringTransactionRepository recurringRepo;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await Isar.initializeIsarCore(download: true);
    tempDir = await Directory.systemTemp.createTemp('goal_wallet_protection_');
    isar = await Isar.open(
      isarSchemas,
      directory: tempDir.path,
      name: 'goal_wallet_protection_db',
    );
    txRepo = TransactionRepository(isar);
    recurringRepo = RecurringTransactionRepository(isar);
  });

  tearDownAll(() async {
    await isar.close(deleteFromDisk: true);
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  setUp(() async {
    await isar.writeTxn(() async {
      await isar.clear();
    });
  });

  Future<(Wallet regular, Wallet goal)> seedWallets() async {
    final now = DateTime.now();
    final regular = Wallet()
      ..syncId = 'wallet_regular'
      ..name = 'Dompet Utama'
      ..balance = 500000
      ..isActive = true
      ..isGoal = false
      ..createdAt = now
      ..updatedAt = now;

    final goal = Wallet()
      ..syncId = 'wallet_goal'
      ..name = 'Tabungan Liburan'
      ..balance = 100000
      ..isActive = true
      ..isGoal = true
      ..targetAmount = 1000000
      ..createdAt = now
      ..updatedAt = now;

    await isar.writeTxn(() async {
      await isar.wallets.putAll([regular, goal]);
    });
    return (regular, goal);
  }

  group('Goal Wallet Protection Tests', () {
    test('addTransaction rejects direct INCOME and EXPENSE on goal wallet', () async {
      final (_, goal) = await seedWallets();

      await expectLater(
        txRepo.addTransaction(
          type: 'EXPENSE',
          amount: 50000,
          date: DateTime.now(),
          walletSyncId: goal.syncId,
        ),
        throwsA(
          predicate((e) =>
              e is Exception &&
              e.toString().contains('Dompet tabungan (Goal) hanya dapat diubah melalui alokasi/penarikan tabungan.')),
        ),
      );

      await expectLater(
        txRepo.addTransaction(
          type: 'INCOME',
          amount: 50000,
          date: DateTime.now(),
          walletSyncId: goal.syncId,
        ),
        throwsA(
          predicate((e) =>
              e is Exception &&
              e.toString().contains('Dompet tabungan (Goal) hanya dapat diubah melalui alokasi/penarikan tabungan.')),
        ),
      );
    });

    test('updateTransaction rejects moving direct transaction to goal wallet', () async {
      final (regular, goal) = await seedWallets();

      final tx = await txRepo.addTransaction(
        type: 'EXPENSE',
        amount: 25000,
        date: DateTime.now(),
        walletSyncId: regular.syncId,
      );

      await expectLater(
        txRepo.updateTransaction(
          id: tx.id,
          type: 'EXPENSE',
          amount: 25000,
          date: DateTime.now(),
          walletSyncId: goal.syncId,
        ),
        throwsA(
          predicate((e) =>
              e is Exception &&
              e.toString().contains('Dompet tabungan (Goal) hanya dapat diubah melalui alokasi/penarikan tabungan.')),
        ),
      );
    });

    test('createRecurring rejects non-transfer schedule targeting goal wallet', () async {
      final (_, goal) = await seedWallets();

      await expectLater(
        recurringRepo.createRecurring(
          type: 'EXPENSE',
          amount: 50000,
          walletSyncId: goal.syncId,
          frequency: 'MONTHLY',
          startDate: DateTime.now(),
        ),
        throwsA(
          predicate((e) =>
              e is Exception &&
              e.toString().contains('Dompet tabungan (Goal) hanya dapat diubah melalui alokasi/penarikan tabungan.')),
        ),
      );
    });

    test('allocateSavings (transfer) to goal wallet succeeds normally', () async {
      final (regular, goal) = await seedWallets();

      await txRepo.allocateSavings(
        sourceWalletSyncId: regular.syncId,
        goalWalletSyncId: goal.syncId,
        amount: 100000,
        date: DateTime.now(),
      );

      final updatedRegular = await isar.wallets.get(regular.id);
      final updatedGoal = await isar.wallets.get(goal.id);

      expect(updatedRegular!.balance, 400000);
      expect(updatedGoal!.balance, 200000);
    });
  });
}
