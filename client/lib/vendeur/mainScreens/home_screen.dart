import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:user_app/vendeur/global/global.dart';
import 'package:user_app/vendeur/model/menus.dart';
import 'package:user_app/vendeur/uploadScreens.dart/menus_upload_screen.dart';
import 'package:user_app/vendeur/widgets/info_design.dart';
import 'package:user_app/vendeur/widgets/my_drower.dart';
import 'package:user_app/vendeur/widgets/progress_bar.dart';
import 'package:user_app/vendeur/widgets/text_widget_header.dart';

import '../../livreur/global/global.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final userName = sharedPreferences?.getString("name") ?? "Default Name";
    final userId = sharedPreferences?.getString("uid");

    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.red, Colors.redAccent],
              begin: FractionalOffset(0.0, 0.0),
              end: FractionalOffset(1.0, 0.0),
              stops: [0.0, 1.0],
              tileMode: TileMode.clamp,
            ),
          ),
        ),
        title: Text(
          userName,
          style: const TextStyle(fontSize: 30, fontFamily: "Lobster"),
        ),
        centerTitle: true,
        automaticallyImplyLeading: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MenusUploadScreen(),
                ),
              );
            },
            icon: const Icon(
              Icons.post_add,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: userId == null
          ? Center(child: Text("ID client introuvable"))
          : CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            delegate: TextWidgetHeader(title: "mes catégories"),
          ),
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection("sellers")
                .doc(userId)
                .collection("menus")
                .orderBy("publishedDate", descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              return !snapshot.hasData
                  ? SliverToBoxAdapter(
                child: Center(
                  child: circularProgress(),
                ),
              )
                  : SliverStaggeredGrid.countBuilder(
                crossAxisCount: 1,
                staggeredTileBuilder: (context) =>
                const StaggeredTile.fit(1),
                itemBuilder: (context, index) {
                  Menus model = Menus.fromJson(
                    snapshot.data!.docs[index].data()!
                    as Map<String, dynamic>,
                  );
                  return InfoDesignWidget(
                    model: model,
                    context: context,
                  );
                },
                itemCount: snapshot.data!.docs.length,
              );
            },
          ),
        ],
      ),
    );
  }
}