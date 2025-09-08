import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hotel_billing/core/provider/current_usermodel.dart';
import 'package:hotel_billing/features/admin/view/widgets/summary_card.dart';
import 'package:provider/provider.dart';

class ViewReportsPage extends StatefulWidget {
  static const String routeName = '/view-report';

  const ViewReportsPage({super.key});

  @override
  State<ViewReportsPage> createState() => _ViewReportsPageState();
}

class _ViewReportsPageState extends State<ViewReportsPage> {
  @override
  Widget build(BuildContext context) {
    final currentUser = Provider.of<CurrentUsermodel>(context).userModel;

    return Scaffold(
      appBar: AppBar(title: const Text('Reports')),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(
              stream: FirebaseFirestore.instance
                  .collection('hotels')
                  .doc(currentUser.hotelId)
                  .collection('orders')
                  .orderBy('createdAt', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(
                    child: Text('No orders found for selected range.'),
                  );
                }

                final orders = snapshot.data!.docs;

                // log(orders.toString(), name: 'ORDERS');

                double totalRevenue = 0;
                int totalItems = 0;
                for (final doc in orders) {
                  final data = doc.data();
                  totalRevenue += (data['total'] as num?)?.toDouble() ?? 0.0;
                  final items = (data['items'] as List?) ?? const [];
                  for (final raw in items) {
                    final m = Map<String, dynamic>.from(raw as Map);
                    totalItems += (m['quantity'] as num?)?.toInt() ?? 0;
                  }
                }

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: [
                          Expanded(
                            child: SummaryCard(
                              backgroundColor: Colors.green.shade50,
                              heading: 'Total Revenue',
                              subHeading:
                                  '₹ ${totalRevenue.toStringAsFixed(2)}',
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: SummaryCard(
                              backgroundColor: Colors.blue.shade50,
                              heading: 'Items Sold',
                              subHeading: totalItems.toString(),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Orders list
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        itemCount: orders.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, i) {
                          final data = orders[i].data();
                          final total =
                              (data['total'] as num?)?.toDouble() ?? 0.0;
                          final createdAt = (data['createdAt'] as Timestamp?)
                              ?.toDate();
                          final items =
                              (data['items'] as List?)?.cast<Map>() ?? const [];
                          final dateStr = createdAt == null
                              ? '—'
                              : '${createdAt.day.toString().padLeft(2, '0')}/${createdAt.month.toString().padLeft(2, '0')}/${createdAt.year} '
                                    '${createdAt.hour.toString().padLeft(2, '0')}:${createdAt.minute.toString().padLeft(2, '0')}';

                          return Card(
                            elevation: 1,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '₹ ${total.toStringAsFixed(2)}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      Text(
                                        dateStr,
                                        style: TextStyle(
                                          color: Colors.grey.shade700,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  ...items.map((raw) {
                                    final m = Map<String, dynamic>.from(raw);
                                    final name = (m['dishName'] ?? '')
                                        .toString();
                                    final qty =
                                        (m['quantity'] as num?)?.toInt() ?? 1;
                                    final price =
                                        (m['dishPrice'] as num?)?.toDouble() ??
                                        0.0;
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 4,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(child: Text(name)),
                                          Text('x$qty'),
                                          Text(
                                            '₹ ${(price * qty).toStringAsFixed(2)}',
                                          ),
                                        ],
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
