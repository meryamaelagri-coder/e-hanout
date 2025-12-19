import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:user_app/vendeur/widgets/simple_Appbar.dart';
import 'package:user_app/livreur/global/global.dart';
import 'package:user_app/vendeur/model/items.dart';
class ModifierItem extends StatefulWidget {
  final Items? model;
  const ModifierItem({Key? key, this.model}) : super(key: key);

  @override
  State<ModifierItem> createState() => _ModifierItemState();
}

class _ModifierItemState extends State<ModifierItem> {
  TextEditingController titleTextEditingController = TextEditingController();
  TextEditingController descriptionTextEditingController = TextEditingController();
  TextEditingController priceTextEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.model != null) {
      titleTextEditingController.text = widget.model!.title ?? "";
      descriptionTextEditingController.text = widget.model!.longDescription ?? "";
      priceTextEditingController.text = widget.model!.price.toString();
    }
  }

  void updateItem(String itemId) {
    if (widget.model != null && widget.model!.menuId != null) {
      FirebaseFirestore.instance
          .collection("sellers")
          .doc(sharedPreferences!.getString("uid"))
          .collection("menus")
          .doc(widget.model!.menuId!)
          .collection("items")
          .doc(itemId)
          .update({
        "title": titleTextEditingController.text.trim(),
        "longDescription": descriptionTextEditingController.text.trim(),
      "price": int.parse(priceTextEditingController.text.trim()),
      }).then((value) {
        Fluttertoast.showToast(msg: "Produit mis à jour avec succès");
        Navigator.pop(context);
      }).catchError((error) {
        print("Error updating item: $error");
        // Handle error appropriately
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SimpleAppBar(
        title: "Modifier le produit",
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleTextEditingController,
              decoration: const InputDecoration(
                labelText: "Titre",
              ),
            ),
            TextField(
              controller: descriptionTextEditingController,
              decoration: const InputDecoration(
                labelText: "quantite",
              ),
              maxLines: 1,
            ),
            TextField(
              controller: priceTextEditingController,
              decoration: const InputDecoration(
                labelText: "Prix",
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (widget.model?.itemId != null) {
                  updateItem(widget.model!.itemId!);
                }
              },
              child: const Text("Mettre à jour"),
            ),
          ],
        ),
      ),
    );
  }
}