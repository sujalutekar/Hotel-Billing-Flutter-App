// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hotel_billing/core/provider/current_usermodel.dart';
import 'package:hotel_billing/features/admin/view/pages/admin_dashboard_page.dart';
import 'package:hotel_billing/features/admin/viewmodel/branch_viewmodel.dart';
import 'package:hotel_billing/features/admin/viewmodel/menu_viewmodel.dart';
import 'package:hotel_billing/features/auth/model/user_model.dart';
import 'package:hotel_billing/features/auth/view/pages/auth_page.dart';
import 'package:hotel_billing/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:hotel_billing/features/home/view/pages/home_page.dart';
import 'package:hotel_billing/features/home/viewmodel/home_viewmodel.dart';
import 'package:hotel_billing/features/home/viewmodel/cart_viewmodel.dart';
import 'package:hotel_billing/firebase_options.dart';
import 'package:hotel_billing/router.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewmodel()),
        ChangeNotifierProvider(create: (_) => BranchViewmodel()),
        ChangeNotifierProvider(create: (_) => CurrentUsermodel()),
        ChangeNotifierProvider(create: (_) => MenuViewmodel()),
        ChangeNotifierProvider(create: (_) => HomeViewmodel()),
        ChangeNotifierProvider(create: (_) => CartViewmodel()),
      ],
      child: MaterialApp(
        title: 'Hotel Billing',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        onGenerateRoute: (settings) => generateRoute(settings),
        home: StreamBuilder(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasData) {
              // log(snapshot.data!.email.toString());
              FirebaseFirestore.instance
                  .collection('users')
                  .doc(snapshot.data!.uid)
                  .get()
                  .then((value) {
                    final userData = value.data();

                    // setting current usermodel
                    context.read<CurrentUsermodel>().setUserModel(
                      UserModel(
                        id: userData?['id'] ?? '',
                        email: userData?['email'] ?? '',
                        name: userData?['name'] ?? '',
                        hotelId: userData?['hotelId'] ?? '',
                        isAdmin: userData?['isAdmin'] ?? false,
                      ),
                    );

                    context.read<HomeViewmodel>().getCurrentHotelData(
                      hotelId: userData?['hotelId'],
                    );

                    log(
                      context
                          .read<CurrentUsermodel>()
                          .userModel
                          .toMap()
                          .toString(),
                      name: "CurrentUsermodel in main.dart",
                    );

                    // Navigate based on isAdmin value
                    final bool isAdmin = userData?['isAdmin'] ?? false;
                    if (isAdmin) {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        AdminDashboardPage.routeName,
                        (route) => false,
                      );
                    } else {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        HomePage.routeName,
                        (route) => false,
                      );
                    }
                  });
            }

            return const AuthPage();
          },
        ),
      ),
    );
  }
}
