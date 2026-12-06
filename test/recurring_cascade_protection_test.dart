import 'dart:io';

import 'package:catatuang/core/database/database_provider.dart';
import 'package:catatuang/features/category/data/category_repository.dart';
import 'package:catatuang/features/category/domain/category.dart';
import 'package:catatuang/features/transaction/domain/recurring_transaction.dart';
import 'package:catatuang/features/wallet/data/wallet_repository.dart';
import 'package:catatuang/features/wallet/domain/wallet.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar/isar.dart';

void main() {
  late Isar isar;
  late Directory tempDir;
  late WalletRepository walletRepo;
  late CategoryRepository categoryRepo;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await Isar.initializeIsarCore(download: true);
    tempDir = await Directory.systemTemp.createTemp('recurring_cascade_');
    isar = await Isar.open(
      isarSchemas,
      directory: tempDir.path,
      name: 'recurring_cascade_db',
    );
    walletRepo = WalletRepository(isar);
    categoryRepo = CategoryRepository(isar);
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

  group('Recurring Cascade Protection Tests', () {
    test('softDeleteWallet pauses active recurring schedules using wallet as source or target', () async {
      final now = DateTime.now();
      final deletedWallet = Wallet()
        ..syncId = 'w_del'
        ..name = 'Dompet Lama'
        ..balance = 0
        ..isActive = true
        ..createdAt = now
        ..updatedAt = now;

      final otherWallet = Wallet()
        ..syncId = 'w_other'
        ..name = 'Dompet Aktif'
        ..balance = 100000
        ..isActive = true
        ..createdAt = now
        ..updatedAt = now;

      final recSource = RecurringTransaction()
        ..syncId = 'rec_src'
        ..type = 'EXPENSE'
        ..amount = 50000
        ..walletSyncId = 'w_del'
        ..frequency = 'MONTHLY'
        ..interval = 1
        ..startDate = now
        ..nextDueDate = now
        ..autoExecute = false
        ..isActive = true
        ..createdAt = now
        ..updatedAt = now;

      final recTarget = RecurringTransaction()
        ..syncId = 'rec_tgt'
        ..type = 'TRANSFER'
        ..amount = 25000
        ..walletSyncId = 'w_other'
        ..targetWalletSyncId = 'w_del'
        ..frequency = 'MONTHLY'
        ..interval = 1
        ..startDate = now
        ..nextDueDate = now
        ..autoExecute = false
        ..isActive = true
        ..createdAt = now
        ..updatedAt = now;

      final recUnrelated = RecurringTransaction()
        ..syncId = 'rec_other'
        ..type = 'EXPENSE'
        ..amount = 10000
        ..walletSyncId = 'w_other'
        ..frequency = 'MONTHLY'
        ..interval = 1
        ..startDate = now
        ..nextDueDate = now
        ..autoExecute = false
        ..isActive = true
        ..createdAt = now
        ..updatedAt = now;

      await isar.writeTxn(() async {
        await isar.wallets.putAll([deletedWallet, otherWallet]);
        await isar.recurringTransactions.putAll([recSource, recTarget, recUnrelated]);
      });

      await walletRepo.softDeleteWallet(deletedWallet.id);

      final updatedSource = await isar.recurringTransactions.get(recSource.id);
      final updatedTarget = await isar.recurringTransactions.get(recTarget.id);
      final updatedUnrelated = await isar.recurringTransactions.get(recUnrelated.id);

      expect(updatedSource!.isActive, isFalse);
      expect(updatedTarget!.isActive, isFalse);
      expect(updatedUnrelated!.isActive, isTrue);
    });

    test('softDeleteCategory redirects active recurring schedules to Uncategorized fallback', () async {
      final now = DateTime.now();
      final deletedCat = Category()
        ..syncId = 'cat_food'
        ..name = 'Makan'
        ..type = 'EXPENSE'
        ..icon = 'restaurant'
        ..colorValue = 0xFFFF0000
        ..isActive = true
        ..createdAt = now
        ..updatedAt = now;

      final fallbackCat = Category()
        ..syncId = 'cat_exp_uncategorized'
        ..name = 'Uncategorized'
        ..type = 'EXPENSE'
        ..icon = 'category'
        ..colorValue = 0xFF9E9E9E
        ..isActive = true
        ..createdAt = now
        ..updatedAt = now;

      final rec = RecurringTransaction()
        ..syncId = 'rec_cat'
        ..type = 'EXPENSE'
        ..amount = 30000
        ..walletSyncId = 'w_other'
        ..categorySyncId = 'cat_food'
        ..frequency = 'WEEKLY'
        ..interval = 1
        ..startDate = now
        ..nextDueDate = now
        ..autoExecute = false
        ..isActive = true
        ..createdAt = now
        ..updatedAt = now;

      await isar.writeTxn(() async {
        await isar.categorys.putAll([deletedCat, fallbackCat]);
        await isar.recurringTransactions.put(rec);
      });

      await categoryRepo.softDeleteCategory(deletedCat.id);

      final updatedRec = await isar.recurringTransactions.get(rec.id);
      expect(updatedRec!.categorySyncId, 'cat_exp_uncategorized');
    });
  });
}
