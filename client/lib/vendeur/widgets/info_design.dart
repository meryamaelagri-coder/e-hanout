import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:user_app/vendeur/global/global.dart';
import 'package:user_app/vendeur/mainScreens/itemsScreen.dart';
import 'package:user_app/vendeur/model/menus.dart';
import 'package:user_app/vendeur/uploadScreens.dart/menus_upload_screen.dart';
import 'package:user_app/vendeur/widgets/edit.dart';

import '../../livreur/global/global.dart';

class InfoDesignWidget extends StatefulWidget {
  final Menus? model;

  InfoDesignWidget({Key? key, this.model, required BuildContext context}) : super(key: key);

  @override
  State<InfoDesignWidget> createState() => _InfoDesignWidgetState();
}

class _InfoDesignWidgetState extends State<InfoDesignWidget> {
  void deleteMenu(String menuId) {
    FirebaseFirestore.instance
        .collection("sellers")
        .doc(sharedPreferences!.getString("uid"))
        .collection("menus")
        .doc(menuId)
        .delete();

    Fluttertoast.showToast(msg: "Catégorie supprimée avec succès");
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ItemsScreen(model: widget.model)),
        );
      },
      splashColor: Colors.amber,
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Container(
          height: 300,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              Divider(
                height: 4,
                thickness: 3,
                color: Colors.grey[300],
              ),
              Image.network(
                widget.model!.thumbnailUrl!,
                height: 220,
                fit: BoxFit.cover,
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.model!.menuTitle!,
                    style: const TextStyle(
                      color: Colors.cyan,
                      fontSize: 20,
                      fontFamily: "Train",
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => EditMenuScreen(model: widget.model)),
                      );
                    },
                    icon: const Icon(Icons.edit, color: Colors.blue),
                  ),
                  IconButton(
                    onPressed: () {
                      deleteMenu(widget.model!.menuId!);
                    },
                    icon: const Icon(Icons.delete_sweep, color: Colors.pinkAccent),
                  ),
                ],
              ),
              // Ajoutez le reste de votre contenu ici, si nécessaire
              Divider(
                height: 4,
                thickness: 2,
                color: Colors.grey[300],
              ),
            ],
          ),
        ),
      ),
    );
  }
}