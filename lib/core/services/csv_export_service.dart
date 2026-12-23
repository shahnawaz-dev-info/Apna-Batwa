import 'dart:convert';
import 'dart:typed_data';
import 'package:csv/csv.dart';
import '../../features/dashboard/presentation/providers/dashboard_providers.dart';
import '../utils/formatters.dart';
import 'file_export_helper.dart';

class CsvExportService {
  static final CsvExportService instance = CsvExportService._internal();
  CsvExportService._internal();

  Future<void> exportTransactionsCsv({
    required List<CombinedTransactionItem> transactions,
  }) async {
    final List<List<dynamic>> rows = [
      ['Date', 'Type', 'Category / Title', 'Amount (PKR)', 'Note'],
    ];

    for (final t in transactions) {
      final formattedAmount = (t.amountCents / 100.0).toStringAsFixed(2);
      rows.add([
        CurrencyFormatter.formatDate(t.date),
        t.type.toUpperCase(),
        t.title,
        formattedAmount,
        t.note ?? '',
      ]);
    }

    final csvData = const ListToCsvConverter().convert(rows);
    final filename =
        'ApnaBatwa_Transactions_${DateTime.now().millisecondsSinceEpoch}.csv';

    await exportBytesOrFile(
      filename: filename,
      bytes: Uint8List.fromList(utf8.encode(csvData)),
      mimeType: 'text/csv',
      shareSubject: 'Apna Batwa CSV Transactions',
      shareText: 'CSV Export from Apna Batwa.',
    );
  }
}
