import 'dart:async';

import 'package:flutter/material.dart';
import 'package:user_app/livreur/authentication/auth_screen.dart';
import 'package:user_app/livreur/mainScreens/home_screen.dart';

import '../global/global.dart';

class MySplashScreenl extends StatefulWidget {
  const MySplashScreenl({super.key});

  @override
  State<MySplashScreenl> createState() => _MySplashScreenState();
}

class _MySplashScreenState extends State<MySplashScreenl> {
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
              child: Image.asset('assets/images/im.png'),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: 
              Column(
                children: const [
                  Text(
                    'App de livreur',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.black54,
                        fontSize: 48,
                        fontFamily: "Signatra",
                        letterSpacing: 3),
                  ),
                  Text(
                    "Application de livraison d'épicerie & la plus grande et numéro 1 au monde",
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
