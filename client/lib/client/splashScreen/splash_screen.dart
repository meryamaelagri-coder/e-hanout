import 'dart:async';

import 'package:flutter/material.dart';
import 'package:user_app/client/authentication/auth_screen.dart';
import 'package:user_app/client/global/global.dart';
import 'package:user_app/client/mainScreens/home_screen.dart';

import '../../livreur/global/global.dart';

class MySplashScreenc extends StatefulWidget {
  const MySplashScreenc({super.key});

  @override
  State<MySplashScreenc> createState() => _MySplashScreenState();
}

class _MySplashScreenState extends State<MySplashScreenc> {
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
      decoration: const BoxDecoration(
          gradient: LinearGradient(
              colors: [
                Colors.pinkAccent,
                Colors.redAccent,
              ],
              begin: FractionalOffset(0.0, 0.0),
              end: FractionalOffset(1.0, 0.0),
              stops: [0.0, 1.0],
              tileMode: TileMode.clamp)),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/images/img.png'),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: const [
                  Text(
                    'Commandez des produits d\'épicerie en ligne avec e-Hanout',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontFamily: "Train",
                        letterSpacing: 3),
                  ),
                  Text(
                    "L'application de livraison de produits d'épicerie && la plus grande et numéro un au monde.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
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
