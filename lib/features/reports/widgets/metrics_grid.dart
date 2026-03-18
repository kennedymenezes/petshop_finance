import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../shared/enums/transaction_category.dart';

class MetricsGrid extends StatelessWidget {
  final double averageTicket;
  final String highestRevenueWeekday;
  final MapEntry<TransactionCategory, double>? highestExpenseCategory;
  final double vsLastPeriod;

  const MetricsGrid({
    super.key,
    required this.averageTicket,
    required this.highestRevenueWeekday,
    this.highestExpenseCategory,
    required this.vsLastPeriod,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.4,
      children: [
        _MetricCard(
          title: AppStrings.averageTicket,
          value: CurrencyFormatter.format(averageTicket),
          icon: Icons.confirmation_number,
          color: AppColors.info,
        ),
        _MetricCard(
          title: AppStrings.highestRevenue,
          value: highestRevenueWeekday,
          icon: Icons.trending_up,
          color: AppColors.income,
        ),
        _MetricCard(
          title: AppStrings.highestExpense,
          value: highestExpenseCategory?.key.label ?? '-',
          subtitle: highestExpenseCategory != null
              ? CurrencyFormatter.format(highestExpenseCategory!.value)
              : null,
          icon: Icons.trending_down,
          color: AppColors.expense,
        ),
        _MetricCard(
          title: AppStrings.vsLastMonth,
          value: '${vsLastPeriod >= 0 ? '+' : ''}${vsLastPeriod.toStringAsFixed(1)}%',
          icon: vsLastPeriod >= 0 ? Icons.arrow_upward : Icons.arrow_downward,
          color: vsLastPeriod >= 0 ? AppColors.income : AppColors.expense,
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final IconData icon;
  final Color color;

  const _MetricCard({
    required this.title,
    required this.value,
    this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 16),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
