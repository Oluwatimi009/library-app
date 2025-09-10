import 'dart:async';

import 'package:flutter/material.dart';
import 'package:library_app/Login.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController _pageController = PageController();
  int currentIndex = 0;
  Timer? _timer;

  @override
  initState() {
    super.initState();
    animatePage();
  }

  animatePage() {
    _timer = Timer.periodic(Duration(seconds: 2), (timer) {
      if (currentIndex == 2) {
        _pageController.animateTo(
          0,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      } else {
        _pageController.nextPage(
          duration: Duration(microseconds: 300),
          curve: Curves.easeInOutCirc,
        );
      }
    });
  }

  List<Map> OnboardingData = [
    {
      "title": "Explore a new book a new day",
      "subtitle": "Aute cillum irure occaecat do dolor.",
      "image": "assets/images/ebook.jpg",
    },
    {
      "title": "With Audio you are always learning",
      "subtitle": "Cillum cillum eu sunt veniam.",
      "image": "assets/images/girl.jpg",
    },
    {
      "title": "Explore unlimited wisdom with LIB App",
      "subtitle":
          "Lorem aute consequat deserunt sit eu consequat voluptate commodo.",
      "image": "assets/images/still.jpg",
    },
  ];
  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Center(
              child: SizedBox(
                height: 700,
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemCount: OnboardingData.length,
                  itemBuilder: (context, index) {
                    var data = OnboardingData[index];
                    return Container(
                      margin: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 400,
                            decoration: BoxDecoration(color: Colors.blue),
                            child: Image.asset(
                              data["image"],
                              fit: BoxFit.cover,
                            ),
                          ),
                          Text(
                            data["title"],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: "Kreon",
                              fontSize: 23,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 5,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            data["subtitle"],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: "super",
                              fontSize: 15,
                              fontWeight: FontWeight.w200,
                              letterSpacing: 5,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

            GestureDetector(
              onTap: () {
                if (currentIndex < 2) {
                  _pageController.nextPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.bounceIn,
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Login()),
                  );
                }
              },

              child: Container(
                height: 45,
                margin: EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.brown,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    currentIndex < 2 ? "Next" : "Continue",

                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
