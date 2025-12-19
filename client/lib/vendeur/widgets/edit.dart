import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart' as storageRef;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:user_app/livreur/global/global.dart';
import 'package:user_app/vendeur/model/menus.dart';
import 'package:user_app/vendeur/widgets/error_Dialog.dart';

class EditMenuScreen extends StatefulWidget {
  final Menus? model;

  const EditMenuScreen({Key? key, this.model}) : super(key: key);

  @override
  _EditMenuScreenState createState() => _EditMenuScreenState();
}

class _EditMenuScreenState extends State<EditMenuScreen> {
  TextEditingController _titleController = TextEditingController();
  TextEditingController _infoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _titleController.text = widget.model!.menuTitle ?? '';
    _infoController.text = widget.model!.menuInfo ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modifier le categorie'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'titre de categorie'),
            ),
            TextFormField(
              controller: _infoController,
              decoration: const InputDecoration(labelText: 'info de categorie'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Update Firestore document
                FirebaseFirestore.instance
                    .collection('sellers')
                    .doc(sharedPreferences!.getString('uid'))
                    .collection('menus')
                    .doc(widget.model!.menuId!)
                    .update({
                  'menuTitle': _titleController.text,
                  'menuInfo': _infoController.text,
                })
                    .then((_) {
                  Fluttertoast.showToast(msg: 'Mise à jour de la catégorie réussie');
                  Navigator.pop(context);
                })
                    .catchError((error) {
                  Fluttertoast.showToast(msg: 'Failed to update menu: $error');
                });
              },
              child: const Text('modifier le categorie'),
            ),
          ],
        ),
      ),
    );
  }
}