import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hotel_billing/core/provider/current_usermodel.dart';
import 'package:hotel_billing/features/admin/view/pages/branches/add_new_branch_page.dart';
import 'package:hotel_billing/features/admin/view/widgets/branch_tile.dart';
import 'package:provider/provider.dart';

class ManageBranchesPage extends StatelessWidget {
  static const String routeName = '/manage-branches';

  const ManageBranchesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUsermodel = context.read<CurrentUsermodel>().userModel;

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Branches')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Action to add a new branch can be implemented here
          Navigator.of(context).pushNamed(AddNewBranchPage.routeName);
        },
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(
              'My Branches',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 20),

            StreamBuilder(
              stream: FirebaseFirestore.instance
                  .collection('hotels')
                  .doc(currentUsermodel.hotelId)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || !snapshot.data!.exists) {
                  return Center(child: Text('No branch found.'));
                } else {
                  final hotel = snapshot.data!;

                  return BranchTile(branchCode: hotel['hotelId']);
                }
              },
            ),

            SizedBox(height: 10),
            Text(
              'All Branches',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 20),
            StreamBuilder(
              stream: FirebaseFirestore.instance
                  .collection('hotels')
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return Center(child: Text('No hotels found.'));
                } else {
                  final hotels = snapshot.data!.docs;
                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: hotels.length,
                    itemBuilder: (context, index) {
                      final hotel = hotels[index];
                      return BranchTile(branchCode: hotel['hotelId']);
                    },
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
