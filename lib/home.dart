import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import 'package:library_app/homescreen.dart';
import 'package:library_app/recent_screen.dart';
import 'package:library_app/settings_screen.dart';
import 'package:library_app/upload_screen.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0;

  List<Widget> screens = [
    HomeScreen(),
    RecentScreen(),
    UploadScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(IconsaxPlusBold.home_1),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(IconsaxPlusBold.receipt_1),
            label: "Recent",
          ),
          BottomNavigationBarItem(
            icon: Icon(IconsaxPlusBold.add_circle),
            label: "Upload",
          ),
          BottomNavigationBarItem(
            icon: Icon(IconsaxPlusBold.setting_2),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
