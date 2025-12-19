import 'dart:async';

import 'package:flutter/material.dart';
import 'package:user_app/vendeur/authentication/auth_screen.dart';
import 'package:user_app/vendeur/global/global.dart';

import '../../livreur/global/global.dart';
import '../mainScreens/home_screen.dart';

class MySplashScreenv extends StatefulWidget {
  const MySplashScreenv({super.key});

  @override
  State<MySplashScreenv> createState() => _MySplashScreenState();
}

class _MySplashScreenState extends State<MySplashScreenv> {
  startTimer() {
    Timer(const Duration(seconds: 2), () async {
      if (firebaseAuth.currentUser != null) {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const HomeScreen()));
      } else {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const AuthScreen()));
      }
    });
  }

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
        child: Container(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/images/asd.jpg'),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: const [
                  Text(
                    'App des produits vendeurs',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.black54,
                        fontSize: 48,
                        fontFamily: "Signatra",
                        letterSpacing: 3),
                  ),
                  Text(
                    "L'application de livraison de produits d'épicerie la plus grande et la plus importante au monde",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.black54,
                        fontSize: 24,
                        fontFamily: "Signatra",
                        letterSpacing: 3),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    ));
  }
}
