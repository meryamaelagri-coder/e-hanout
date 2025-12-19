import "package:cloud_firestore/cloud_firestore.dart";
import "package:flutter/material.dart";
import "package:fluttertoast/fluttertoast.dart";
import "package:user_app/vendeur/global/global.dart";
import "package:user_app/vendeur/mainScreens/modifier.dart";
import "package:user_app/vendeur/model/items.dart";
import "package:user_app/vendeur/splashScreen/splash_screen.dart";
import "package:user_app/vendeur/widgets/simple_Appbar.dart";

import "../../livreur/global/global.dart";
class ItemDetailsScreen extends StatefulWidget {
  final Items? model;
  const ItemDetailsScreen({Key? key, this.model}) : super(key: key);

  @override
  State<ItemDetailsScreen> createState() => _ItemDetailsScreenState();
}

class _ItemDetailsScreenState extends State<ItemDetailsScreen> {
  TextEditingController counterTextEditingController = TextEditingController();

  void deleteItem(String itemId) {
    if (widget.model != null && widget.model!.menuId != null) {
      FirebaseFirestore.instance
          .collection("sellers")
          .doc(sharedPreferences!.getString("uid"))
          .collection("menus")
          .doc(widget.model!.menuId!)
          .collection("items")
          .doc(itemId)
          .delete()
          .then((value) {
        FirebaseFirestore.instance.collection("items").doc(itemId).delete();

        Fluttertoast.showToast(msg: "Produit supprimé avec succès");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MySplashScreenv()),
        );
      }).catchError((error) {
        print("Error deleting item: $error");
        // Handle error appropriately
      });
    }
  }

  void navigateToModifierItem() {
    if (widget.model != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ModifierItem(model: widget.model)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SimpleAppBar(
        title: sharedPreferences!.getString("name") ?? "",
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(widget.model?.thumbnailUrl ?? ""),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              widget.model?.title ?? "",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              widget.model?.longDescription ?? "",
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 14,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "${widget.model?.price ?? 0.0}DH",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 26,
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Center(
            child: InkWell(
              onTap: () {
                if (widget.model?.itemId != null) {
                  deleteItem(widget.model!.itemId!);
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(
                    colors: [Colors.pinkAccent, Colors.redAccent],
                    begin: FractionalOffset(0.0, 0.0),
                    end: FractionalOffset(1.0, 0.0),
                    stops: [0.0, 1.0],
                    tileMode: TileMode.clamp,
                  ),
                ),
                height: 50,
                width: MediaQuery.of(context).size.width - 13,
                child: const Center(
                  child: Text(
                    "Supprimer ce produit",
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: InkWell(
              onTap: () {
                navigateToModifierItem();
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(
                    colors: [Colors.blueAccent, Colors.lightBlueAccent],
                    begin: FractionalOffset(0.0, 0.0),
                    end: FractionalOffset(1.0, 0.0),
                    stops: [0.0, 1.0],
                    tileMode: TileMode.clamp,
                  ),
                ),
                height: 50,
                width: MediaQuery.of(context).size.width - 13,
                child: const Center(
                  child: Text(
                    "Modifier ce produit",
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}