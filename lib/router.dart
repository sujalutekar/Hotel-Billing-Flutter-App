import 'package:flutter/material.dart';
import 'package:hotel_billing/features/admin/view/pages/admin_dashboard_page.dart';
import 'package:hotel_billing/features/admin/view/pages/branches/add_new_branch_page.dart';
import 'package:hotel_billing/features/admin/view/pages/branches/manage_branches_page.dart';
import 'package:hotel_billing/features/admin/view/pages/menu/manage_menu_page.dart';
import 'package:hotel_billing/features/admin/view/pages/profile_page.dart';
import 'package:hotel_billing/features/admin/view/pages/report/view_reports_page.dart';
import 'package:hotel_billing/features/auth/view/pages/auth_page.dart';
import 'package:hotel_billing/features/home/view/pages/home_page.dart';
import 'package:hotel_billing/features/home/view/pages/past_order_page.dart';
import 'package:hotel_billing/features/home/view/pages/profile_page.dart';

Route<dynamic> generateRoute(RouteSettings routeSettings) {
  switch (routeSettings.name) {
    case HomePage.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const HomePage(),
      );

    case AuthPage.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const AuthPage(),
      );

    case AdminDashboardPage.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const AdminDashboardPage(),
      );

    case ManageBranchesPage.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const ManageBranchesPage(),
      );

    case AddNewBranchPage.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const AddNewBranchPage(),
      );

    case ManageMenuPage.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const ManageMenuPage(),
      );

    case ProfilePage.routenName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const ProfilePage(),
      );

    case ViewReportsPage.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const ViewReportsPage(),
      );

    case HomeProfilePage.routenName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const HomeProfilePage(),
      );

    case PastOrderPage.routeName:
      return MaterialPageRoute(
        settings: routeSettings,
        builder: (_) => const PastOrderPage(),
      );

    default:
      return MaterialPageRoute(
        builder: (_) => Scaffold(
          body: Center(
            child: Text('No route defined for ${routeSettings.name}'),
          ),
        ),
      );
  }
}
