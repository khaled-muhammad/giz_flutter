import 'package:blabn/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthController _authController = Get.find();
  String email    = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Center(
              child: Hero(
                tag: 'logo',
                child: Image.asset(
                  'assets/blabanlogo.png',
                  width: 100,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Hello Again!",
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                color: Colors.lightBlue,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text("Welcome back, you've been missed!"),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 22
              ),
              child: Form(
                child: Column(
                  mainAxisSize: .min,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 22
                      ),
                      child: TextFormField(
                        decoration: InputDecoration(
                          icon: Icon(
                            LucideIcons.mail,
                            color: Colors.blueGrey,
                          ),
                          label: Text('E-mail'),
                          border: InputBorder.none,
                        ),
                        onChanged: (text) {
                          setState(() {
                            email = text;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 22
                      ),
                      child: TextFormField(
                        decoration: InputDecoration(
                          icon: Icon(
                            LucideIcons.key,
                            color: Colors.blueGrey,
                          ),
                          label: Text('Password'),
                          border: InputBorder.none,
                          suffixIcon: IconButton(
                            onPressed: () {},
                            icon: Icon(
                              LucideIcons.eye,
                              color: Colors.blueGrey,
                            )
                          )
                        ),
                        obscureText: true,
                        onChanged: (text) {
                          setState(() {
                            print(text);
                            password = text;
                          });
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightBlue,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(16)
                            ),
                            padding: EdgeInsets.symmetric(
                              vertical: 12
                            )
                          ),
                          onPressed: () {
                            _authController.login(email, password).then((res) {
                              if (res == false) {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                  content: const Text('Wrong email or password!'),
                                ));
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                  content: const Text('You logged in successfully!'),
                                ));
                              }
                            });
                          },
                          child: Text("Login", style: TextStyle(fontWeight: FontWeight.bold),)
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: .center,
                      children: [
                        Text("Don't have an account?"),
                        const SizedBox(width: 8),
                        TextButton(
                          onPressed: () {
                            Get.offNamed('/auth/register');
                          },
                          child: Text("Register")
                        ),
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