import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../wallet/domain/wallet.dart';

class WalletCard extends StatelessWidget {
  final Wallet wallet;
  final VoidCallback? onTap;

  const WalletCard({
    super.key,
    required this.wallet,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isNegative = wallet.balance < 0;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: 160,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isNegative ? AppColors.negativeAlertBg : AppColors.cardSurface,
            borderRadius: BorderRadius.circular(16),
            border: isNegative
                ? Border.all(color: AppColors.negativeAlertBorder, width: 1.5)
                : null,
            boxShadow: [
              BoxShadow(
                color: isNegative
                    ? AppColors.expense.withAlpha(18)
                    : Colors.black.withAlpha(10),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isNegative
                          ? AppColors.expense.withAlpha(28)
                          : AppColors.secondary.withAlpha(15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isNegative
                          ? Icons.warning_amber_rounded
                          : Icons.account_balance_wallet_outlined,
                      size: 18,
                      color: isNegative ? AppColors.expense : AppColors.secondary,
                    ),
                  ),
                  if (isNegative)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.expense,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'MINUS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    wallet.name,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isNegative ? AppColors.negativeAlertText : AppColors.mutedText,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    CurrencyFormatter.format(wallet.balance),
                    style: AppTheme.tabularStyle(
                      TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: isNegative ? AppColors.negativeAlertText : AppColors.secondary,
                      ),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
