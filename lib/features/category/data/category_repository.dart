import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

import 'package:uuid/uuid.dart';

import '../../../core/database/database_provider.dart';
import '../../budget/domain/budget.dart';
import '../../transaction/domain/recurring_transaction.dart';
import '../domain/category.dart';

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  final isar = ref.watch(isarProvider);
  return CategoryRepository(isar);
});

class CategoryRepository {
  final Isar _isar;
  final _uuid = const Uuid();

  CategoryRepository(this._isar);

  Stream<List<Category>> watchActiveCategories() {
    return _isar.categorys
        .filter()
        .isActiveEqualTo(true)
        .watch(fireImmediately: true);
  }

  Future<List<Category>> getActiveCategories() async {
    return await _isar.categorys
        .filter()
        .isActiveEqualTo(true)
        .findAll();
  }

  /// Buat kategori pemasukan/pengeluaran baru
  Future<Category> createCategory({
    required String name,
    required String type, // 'INCOME' or 'EXPENSE'
    String icon = 'category',
    int colorValue = 0xFF0D6E52,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError('Nama kategori tidak boleh kosong.');
    }

    final now = DateTime.now();
    final category = Category()
      ..syncId = _uuid.v4()
      ..name = trimmedName
      ..type = type
      ..icon = icon
      ..colorValue = colorValue
      ..isActive = true
      ..createdAt = now
      ..updatedAt = now;

    await _isar.writeTxn(() async {
      await _isar.categorys.put(category);

      // Alihkan kategori pada jadwal transaksi berulang aktif ke kategori fallback (Uncategorized/Lainnya)
      final affectedRecurring = await _isar.recurringTransactions
          .filter()
          .isActiveEqualTo(true)
          .and()
          .categorySyncIdEqualTo(category.syncId)
          .findAll();

      if (affectedRecurring.isNotEmpty) {
        final fallbackCategory = await _isar.categorys
            .filter()
            .typeEqualTo(category.type)
            .and()
            .isActiveEqualTo(true)
            .and()
            .group((q) => q
                .nameEqualTo('Uncategorized', caseSensitive: false)
                .or()
                .nameEqualTo('Lainnya', caseSensitive: false))
            .findFirst();
        final fallbackSyncId = fallbackCategory?.syncId;
        for (final item in affectedRecurring) {
          item.categorySyncId = fallbackSyncId;
          item.updatedAt = DateTime.now();
        }
        await _isar.recurringTransactions.putAll(affectedRecurring);
      }
    });

    return category;
  }

  /// Inisialisasi kategori standar jika belum ada, atau pastikan kategori sistem (cat_transfer_fee) ada (Self-Healing)
  Future<void> seedDefaultCategoriesIfEmpty() async {
    final count = await _isar.categorys.count();
    final now = DateTime.now();

    if (count == 0) {
      await _isar.writeTxn(() async {
        final defaults = [
          // Expense Categories
          Category()
            ..syncId = 'cat_makanan'
            ..name = 'Makanan & Minuman'
            ..type = 'EXPENSE'
            ..icon = 'restaurant'
            ..colorValue = 0xFFEF4444
            ..isActive = true
            ..createdAt = now
            ..updatedAt = now,
          Category()
            ..syncId = 'cat_transport'
            ..name = 'Transportasi'
            ..type = 'EXPENSE'
            ..icon = 'directions_car'
            ..colorValue = 0xFFF59E0B
            ..isActive = true
            ..createdAt = now
            ..updatedAt = now,
          Category()
            ..syncId = 'cat_belanja'
            ..name = 'Belanja'
            ..type = 'EXPENSE'
            ..icon = 'shopping_bag'
            ..colorValue = 0xFF8B5CF6
            ..isActive = true
            ..createdAt = now
            ..updatedAt = now,
          Category()
            ..syncId = 'cat_tagihan'
            ..name = 'Tagihan & Utilitas'
            ..type = 'EXPENSE'
            ..icon = 'receipt'
            ..colorValue = 0xFFEC4899
            ..isActive = true
            ..createdAt = now
            ..updatedAt = now,
          Category()
            ..syncId = 'cat_transfer_fee'
            ..name = 'Biaya Transfer'
            ..type = 'EXPENSE'
            ..icon = 'swap_horiz'
            ..colorValue = 0xFF64748B
            ..isActive = true
            ..createdAt = now
            ..updatedAt = now,

          // Income Categories
          Category()
            ..syncId = 'cat_gaji'
            ..name = 'Gaji'
            ..type = 'INCOME'
            ..icon = 'payments'
            ..colorValue = 0xFF10B981
            ..isActive = true
            ..createdAt = now
            ..updatedAt = now,
          Category()
            ..syncId = 'cat_bonus'
            ..name = 'Bonus & Hadiah'
            ..type = 'INCOME'
            ..icon = 'card_giftcard'
            ..colorValue = 0xFF06B6D4
            ..isActive = true
            ..createdAt = now
            ..updatedAt = now,
          Category()
            ..syncId = 'cat_investasi'
            ..name = 'Investasi'
            ..type = 'INCOME'
            ..icon = 'trending_up'
            ..colorValue = 0xFF3B82F6
            ..isActive = true
            ..createdAt = now
            ..updatedAt = now,
        ];

        for (final cat in defaults) {
          await _isar.categorys.put(cat);
        }
      });
    } else {
      // Idempotent self-healing: pastikan kategori sistem (cat_transfer_fee) tetap tersedia
      final existingTransferFee = await _isar.categorys
          .filter()
          .syncIdEqualTo('cat_transfer_fee')
          .findFirst();

      if (existingTransferFee == null) {
        await _isar.writeTxn(() async {
          final transferFeeCat = Category()
            ..syncId = 'cat_transfer_fee'
            ..name = 'Biaya Transfer'
            ..type = 'EXPENSE'
            ..icon = 'swap_horiz'
            ..colorValue = 0xFF64748B
            ..isActive = true
            ..createdAt = now
            ..updatedAt = now;
          await _isar.categorys.put(transferFeeCat);
        });
      } else if (!existingTransferFee.isActive) {
        // Jika terlanjur dinonaktifkan di masa lampau, pulihkan agar transfer fee tetap valid
        await _isar.writeTxn(() async {
          existingTransferFee.isActive = true;
          existingTransferFee.updatedAt = now;
          await _isar.categorys.put(existingTransferFee);
        });
      }
    }
  }

