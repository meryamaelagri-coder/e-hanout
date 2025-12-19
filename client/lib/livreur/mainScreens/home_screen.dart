import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:user_app/livreur/global/global.dart';
import 'package:user_app/livreur/mainScreens/earning_screens.dart';
import 'package:user_app/livreur/mainScreens/history_screen.dart';
import 'package:user_app/livreur/mainScreens/new_orders_screen.dart';
import 'package:user_app/livreur/mainScreens/not_yetDelivered_screen.dart';
import 'package:user_app/livreur/mainScreens/parcel_in_progress.dart';
import '../assistant_methods/get_current_location.dart';
import '../authentication/auth_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Card makeDashboardItems(String title, IconData iconData, int index) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.all(8),
      child: Container(
        decoration: index == 0 || index == 3 || index == 4
            ? const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.redAccent, Colors.pinkAccent],
            begin: FractionalOffset(0.0, 0.0),
            end: FractionalOffset(1.0, 0.0),
            stops: [0.0, 1.0],
            tileMode: TileMode.clamp,
          ),
        )
            : const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.redAccent, Colors.amber],
            begin: FractionalOffset(0.0, 0.0),
            end: FractionalOffset(1.0, 0.0),
            stops: [0.0, 1.0],
            tileMode: TileMode.clamp,
          ),
        ),
        child: InkWell(
          onTap: () {
            if (index == 0) {
              // new order
              Navigator.push(context,
                  MaterialPageRoute(builder: (c) => const NewOrdersScreen()));
            }
            //Parcel in progress
            if (index == 1) {
              Navigator.push(context,
                  MaterialPageRoute(builder: (c) => const ParcelInProgress()));
            }
            if (index == 2) {
              // not yet delivered
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (c) => const NotYetDeliveredScreen()));
            }
            if (index == 3) {
              // history
              Navigator.push(context,
                  MaterialPageRoute(builder: (c) => const HistoryScreen()));
            }
            if (index == 4) {
              // total earning
              Navigator.push(context,
                  MaterialPageRoute(builder: (c) => const EarningScreen()));
            }
            if (index == 5) {
              // logout
              firebaseAuth.signOut().then((value) {
                Navigator.push(context,
                    MaterialPageRoute(builder: (c) => const AuthScreen()));
              });
            }
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            verticalDirection: VerticalDirection.down,
            children: [
              const SizedBox(
                height: 50,
              ),
              Center(
                child: Icon(
                  iconData,
                  size: 40,
                  color: Colors.black,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Center(
                child: Text(
                  title,
                  style: const TextStyle(fontSize: 16, color: Colors.black),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    UserLocation uLocation = UserLocation();
    uLocation.getCurrentLocation();
    getPerParcelDeliveryAmount();
    getRiderPreviousEarnings();
  }

  getRiderPreviousEarnings() {
    String? uid = sharedPreferences?.getString("uid");
    if (uid != null) {
      FirebaseFirestore.instance
          .collection("riders")
          .doc(uid)
          .get()
          .then((snap) {
        var data = snap.data();
        if (data != null && data.containsKey("earnings")) {
          setState(() {
            previousRidersEarnings = data["earnings"].toString();
          });
        }
      }).catchError((error) {
        // Handle any errors here
        print("Erreur lors de la récupération des gains précédents du livreur: $error");
      });
    }
  }

  getPerParcelDeliveryAmount() {
    FirebaseFirestore.instance
        .collection("perDelivery")
        .doc("alizeb438")
        .get()
        .then((snap) {
      var data = snap.data();
      if (data != null && data.containsKey("amount")) {
        setState(() {
          perParcelDeliveryAmount = data["amount"].toString();
        });
      }
    }).catchError((error) {
      // Handle any errors here
      print("Erreur lors de la récupération du montant de livraison par colis : $error");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.red, Colors.pink],
              begin: FractionalOffset(0.0, 0.0),
              end: FractionalOffset(1.0, 0.0),
              stops: [0.0, 1.0],
              tileMode: TileMode.clamp,
            ),
          ),
        ),
        title: Text(
          "Bienvenue ${sharedPreferences?.getString("name") ?? 'Guest'}",
          style: const TextStyle(
              fontSize: 25,
              color: Colors.white,
              letterSpacing: 2,
              fontFamily: "Signatra"),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 1),
        child: GridView.count(
          crossAxisCount: 2,
          padding: const EdgeInsets.all(2),
          children: [
            makeDashboardItems("New Available Orders", Icons.assignment, 0),
            makeDashboardItems("Colis en cours", Icons.airport_shuttle, 1),
            makeDashboardItems("Non encore livré", Icons.location_history, 2),
            makeDashboardItems("Historique", Icons.done, 3),
            makeDashboardItems("Gains totaux", Icons.monetization_on, 4),
            makeDashboardItems("Déconnexion", Icons.logout, 5),
          ],
        ),
      ),
    );
  }
}