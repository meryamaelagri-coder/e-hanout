import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:user_app/client/assistant_methods/total_ammount.dart';
import 'package:user_app/livreur/splashScreen/splash_screen.dart';
import 'package:user_app/vendeur/splashScreen/splash_screen.dart';

import 'client/assistant_methods/address_changer.dart';
import 'client/assistant_methods/cart_item_counter.dart';
import 'client/splashScreen/splash_screen.dart';
import 'livreur/global/global.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  sharedPreferences = await SharedPreferences.getInstance();
  await Firebase.initializeApp();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CartItemCounter()),
        ChangeNotifierProvider(create: (context) => TotalAmmount()),
        ChangeNotifierProvider(create: (context) => AddressChanger()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Choix du rôle',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: RoleSelectionPage(),
      routes: {
        '/splashScreenV': (context) => MySplashScreenv(), // Page pour le vendeur
        '/splashScreenC': (context) => MySplashScreenc(), // Page pour le client
        '/splashScreenL': (context) => MySplashScreenl(), // Page pour le livreur
      },
    );
  }
}

class RoleSelectionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Choisissez votre rôle',
          style: TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 4.0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.redAccent, Colors.red],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Image.asset(
                'assets/images/app_icon.png', // Replace with your asset path
                height: 190,
                width: 900,
              ),
              SizedBox(height: 32),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.red,
                  backgroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  textStyle: TextStyle(fontSize: 18),
                ),
                onPressed: () {
                  // Enregistrer le choix du rôle dans SharedPreferences
                  sharedPreferences?.setString('role', 'vendeur');
                  Navigator.pushNamed(context, '/splashScreenV');
                },
                child: Text('Connecté en tant que vendeur'),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.red,
                  backgroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  textStyle: TextStyle(fontSize: 18),
                ),
                onPressed: () {
                  // Enregistrer le choix du rôle dans SharedPreferences
                  sharedPreferences?.setString('role', 'client');
                  Navigator.pushNamed(context, '/splashScreenC');
                },
                child: Text('Connecté en tant que client'),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.red,
                  backgroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  textStyle: TextStyle(fontSize: 18),
                ),
                onPressed: () {
                  // Enregistrer le choix du rôle dans SharedPreferences
                  sharedPreferences?.setString('role', 'livreur');
                  Navigator.pushNamed(context, '/splashScreenL');
                },
                child: Text('Connecté en tant que livreur'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
