
import 'package:appwrite/appwrite.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:library_app/config/appwrite.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final storage = FlutterSecureStorage();

  Map? userData;
  @override
  void initState() {
    super.initState();
    getUser();
  }

  getUser() async {
    try {
      var userId = await storage.read(key: 'userId');

      var user = await AppwriteConfig.tablesDB.getRow(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.userCollection,
        rowId: userId ?? "",
      );
      setState(() {
        userData = user.data;
      });
    } on AppwriteException {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: const Text("home"),
            centerTitle: true,
            backgroundColor: Colors.greenAccent,
            expandedHeight: 150,
            pinned: true,
            flexibleSpace: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Wellcome ${userData?["fullName"] ?? "back"}",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontFamily: "Kreon",
                  ),
                ),
                SizedBox(height: 40),
              ],
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20)),
          SliverToBoxAdapter(
            child: CarouselSlider(
              options: CarouselOptions(
                height: 200,
                aspectRatio: 16 / 7,
                viewportFraction: 0.8,
                initialPage: 0,
                enableInfiniteScroll: true,
                reverse: false,
                autoPlay: true,
                autoPlayInterval: Duration(seconds: 3),
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                autoPlayCurve: Curves.fastOutSlowIn,
                enlargeCenterPage: true,
                enlargeFactor: 0.3,
                onPageChanged: (index, _) {},
                scrollDirection: Axis.horizontal,
              ),

              items: [
                Image.asset("assets/images/library5.png", fit: BoxFit.fitWidth),
                Image.asset("assets/images/library6.png", fit: BoxFit.cover),
                Image.asset("assets/images/library7.png", fit: BoxFit.cover),
              ],
            ),
          ),

          SliverList.builder(
            itemBuilder: (context, index) {
              return ListTile(leading: CircleAvatar());
            },
          ),
        ],
      ),
    );
  }
}