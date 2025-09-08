import 'package:flutter/material.dart';
import 'package:hotel_billing/features/auth/view/pages/register_page.dart';
import 'package:hotel_billing/features/auth/view/widgets/button.dart';
import 'package:hotel_billing/features/auth/view/widgets/my_textfield.dart';
import 'package:hotel_billing/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:provider/provider.dart';

class AuthPage extends StatefulWidget {
  static const String routeName = '/auth';
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController hotelIdController =
      TextEditingController(); // New controller for Hotel ID

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<AuthViewmodel>(context);

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 233, 230, 230),
      body: authViewModel.isLoading
          ? Center(child: CircularProgressIndicator())
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Welcome Back!',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                  ),
                  Text('Please sign in to continue.'),
                  SizedBox(height: 20),

                  // textfields for email and password
                  MyTextfield(
                    heading: 'Email address',
                    hintText: 'example@gmail.com',
                    isPassword: false,
                    controller: emailController,
                    keyboardType: TextInputType.text,
                  ),
                  SizedBox(height: 10),
                  MyTextfield(
                    heading: 'Password',
                    hintText: 'Password',
                    isPassword: true,
                    controller: passwordController,
                    keyboardType: TextInputType.visiblePassword,
                  ),
                  SizedBox(height: 20),
                  MyTextfield(
                    heading: 'Hotel ID',
                    hintText: '0001',
                    isPassword: false,
                    controller: hotelIdController,
                    keyboardType: TextInputType.number,
                  ),
                  SizedBox(height: 20),
                  Button(
                    text: 'Sign In',
                    onTap: () {
                      authViewModel.loginWithEmailAndPassword(
                        context: context,
                        email: emailController.text,
                        password: passwordController.text,
                        hotelId: hotelIdController.text,
                      );
                    },
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Don\'t have an account?'),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const RegisterPage(),
                            ),
                          );
                        },
                        child: Text(
                          ' Sign Up',
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
