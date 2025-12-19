import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:user_app/livreur/global/global.dart';
import 'package:user_app/livreur/mainScreens/parcel_picking_screen.dart';

import '../assistant_methods/get_current_location.dart';
import '../models/address.dart';
import '../splashScreen/splash_screen.dart';

class ShipmentAddressDesign extends StatelessWidget {
  final Address? model;
  final String? orderStatus;
  final String? sellerId;
  final String? orderByUser;
  final String? orderId;

  const ShipmentAddressDesign({
    super.key,
    this.model,
    this.orderStatus,
    this.orderId,
    this.sellerId,
    this.orderByUser,
  });

  confirmParcelShipment(BuildContext context, String getOrderId, String sellerId, String purchaserId) {
    if (sharedPreferences == null || position == null || completeAddress == null) {
      // Handle null cases or show an error message
      print('One or more required values are null.');
      return;
    }

    FirebaseFirestore.instance.collection('orders').doc(getOrderId).update({
      "riderUID": sharedPreferences!.getString("uid"),
      "riderName": sharedPreferences!.getString("name"),
      "status": "picking",
      "lat": position!.latitude,
      "lng": position!.longitude,
      "address": completeAddress,
    });

    // Send rider to shipment screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ParcelPickingScreen(
          purchaserId: purchaserId,
          purchaserAddress: model!.fullAddress,
          purchaserLat: model!.lat,
          purchaserLng: model!.lng,
          sellerId: sellerId,
          getOrderId: getOrderId,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (model == null) {
      // Handle the case where model is null
      return const Center(child: Text("Aucun détail d'adresse disponible"));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(10.0),
          child: Text(
            "Détails de livraison :",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 90, vertical: 5),
            child: Table(
              children: [
                TableRow(
                  children: [
                    const Text(
                      "Nom",
                      style: TextStyle(color: Colors.black),
                    ),
                    Text(model!.name.toString()),
                  ],
                ),
                TableRow(
                  children: [
                    const Text(
                      "Numéro de téléphone",
                      style: TextStyle(color: Colors.black),
                    ),
                    Text(model!.phoneNumber ?? "N/A"),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.all(18.0),
          child: Text(
            model!.fullAddress ?? "No address provided",
            textAlign: TextAlign.justify,
          ),
        ),
        if (orderStatus != "ended")
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Center(
              child: InkWell(
                onTap: () {
                  UserLocation uLocation = UserLocation();
                  uLocation.getCurrentLocation();

                  if (orderId != null && sellerId != null && orderByUser != null) {
                    confirmParcelShipment(context, orderId!, sellerId!, orderByUser!);
                  } else {
                    // Handle null cases or show an error message
                    print('Order ID, Seller ID, or Order By User is null');
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(
                      colors: [Colors.cyan, Colors.amber],
                      begin: FractionalOffset(0.0, 0.0),
                      end: FractionalOffset(1.0, 0.0),
                      stops: [0.0, 1.0],
                      tileMode: TileMode.clamp,
                    ),
                  ),
                  width: MediaQuery.of(context).size.width - 40,
                  height: 50,
                  child: const Center(
                    child: Text(
                      "Confirmer - Livrer ce colis",
                      style: TextStyle(color: Colors.white, fontSize: 15.0),
                    ),
                  ),
                ),
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Center(
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MySplashScreenl(),
                  ),
                );
              },
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(
                    colors: [Colors.redAccent, Colors.pinkAccent],
                    begin: FractionalOffset(0.0, 0.0),
                    end: FractionalOffset(1.0, 0.0),
                    stops: [0.0, 1.0],
                    tileMode: TileMode.clamp,
                  ),
                ),
                width: MediaQuery.of(context).size.width - 40,
                height: 50,
                child: const Center(
                  child: Text(
                    "Retour",
                    style: TextStyle(color: Colors.white, fontSize: 15.0),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}