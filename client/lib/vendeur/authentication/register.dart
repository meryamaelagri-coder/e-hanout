import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:user_app/livreur/global/global.dart';
import 'package:user_app/vendeur/widgets/custom_text_field.dart';
import 'package:user_app/vendeur/widgets/error_Dialog.dart';
import 'package:user_app/vendeur/widgets/loading_dialog.dart';
import 'package:firebase_storage/firebase_storage.dart' as fStorage;
import 'package:shared_preferences/shared_preferences.dart';


import '../global/global.dart';
import '../mainScreens/home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmePasswordController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  XFile? imageXFile;
  final ImagePicker _picker = ImagePicker();

  Position position = new Position(
      longitude: 15.00,
      latitude: 2.23,
      timestamp: DateTime.now(),
      accuracy: 2.0,
      altitude: 10,
      altitudeAccuracy: 12,
      heading: 5,
      headingAccuracy: 2,
      speed: 2,
      speedAccuracy: 2);
  List<Placemark>? placeMarks;

  String sellerImageUrl = "";
  String completeAddress = "";

  Future<void> _getImage() async {
    imageXFile = await _picker.pickImage(source: ImageSource.gallery);
    setState(() {
      imageXFile;
    });
  }

  Future<void> getCurrentLocation() async {
    LocationPermission permission = await Geolocator.requestPermission();
    Position newPosition = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    setState(() {
      position = newPosition;
    });

    placeMarks =
    await placemarkFromCoordinates(position!.latitude, position!.longitude);
    Placemark pMarks = placeMarks![0];
    completeAddress =
    '${pMarks.subThoroughfare} ${pMarks.thoroughfare},${pMarks.subLocality} ${pMarks.locality},${pMarks.subAdministrativeArea}, ${pMarks.administrativeArea} ${pMarks.postalCode},${pMarks.country}';
    locationController.text = completeAddress;
  }

  void authenticateSellerAndSignUp() async {
    User? currentUser;

    try {
      await firebaseAuth
          .createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      )
          .then((auth) {
        currentUser = auth.user;
      }).catchError((error) {
        Navigator.pop(context);
        showDialog(
          context: context,
          builder: (context) {
            return ErrorDialog(
              message: error.message.toString(),
            );
          },
        );
      });

      if (currentUser != null) {
        saveDataToFireStore(currentUser!).then((value) {
          Navigator.pop(context);
          Route newRoute =
          MaterialPageRoute(builder: (context) => HomeScreen());
          Navigator.pushReplacement(context, newRoute);
        });
      }
    } catch (e) {
      Navigator.pop(context);
      showDialog(
        context: context,
        builder: (context) {
          return ErrorDialog(
            message: e.toString(),
          );
        },
      );
    }
  }

  Future<void> formValidation() async {
    if (imageXFile == null) {
      showDialog(
        context: context,
        builder: (context) {
          return const ErrorDialog(message: "Veuillez sélectionner une image");
        },
      );
    } else {
      if (passwordController.text == confirmePasswordController.text) {
        if (confirmePasswordController.text.isNotEmpty &&
            nameController.text.isNotEmpty &&
            phoneController.text.isNotEmpty &&
            locationController.text.isNotEmpty &&
            emailController.text.isNotEmpty) {
          showDialog(
            context: context,
            builder: (context) {
              return const LoadingDialog(
                message: "Enregistrement d'un compte...",
              );
            },
          );

          String fileName = DateTime.now().millisecondsSinceEpoch.toString();
          fStorage.Reference reference = fStorage.FirebaseStorage.instance
              .ref()
              .child('sellers')
              .child(fileName);
          fStorage.UploadTask uploadTask =
          reference.putFile(File(imageXFile!.path));
          fStorage.TaskSnapshot taskSnapshot =
          await uploadTask.whenComplete(() {});
          sellerImageUrl = await taskSnapshot.ref.getDownloadURL();

          authenticateSellerAndSignUp();
        } else {
          showDialog(
            context: context,
            builder: (context) {
              return const ErrorDialog(
                  message: "Veuillez saisir les informations requises pour l\'inscription");
            },
          );
        }
      } else {
        showDialog(
          context: context,
          builder: (context) {
            return const ErrorDialog(message: "Le mot de passe ne correspond pas");
          },
        );
      }
    }
  }

  Future<void> saveDataToFireStore(User currentUser) async {
    if (position != null) {
      FirebaseFirestore.instance
          .collection('sellers')
          .doc(currentUser.uid)
          .set({
        "sellerUID": currentUser.uid,
        "sellerEmail": currentUser.email,
        "sellerName": nameController.text.trim(),
        "sellerAvtar": sellerImageUrl,
        "phone": phoneController.text.trim(),
        "address": completeAddress,
        "status": "Approved",
        "earnings":0.0,
        "lat": position!.latitude,
        "lng": position!.longitude,
      });

      sharedPreferences = await SharedPreferences.getInstance();
      await sharedPreferences!.setString("uid", currentUser.uid);
      await sharedPreferences!.setString("email", currentUser.email.toString());
      await sharedPreferences!.setString("name", nameController.text.trim());
      await sharedPreferences!.setString("PhotoUrl", sellerImageUrl);
    } else {
      showDialog(
        context: context,
        builder: (context) {
          return const ErrorDialog(message: "Les données de localisation ne sont pas disponibles.");
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            const SizedBox(
              height: 10,
            ),
            InkWell(
              onTap: () {
                _getImage();
              },
              child: CircleAvatar(
                  radius: MediaQuery.of(context).size.width * 0.20,
                  backgroundColor: Colors.white,
                  backgroundImage: imageXFile == null
                      ? null
                      : FileImage(
                    File(imageXFile!.path),
                  ),
                  child: imageXFile == null
                      ? Icon(
                    Icons.add_photo_alternate,
                    size: MediaQuery.of(context).size.width * 0.20,
                    color: Colors.grey,
                  )
                      : null),
            ),
            const SizedBox(
              height: 10,
            ),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  CustomTextField(
                    data: Icons.person,
                    controller: nameController,
                    hintText: 'Nom',
                    isObsecre: false,
                  ),
                  CustomTextField(
                    data: Icons.email,
                    controller: emailController,
                    hintText: 'Email',
                    isObsecre: false,
                  ),
                  CustomTextField(
                    data: Icons.lock,
                    controller: passwordController,
                    hintText: 'Mot de passe',
                    isObsecre: true,
                  ),
                  CustomTextField(
                    data: Icons.lock,
                    controller: confirmePasswordController,
                    hintText: 'Confirmez le mot de passe',
                    isObsecre: true,
                  ),
                  CustomTextField(
                    data: Icons.phone,
                    controller: phoneController,
                    hintText: 'Téléphone',
                    isObsecre: false,
                  ),
                  CustomTextField(
                    data: Icons.my_location,
                    controller: locationController,
                    hintText: 'Adresse de l\'épicerie',
                    isObsecre: false,
                    enabled: true,
                  ),
                  Container(
                    width: 400,
                    height: 40,
                    alignment: Alignment.center,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          getCurrentLocation();
                        });
                      },
                      icon: const Icon(
                        Icons.location_on,
                        color: Colors.white,
                      ),
                      label: const Text(
                        'Obtenir ma position actuelle',
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 250, 171, 119),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          )),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            ElevatedButton(
              onPressed: () => {
                formValidation(),
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 249, 117, 161),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 50, vertical: 20)),
              child: const Text(
                "S\'inscrire",
                style:
                TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(
              height: 30,
            )
          ],
        ),
      ),
    );
  }
}