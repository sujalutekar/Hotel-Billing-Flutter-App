import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hotel_billing/core/provider/current_usermodel.dart';
import 'package:hotel_billing/core/utils.dart';
import 'package:provider/provider.dart';

class HomeProfilePage extends StatelessWidget {
  static const String routenName = '/home-profile-page';

  const HomeProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUsermodel = Provider.of<CurrentUsermodel>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Name: ${currentUsermodel.userModel.name}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              'Email: ${currentUsermodel.userModel.email}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              'Hotel ID: ${currentUsermodel.userModel.hotelId}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Center(
              child: TextButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    Colors.lightBlue.shade300,
                  ),
                  foregroundColor: WidgetStatePropertyAll(Colors.black),
                ),
                onPressed: () {
                  showDialogBox(
                    context,
                    title: 'Logout',
                    content: 'Are you sure you want to logout?',
                    onConfirm: () async {
                      await FirebaseAuth.instance.signOut();
                      currentUsermodel.retestUserModel();
                      Navigator.of(
                        // ignore: use_build_context_synchronously
                        context,
                      ).pushNamedAndRemoveUntil('/auth', (route) => false);
                    },
                  );
                },
                child: Text('Logout'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
