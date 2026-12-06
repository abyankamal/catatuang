import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/utils/icon_mapper.dart';
import '../../../category/domain/category.dart';
import '../../../transaction/domain/transaction.dart';

class TransactionListTile extends StatelessWidget {
  final Transaction transaction;
  final Category? category;
  final String walletName;
  final DateTime? lockedUntil;
  final VoidCallback? onTap;

  const TransactionListTile({
    super.key,
    required this.transaction,
    this.category,
    required this.walletName,
    this.lockedUntil,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isLocked = lockedUntil != null && !transaction.date.isAfter(lockedUntil!);

    // Semantic colors based on transaction type
    Color amountColor;
    String prefix;
    IconData defaultIcon;

    switch (transaction.type) {
      case 'INCOME':
        amountColor = AppColors.income;
        prefix = '+';
        defaultIcon = Icons.arrow_downward_rounded;
        break;
      case 'TRANSFER_IN':
        amountColor = AppColors.transfer;
        prefix = '+';
        defaultIcon = Icons.swap_horiz_rounded;
        break;
      case 'TRANSFER_OUT':
        amountColor = AppColors.transfer;
        prefix = '-';
        defaultIcon = Icons.swap_horiz_rounded;
        break;
      case 'EXPENSE':
      default:
        amountColor = AppColors.expense;
        prefix = '-';
        defaultIcon = Icons.arrow_upward_rounded;
        break;
    }

    final categoryName = category?.name ?? (transaction.type.contains('TRANSFER') ? 'Transfer' : 'Lainnya');
    final iconData = category != null
        ? AppIconMapper.getCategoryIcon(category!.icon)
        : defaultIcon;
    final isCategoryActive = category?.isActive ?? true;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 14),
            child: Row(
              children: [
                // Category Icon container
                Stack(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.cardSurface,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        iconData,
                        color: category?.colorValue != null
                            ? Color(category!.colorValue)
                            : AppColors.secondary,
                        size: 20,
                      ),
                    ),
                    if (isLocked)
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            color: AppColors.accent,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.lock_outline_rounded,
                            size: 10,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 14),

                // Title and date/wallet
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        categoryName,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: isCategoryActive ? AppColors.secondary : AppColors.mutedText,
                          decoration: isCategoryActive ? TextDecoration.none : TextDecoration.lineThrough,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${DateFormatter.formatShortDate(transaction.date)} • $walletName',
                        style: AppTheme.tabularStyle(
                          const TextStyle(
                            fontSize: 12,
                            color: AppColors.mutedText,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Amount
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$prefix${CurrencyFormatter.format(transaction.amount)}',
                      style: AppTheme.tabularStyle(
                        TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: amountColor,
                        ),
                      ),
                    ),
                    if (transaction.description != null && transaction.description!.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        transaction.description!,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.mutedText,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
        const Divider(
          height: 1,
          thickness: 1,
          color: AppColors.hairlineBorder,
        ),
      ],
    );
  }
}
