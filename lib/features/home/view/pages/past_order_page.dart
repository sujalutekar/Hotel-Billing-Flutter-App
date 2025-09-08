import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hotel_billing/core/provider/current_usermodel.dart';
import 'package:hotel_billing/features/home/utils/invoice_generator.dart';
import 'package:hotel_billing/features/home/viewmodel/home_viewmodel.dart';
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';

class PastOrderPage extends StatelessWidget {
  static const String routeName = '/past-order-page';

  const PastOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUsermodel = Provider.of<CurrentUsermodel>(context);
    final currentHotelData = Provider.of<HomeViewmodel>(
      context,
    ).currentHotelData;

    return Scaffold(
      appBar: AppBar(title: Text('Past Orders')),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('hotels')
            .doc(currentUsermodel.userModel.hotelId)
            .collection('orders')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text('No orders yet.'));
          }

          final orders = snapshot.data!.docs;

          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemBuilder: (context, index) {
              final data = orders[index].data();
              final total = (data['total'] as num?)?.toDouble() ?? 0.0;
              final createdAt = (data['createdAt'] as Timestamp?)?.toDate();
              final dateStr = createdAt == null
                  ? '—'
                  : '${createdAt.day.toString().padLeft(2, '0')}/${createdAt.month.toString().padLeft(2, '0')}/${createdAt.year} • '
                        '${createdAt.hour.toString().padLeft(2, '0')}:${createdAt.minute.toString().padLeft(2, '0')}';
              final items = (data['items'] as List?)?.cast<Map>() ?? const [];

              return Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  childrenPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  title: Text(
                    'Total: ₹ ${total.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    dateStr,
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  children: [
                    const Divider(height: 1),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton.icon(
                          icon: const Icon(Icons.picture_as_pdf),
                          label: const Text('View Invoice'),
                          onPressed: () async {
                            final bytes = await InvoiceGenerator.buildInvoice(
                              orderId: orders[index].id,
                              createdAt: createdAt,
                              items: items
                                  .map((e) => Map<String, dynamic>.from(e))
                                  .toList(),
                              total: total,
                              hotelName: currentHotelData!['branchName'],
                            );
                            await Printing.layoutPdf(
                              onLayout: (_) async => bytes,
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    ...items.map((raw) {
                      final dish = Map<String, dynamic>.from(raw);
                      final name = (dish['dishName'] ?? '').toString();
                      final price =
                          (dish['dishPrice'] as num?)?.toDouble() ?? 0.0;
                      final qty = (dish['quantity'] as num?)?.toInt() ?? 1;

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child: Text(name)),
                            Text('x$qty'),
                            Spacer(),
                            Text('₹ ${(price * qty).toStringAsFixed(2)}'),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              );
            },
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemCount: orders.length,
          );
        },
      ),
    );
  }
}
