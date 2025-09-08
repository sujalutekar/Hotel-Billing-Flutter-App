import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class InvoiceGenerator {
  static Future<Uint8List> buildInvoice({
    required String orderId,
    required DateTime? createdAt,
    required List<Map<String, dynamic>> items,
    required double total,
    String? hotelName,
  }) async {
    final doc = pw.Document();

    final formattedDate = createdAt == null
        ? '—'
        : '${createdAt.day.toString().padLeft(2, '0')}/${createdAt.month.toString().padLeft(2, '0')}/${createdAt.year}  '
              '${createdAt.hour.toString().padLeft(2, '0')}:${createdAt.minute.toString().padLeft(2, '0')}';

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Header(
            level: 0,
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  'Hotel $hotelName Invoice',
                  style: pw.TextStyle(
                    fontSize: 22,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text('#$orderId'),
              ],
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text('Date: $formattedDate'),
          pw.SizedBox(height: 16),
          pw.TableHelper.fromTextArray(
            headers: const ['Item', 'Qty', 'Price', 'Amount'],
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            cellAlignment: pw.Alignment.centerLeft,
            data: items.map((dish) {
              final name = (dish['dishName'] ?? '').toString();
              final qty = (dish['quantity'] as num?)?.toInt() ?? 1;
              final price = (dish['dishPrice'] as num?)?.toDouble() ?? 0.0;
              final amount = (qty * price);
              return [
                name,
                qty.toString(),
                '₹ ${price.toStringAsFixed(2)}',
                '₹ ${amount.toStringAsFixed(2)}',
              ];
            }).toList(),
          ),
          pw.SizedBox(height: 12),
          pw.Divider(),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.end,
            children: [
              pw.Text('Total: ', style: pw.TextStyle(fontSize: 14)),
              pw.SizedBox(width: 8),
              pw.Text(
                '₹ ${total.toStringAsFixed(2)}',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 24),
          pw.Text('Thank you for dining with us!'),
        ],
      ),
    );

    return doc.save();
  }
}
