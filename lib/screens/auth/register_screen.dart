import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final AuthController _authController = Get.find();

  String firstName = '';
  String lastName  = '';
  String email  = '';
  String password  = '';
  String confirmPassword  = '';
  String securityQuestion  = '';
  String securityQuestionAnswer  = '';
  bool subscribleToMail = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                label: Text("First Name")
              ),
              onChanged: (text) {},
            ),
            TextField(
              decoration: InputDecoration(
                label: Text("Last Name")
              ),
              onChanged: (text) {},
            ),
            TextField(
              decoration: InputDecoration(
                label: Text("Email")
              ),
              onChanged: (text) {},
            ),
            TextField(
              decoration: InputDecoration(
                label: Text("Password")
              ),
              obscureText: true,
              onChanged: (text) {},
            ),
            TextField(
              decoration: InputDecoration(
                label: Text("Confirm Password")
              ),
              onChanged: (text) {},
            ),
            TextField(
              decoration: InputDecoration(
                label: Text("Security Answer")
              ),
              onChanged: (text) {},
            ),
            Row(
              children: [
                Checkbox(value: subscribleToMail, onChanged: (newValue) {
                  setState(() {
                    subscribleToMail = newValue ?? false;
                  });
                }),
                Text("Subscribe to Mailing List"),
              ],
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
                            _authController.register(name: "$firstName $lastName", password: password, email: email, secQuestion: securityQuestion, secQuestionAnswer: securityQuestionAnswer).then((res) {
                              if (res == false) {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                  content: const Text('Invalid data!'),
                                ));
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                  content: const Text('You have registered successfully!'),
                                ));
                              }
                            });
                          },
                          child: Text("Register", style: TextStyle(fontWeight: FontWeight.bold),)
                        ),
                      ),
                    ),
          ],
        ),
      ),
    );
  }
}