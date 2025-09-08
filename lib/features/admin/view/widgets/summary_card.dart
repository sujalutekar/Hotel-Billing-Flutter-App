import 'package:flutter/material.dart';

class SummaryCard extends StatelessWidget {
  final Color backgroundColor;
  final String heading;
  final String subHeading;

  const SummaryCard({
    super.key,
    required this.backgroundColor,
    required this.heading,
    required this.subHeading,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      // color: Colors.green.shade50,
      color: backgroundColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              // 'Total Revenue',
              heading,
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Text(
              // '₹ ${totalRevenue.toStringAsFixed(2)}',
              subHeading,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
