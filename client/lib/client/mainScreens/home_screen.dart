import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:user_app/client/Home/home.dart';
import 'package:user_app/client/assistant_methods/assistant_methods.dart';

import 'package:user_app/client/models/sellers.dart';
import 'package:user_app/client/widgets/sellers_design.dart';
import 'package:user_app/client/widgets/my_drower.dart';
import 'package:user_app/client/widgets/progress_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final items = [
    "assets/images/slider/111.jpg",
    "assets/images/slider/222.jpg",
    "assets/images/slider/333.jpg",
    "assets/images/slider/444.jpg",
    "assets/images/slider/555.jpg",
  ];

  @override
  void initState() {
    super.initState();

    clearCartNow(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        title: const Text(
          "e-Hanout",
          style: TextStyle(fontFamily: "Signatra", fontSize: 40),
        ),
        centerTitle: true,
        automaticallyImplyLeading: true,
      ),
      drawer: MyDrawer(),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                //Home(),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    height: MediaQuery.of(context).size.height * .3,
                    width: MediaQuery.of(context).size.width,
                    child: CarouselSlider(
                      items: items.map((Index) {
                        return Builder(builder: (BuildContext context) {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            margin: const EdgeInsets.symmetric(horizontal: 1.0),
                            decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(10)),
                            child: Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Image.asset(
                                  Index,
                                  fit: BoxFit.fill,
                                )),
                          );
                        });
                      }).toList(),
                      options: CarouselOptions(
                        height: 500,
                        aspectRatio: 16 / 9,
                        viewportFraction: 0.8,
                        initialPage: 0,
                        enableInfiniteScroll: true,
                        reverse: false,
                        autoPlay: true,
                        autoPlayInterval: const Duration(seconds: 2),
                        autoPlayAnimationDuration:
                        const Duration(milliseconds: 500),
                        autoPlayCurve: Curves.decelerate,
                        enlargeCenterPage: true,
                        enlargeFactor: 0.3,
                        scrollDirection: Axis.horizontal,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          StreamBuilder<QuerySnapshot>(
              stream:
              FirebaseFirestore.instance.collection("sellers").snapshots(),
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
                    Sellers sModel = Sellers.fromJson(
                        snapshot.data!.docs[index].data()
                        as Map<String, dynamic>);

                    return SellersDesignWidget(
                      model: sModel,
                      context: context,
                    );
                  },
                  itemCount: snapshot.data!.docs.length,
                );
              }),
        ],
      ),
    );
  }
}