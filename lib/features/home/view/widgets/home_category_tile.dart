import 'package:flutter/material.dart';

class HomeCategoryTile extends StatelessWidget {
  final String categoryName;

  const HomeCategoryTile({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1.5,
      color: Colors.blue.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Icon(Icons.restaurant_menu_rounded, color: Colors.blue.shade600),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                categoryName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
