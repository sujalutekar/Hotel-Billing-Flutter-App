import 'package:flutter/material.dart';
import 'package:hotel_billing/features/auth/view/pages/auth_page.dart';
import 'package:hotel_billing/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:provider/provider.dart';

import '../widgets/button.dart';
import '../widgets/my_textfield.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController hotelIdController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    confirmPasswordController.dispose();
    hotelIdController.dispose();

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
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Create your account!',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                      ),
                    ),
                    SizedBox(height: 20),

                    // Name
                    MyTextfield(
                      heading: 'Name',
                      hintText: 'sujal',
                      isPassword: false,
                      controller: nameController,
                      keyboardType: TextInputType.text,
                    ),
                    SizedBox(height: 10),

                    // Email
                    MyTextfield(
                      heading: 'Email address',
                      hintText: 'example@gmail.com',
                      isPassword: false,
                      controller: emailController,
                      keyboardType: TextInputType.text,
                    ),
                    SizedBox(height: 10),

                    // Password
                    MyTextfield(
                      heading: 'Password',
                      hintText: 'Password',
                      isPassword: true,
                      controller: passwordController,
                      keyboardType: TextInputType.visiblePassword,
                    ),
                    SizedBox(height: 20),

                    // Confirm Password
                    MyTextfield(
                      heading: 'Confirm Password',
                      hintText: 'Confirm Password',
                      isPassword: true,
                      controller: confirmPasswordController,
                      keyboardType: TextInputType.visiblePassword,
                    ),

                    SizedBox(height: 20),

                    MyTextfield(
                      heading: 'Hotel ID',
                      hintText: 'Enter your hotel id',
                      isPassword: false,
                      controller: hotelIdController,
                      keyboardType: TextInputType.number,
                    ),

                    SizedBox(height: 20),
                    Button(
                      text: 'Sign Up',
                      onTap: () => authViewModel.registerWithEmailAndPassword(
                        context: context,
                        name: nameController.text.toString().trim(),
                        email: emailController.text.toString().trim(),
                        password: passwordController.text.toString().trim(),
                        confirmPassword: confirmPasswordController.text
                            .toString()
                            .trim(),
                        hotelId: hotelIdController.text.toString().trim(),
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Already have an account?'),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => const AuthPage(),
                              ),
                            );
                          },
                          child: Text(
                            ' Login',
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
            ),
    );
  }
}
