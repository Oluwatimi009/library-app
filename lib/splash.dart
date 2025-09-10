import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:library_app/Onboarding.dart';
import 'package:library_app/config/appwrite.dart';
import 'package:library_app/home.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3), () async {
      final storage = FlutterSecureStorage();
      try {
        var user = await AppwriteConfig.acoount.get();
        print(user);
        if (!await storage.containsKey(key: "userId")) {
          await storage.write(key: "userId", value: user.$id);
        }
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Home()),
        );
      } catch (e) {
        print(e);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Onboarding()),
        );
      }
    });

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: AssetImage("assets/images/book.jpg"),
          ),
        ),
        child: Center(
          child: Text(
            "LIBRARY",
            style: TextStyle(
              fontFamily: "super",
              fontSize: 58,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
              letterSpacing: 10,
            ),
          ),
        ),
      ),
    );
  }
}
