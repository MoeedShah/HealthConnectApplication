import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Util/app_const.dart';
import '../service/auth_service.dart';
import 'SignupScreen.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  void _login() async {
    final success = await AuthService.login(
        usernameController.text, passwordController.text);
    if (success) {
      Get.off(() => const HomeScreen());
    } else {
      showWhiteSnackbar(
        'Error',
        'Invalid username or password',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/background page.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            Container(
              padding: const EdgeInsets.only(left: 30, top: 120),
              child: const Text(
                'H E A L T H  \nC O N N E C T',
                style: TextStyle(
                  color: Color.fromARGB(255, 50, 50, 50),
                  fontSize: 33,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).size.height * 0.5,
                  right: 30,
                  left: 30,
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: usernameController,
                      decoration: InputDecoration(
                        fillColor: const Color.fromARGB(255, 255, 255, 255),
                        filled: true,
                        hintText: 'Username',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      obscureText: true,
                      controller: passwordController,
                      decoration: InputDecoration(
                        fillColor: const Color.fromARGB(255, 255, 255, 255),
                        filled: true,
                        hintText: 'Password',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Sign In',
                          style: TextStyle(
                            color: Color.fromARGB(255, 50, 50, 50),
                            fontSize: 35,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        CircleAvatar(
                          radius: 25,
                          backgroundColor:
                              const Color.fromARGB(255, 255, 255, 255),
                          child: IconButton(
                            color: const Color.fromARGB(255, 50, 50, 50),
                            onPressed: _login,
                            icon: const Icon(Icons.arrow_forward),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                            onPressed: () {
                              Get.to(() => const SignUp());
                            },
                            child: Text(
                              "Don't have account? SignUp",
                              style: TextStyle(
                                decoration: TextDecoration.underline,
                                fontSize: 20,
                                color: const Color.fromARGB(255, 50, 50, 50),
                              ),
                            )),
                        // TextButton(
                        //     onPressed: () {},
                        //     child: Text(
                        //       'ForgotPassword?',
                        //       style: TextStyle(
                        //         decoration: TextDecoration.underline,
                        //         fontSize: 20,
                        //         color: Color(0xFF646464),
                        //       ),
                        //     ))
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
