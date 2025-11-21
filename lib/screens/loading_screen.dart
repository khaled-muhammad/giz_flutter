import 'package:blabn/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  final AuthController _authController = Get.find();
  
  @override
  void initState() {
    super.initState();
    _authController.checkAuth().then((authed) => {
    if (authed) {
      Get.toNamed('/dashboard')
    } else {
      Get.toNamed('/welcome')
    }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CircularProgressIndicator.adaptive(),
      ),
    );
  }
}