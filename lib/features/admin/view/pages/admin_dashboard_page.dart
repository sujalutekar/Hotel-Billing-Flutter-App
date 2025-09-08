import 'package:flutter/material.dart';
import 'package:hotel_billing/features/admin/view/pages/branches/manage_branches_page.dart';
import 'package:hotel_billing/features/admin/view/pages/menu/manage_menu_page.dart';
import 'package:hotel_billing/features/admin/view/pages/profile_page.dart';
import 'package:hotel_billing/features/admin/view/pages/report/view_reports_page.dart';
import 'package:hotel_billing/features/admin/view/widgets/custom_card.dart';

class AdminDashboardPage extends StatelessWidget {
  static const String routeName = '/admin-dashboard';

  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).pushNamed(ProfilePage.routenName);
            },
            icon: Icon(Icons.person),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              // manage branches
              CustomCard(
                heading: 'Manage Branches',
                onTap: () {
                  Navigator.of(context).pushNamed(ManageBranchesPage.routeName);
                },
              ),

              // manage items/menu
              CustomCard(
                heading: 'Manage Menu',
                onTap: () {
                  Navigator.of(context).pushNamed(ManageMenuPage.routeName);
                },
              ),

              // view report
              CustomCard(
                heading: 'View Reports',
                onTap: () {
                  Navigator.of(context).pushNamed(ViewReportsPage.routeName);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
