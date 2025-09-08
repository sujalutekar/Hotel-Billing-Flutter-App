import 'package:flutter/material.dart';

class BranchTile extends StatelessWidget {
  final String branchCode;

  const BranchTile({super.key, required this.branchCode});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hotel Code: '),
              Text(branchCode, style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          // Spacer(),
          // IconButton(
          //   onPressed: () {
          //     showSnackBar(context, 'Coming Soon');
          //   },
          //   icon: Icon(Icons.edit),
          // ),
        ],
      ),
    );
  }
}
