import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/dashboard_provider.dart';
import '../widgets/greeting_header.dart';
import '../widgets/balance_card.dart';
import '../widgets/income_expense_row.dart';
import '../widgets/monthly_bar_chart.dart';
import '../widgets/recent_transactions_list.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().loadData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Consumer<DashboardProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: provider.loadData,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  const GreetingHeader(),
                  const SizedBox(height: 20),
                  BalanceCard(balance: provider.balance),
                  const SizedBox(height: 16),
                  IncomeExpenseRow(
                    income: provider.totalIncome,
                    expense: provider.totalExpense,
                    incomeChange: provider.incomeChange,
                    expenseChange: provider.expenseChange,
                  ),
                  const SizedBox(height: 20),
                  MonthlyBarChart(summaries: provider.monthlySummaries),
                  const SizedBox(height: 20),
                  RecentTransactionsList(
                    transactions: provider.recentTransactions,
                  ),
                  const SizedBox(height: 100), // Space for bottom nav
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
