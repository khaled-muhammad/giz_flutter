import 'package:blabn/controllers/auth_controller.dart';
import 'package:blabn/screens/auth/login_screen.dart';
import 'package:blabn/screens/auth/register_screen.dart';
import 'package:blabn/screens/loading_screen.dart';
import 'package:blabn/screens/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  Get.put(AuthController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'B.Laban',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.lightBlue),
      ),
      getPages: [
        GetPage(
          name: '/welcome',
          page: () => const WelcomeScreen()
        ),
        GetPage(
          name: '/loading',
          page: () => const LoadingScreen()
        ),
        GetPage(
          name: '/auth/login',
          page: () => const LoginScreen(),
        ),
        GetPage(
          name: '/auth/register',
          page: () => const RegisterScreen(),
        ),
      ],
      initialRoute: '/loading',
    );
  }
}