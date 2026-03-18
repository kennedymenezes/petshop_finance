import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_strings.dart';
import '../providers/reports_provider.dart';
import '../widgets/period_filter_tabs.dart';
import '../widgets/expense_donut_chart.dart';
import '../widgets/balance_line_chart.dart';
import '../widgets/metrics_grid.dart';
import '../services/pdf_export_service.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ReportsProvider>().loadData();
    });
  }

  Future<void> _exportPdf(ReportsProvider provider) async {
    await PdfExportService.exportReport(
      period: provider.period.label,
      totalIncome: provider.totalIncome,
      totalExpense: provider.totalExpense,
      averageTicket: provider.averageTicket,
      highestRevenueWeekday: provider.highestRevenueWeekday,
      expensesByCategory: provider.expensesByCategory,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Consumer<ReportsProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.reports,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),

                PeriodFilterTabs(
                  selected: provider.period,
                  onChanged: provider.setPeriod,
                ),
                const SizedBox(height: 20),

                ExpenseDonutChart(
                  expenses: provider.expensesByCategory,
                  total: provider.totalExpenses,
                ),
                const SizedBox(height: 16),

                BalanceLineChart(
                  balances: provider.balanceEvolution,
                  months: provider.period.months,
                ),
                const SizedBox(height: 16),

                MetricsGrid(
                  averageTicket: provider.averageTicket,
                  highestRevenueWeekday: provider.highestRevenueWeekday,
                  highestExpenseCategory: provider.highestExpenseCategory,
                  vsLastPeriod: provider.vsLastPeriod,
                ),
                const SizedBox(height: 24),

                // Export PDF button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _exportPdf(provider),
                    icon: const Icon(Icons.picture_as_pdf),
                    label: const Text(AppStrings.exportPdf),
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          );
        },
      ),
    );
  }
}
