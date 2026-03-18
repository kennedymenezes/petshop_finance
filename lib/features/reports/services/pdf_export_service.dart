import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../shared/enums/transaction_category.dart';

class PdfExportService {
  static Future<void> exportReport({
    required String period,
    required double totalIncome,
    required double totalExpense,
    required double averageTicket,
    required String highestRevenueWeekday,
    required Map<TransactionCategory, double> expensesByCategory,
  }) async {
    final pdf = pw.Document();
    final balance = totalIncome - totalExpense;

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(20),
                decoration: pw.BoxDecoration(
                  color: PdfColor.fromHex('#2E7D32'),
                  borderRadius: pw.BorderRadius.circular(8),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'PetShop Finance',
                      style: pw.TextStyle(
                        fontSize: 24,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.white,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      'Relatorio $period',
                      style: const pw.TextStyle(
                        fontSize: 14,
                        color: PdfColors.white,
                      ),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 20),

              // Summary
              pw.Text(
                'Resumo Financeiro',
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 12),
              _buildSummaryRow('Receitas', CurrencyFormatter.format(totalIncome)),
              _buildSummaryRow('Despesas', CurrencyFormatter.format(totalExpense)),
              pw.Divider(),
              _buildSummaryRow('Saldo', CurrencyFormatter.format(balance)),
              pw.SizedBox(height: 8),
              _buildSummaryRow('Ticket Medio', CurrencyFormatter.format(averageTicket)),
              _buildSummaryRow('Maior Faturamento', highestRevenueWeekday),
              pw.SizedBox(height: 20),

              // Expenses by category
              if (expensesByCategory.isNotEmpty) ...[
                pw.Text(
                  'Despesas por Categoria',
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 12),
                ...expensesByCategory.entries.map((entry) {
                  final total = expensesByCategory.values.fold(0.0, (a, b) => a + b);
                  final percentage = total > 0 ? (entry.value / total) * 100 : 0;
                  return _buildCategoryRow(
                    entry.key.label,
                    CurrencyFormatter.format(entry.value),
                    '${percentage.toStringAsFixed(1)}%',
                  );
                }),
              ],

              pw.Spacer(),

              // Footer
              pw.Center(
                child: pw.Text(
                  'Gerado por PetShop Finance',
                  style: const pw.TextStyle(
                    fontSize: 10,
                    color: PdfColors.grey600,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) => pdf.save(),
      name: 'relatorio_petshop_$period.pdf',
    );
  }

  static pw.Widget _buildSummaryRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label, style: const pw.TextStyle(fontSize: 14)),
          pw.Text(
            value,
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildCategoryRow(
      String category, String value, String percentage) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 3),
      child: pw.Row(
        children: [
          pw.Expanded(
            flex: 3,
            child: pw.Text(category, style: const pw.TextStyle(fontSize: 12)),
          ),
          pw.Expanded(
            flex: 1,
            child: pw.Text(
              percentage,
              style: const pw.TextStyle(fontSize: 12, color: PdfColors.grey600),
              textAlign: pw.TextAlign.right,
            ),
          ),
          pw.Expanded(
            flex: 2,
            child: pw.Text(
              value,
              style: pw.TextStyle(
                  fontSize: 12, fontWeight: pw.FontWeight.bold),
              textAlign: pw.TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