  /// Update Kategori
  Future<Category> updateCategory({
    required int id,
    required String name,
    required String type,
    String? icon,
    int? colorValue,
  }) async {
    final category = await _isar.categorys.get(id);
    if (category == null) throw Exception('Kategori tidak ditemukan');

    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError('Nama kategori tidak boleh kosong.');
    }

    category.name = trimmedName;
    category.type = type;
    if (icon != null) category.icon = icon;
    if (colorValue != null) category.colorValue = colorValue;
    category.updatedAt = DateTime.now();

    await _isar.writeTxn(() async {
      await _isar.categorys.put(category);

      // Alihkan kategori pada jadwal transaksi berulang aktif ke kategori fallback (Uncategorized/Lainnya)
      final affectedRecurring = await _isar.recurringTransactions
          .filter()
          .isActiveEqualTo(true)
          .and()
          .categorySyncIdEqualTo(category.syncId)
          .findAll();

      if (affectedRecurring.isNotEmpty) {
        final fallbackCategory = await _isar.categorys
            .filter()
            .typeEqualTo(category.type)
            .and()
            .isActiveEqualTo(true)
            .and()
            .group((q) => q
                .nameEqualTo('Uncategorized', caseSensitive: false)
                .or()
                .nameEqualTo('Lainnya', caseSensitive: false))
            .findFirst();
        final fallbackSyncId = fallbackCategory?.syncId;
        for (final item in affectedRecurring) {
          item.categorySyncId = fallbackSyncId;
          item.updatedAt = DateTime.now();
        }
        await _isar.recurringTransactions.putAll(affectedRecurring);
      }
    });

    return category;
  }

  /// Soft Delete Kategori
  Future<void> softDeleteCategory(int id) async {
    final category = await _isar.categorys.get(id);
    if (category == null) throw Exception('Kategori tidak ditemukan');

    // 1. Proteksi kategori sistem (AGENTS.md & Task 7)
    if (category.syncId == 'cat_transfer_fee') {
      throw Exception('Kategori sistem (Biaya Transfer) tidak dapat dinonaktifkan.');
    }

    // 2. Proteksi anggaran aktif bulan berjalan
    final now = DateTime.now();
    final activeBudget = await _isar.budgets
        .filter()
        .categorySyncIdEqualTo(category.syncId)
        .and()
        .yearEqualTo(now.year)
        .and()
        .monthEqualTo(now.month)
        .and()
        .isActiveEqualTo(true)
        .findFirst();

    if (activeBudget != null) {
      throw Exception(
        'Kategori "${category.name}" masih memiliki anggaran aktif untuk bulan ini. '
        'Silakan hapus atau nonaktifkan anggaran kategori ini terlebih dahulu.',
      );
    }

    category.isActive = false;
    category.updatedAt = now;

    await _isar.writeTxn(() async {
      await _isar.categorys.put(category);

      // Alihkan kategori pada jadwal transaksi berulang aktif ke kategori fallback (Uncategorized/Lainnya)
      final affectedRecurring = await _isar.recurringTransactions
          .filter()
          .isActiveEqualTo(true)
          .and()
          .categorySyncIdEqualTo(category.syncId)
          .findAll();

      if (affectedRecurring.isNotEmpty) {
        final fallbackCategory = await _isar.categorys
            .filter()
            .typeEqualTo(category.type)
            .and()
            .isActiveEqualTo(true)
            .and()
            .group((q) => q
                .nameEqualTo('Uncategorized', caseSensitive: false)
                .or()
                .nameEqualTo('Lainnya', caseSensitive: false))
            .findFirst();
        final fallbackSyncId = fallbackCategory?.syncId;
        for (final item in affectedRecurring) {
          item.categorySyncId = fallbackSyncId;
          item.updatedAt = DateTime.now();
        }
        await _isar.recurringTransactions.putAll(affectedRecurring);
      }
    });
  }

  /// Batch Soft Delete Kategori (misal saat menyelesaikan Onboarding)
  /// Mengeksekusi penonaktifan banyak kategori dalam satu transaksi Isar tunggal.
  Future<void> batchSoftDeleteCategories(List<int> categoryIds) async {
    if (categoryIds.isEmpty) return;

    final now = DateTime.now();
    final categoriesToUpdate = <Category>[];

    for (final id in categoryIds) {
      final category = await _isar.categorys.get(id);
      if (category == null) continue;

      // Proteksi kategori sistem
      if (category.syncId == 'cat_transfer_fee') continue;

      category.isActive = false;
      category.updatedAt = now;
      categoriesToUpdate.add(category);
    }

    if (categoriesToUpdate.isEmpty) return;

    await _isar.writeTxn(() async {
      await _isar.categorys.putAll(categoriesToUpdate);
    });
  }
}
