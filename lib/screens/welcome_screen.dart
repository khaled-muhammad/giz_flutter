import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            // image: AssetImage('assets/welcome-bg.jpg'),
            image: AssetImage('assets/welcome_bg.jpg'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.lightBlueAccent, BlendMode.color),
            opacity: 1
          )
        ),
        child: Column(
          mainAxisAlignment: .spaceBetween,
          crossAxisAlignment: .start,
          children: [
            SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 20
                  ),
                  child: Hero(
                    tag: 'logo',
                    child: Image.asset(
                      'assets/blabanlogo.png',
                      width: 100,
                    ),
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(
              bottom: 15,

            ),
            child: Column(
              mainAxisSize: .min,
              crossAxisAlignment: .start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                    child: Container(
                      decoration: BoxDecoration(
                        // color: const Color.fromARGB(164, 3, 168, 244),
                        gradient: LinearGradient(
                          colors: [
                            Colors.blueAccent.withValues(alpha: .8),
                            Colors.lightBlueAccent.withValues(alpha: .8)
                          ]
                        ),
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(16),
                          bottomRight: Radius.circular(16),
                        )
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(
                          top: 20,
                          left: 20,
                          right: 30,
                          bottom: 20
                        ),
                        child: Column(
                          crossAxisAlignment: .start,
                          mainAxisSize: .min,
                          children: [
                            Text(
                              "Welcome To",
                              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                                color: Colors.white,
                                fontWeight: .bold,
                              ),
                            ),
                            Text(
                              "B.Laban!",
                              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                                color: Colors.white,
                                fontWeight: .bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 12,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(32),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                      child: TextButton(
                        onPressed: () {
                                  
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: BorderSide(
                            color: Colors.white,
                            width: 2
                          ),
                          backgroundColor: Colors.lightBlue.withValues(alpha: .3)
                        ),
                        child: Row(
                          mainAxisSize: .min,
                          children: [
                            Text(
                              "Explore the Sweet Life",
                              style: TextStyle(
                                fontWeight: .bold,
                                fontSize: 16
                              ),
                            ),
                            const SizedBox(width: 20),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.lightBlue,
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(
                                  LucideIcons.chevronRight,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                            )
                          ],
                        )
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 30
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.lightBlue,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            Get.toNamed('/auth/login');
                          },
                          label: Text(
                            "Login",
                            style: TextStyle(
                              fontWeight: FontWeight.bold
                            ),
                          )
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.lightBlue,
                          ),
                          onPressed: () {
                            Get.toNamed('/auth/register');
                          },
                          label: Text(
                            "Register",
                            style: TextStyle(
                              fontWeight: FontWeight.bold
                            ),
                          )
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ],
        )
      ),
    );
  }
}