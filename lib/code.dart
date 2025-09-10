// import 'dart:async';
// import 'package:library_app/login.dart';
// import 'package:flutter/material.dart';

// class Onboarding extends StatefulWidget {
//   const Onboarding({super.key});

//   @override
//   State<Onboarding> createState() => _OnboardingState();
// }

// class _OnboardingState extends State<Onboarding> {
//   final PageController _pageController = PageController();
//   Timer? _timer;
//   int currentIndex = 0;

//   @override
//   initState() {
//     super.initState();
//     animatePage();
//   }

//   animatePage() {
//     _timer = Timer.periodic(Duration(seconds: 2), (timer) {
//       if (currentIndex >= 2) {
//         _pageController.animateTo(
//           0,
//           duration: Duration(milliseconds: 300),
//           curve: Curves.easeIn,
//         );
//       } else {
//         _pageController.nextPage(
//           duration: Duration(milliseconds: 300),
//           curve: Curves.easeInOutCirc,
//         );
//       }
//     });
//   }

//   List<Map> onboardingData = [
//     {
//       "title": "Explore a new book a new day",
//       "subTitle":
//           "Discover a wide range of books across various genres and find your next favorite read.",
//       "image": "assets/images/girl.jpg",
//     },
//     {
//       "title": "Join a community of book lovers",
//       "subTitle":
//           "Connect with fellow readers, share your thoughts, and join discussions about your favorite books.",
//       "image": "assets/images/hand.jpg",
//     },
//     {
//       "title": "Track your reading journey",
//       "subTitle":
//           "Keep track of the books you've read, want to read, and are currently reading.",
//       "image": "assets/images/man.jpg",
//     },
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           Center(
//             child: SizedBox(
//               height: 600,
//               child: PageView.builder(
//                 controller: _pageController,
//                 onPageChanged: (index) {
//                   setState(() {
//                     currentIndex = index;
//                   });
//                 },
//                 itemCount: onboardingData.length,
//                 itemBuilder: (context, index) {
//                   var data = onboardingData[index];
//                   return Container(
//                     margin: const EdgeInsets.symmetric(
//                       horizontal: 30,
//                       vertical: 20,
//                     ),
//                     child: Column(
//                       children: [
//                         Container(
//                           height: 400,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           child: Column(
//                             children: [
//                               Container(
//                                 height: 300,
//                                 margin: EdgeInsets.symmetric(horizontal: 25),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(20),
//                                 ),
//                                 child: Image.asset(
//                                   data['image'],
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                               Text(
//                                 data['title'],
//                                 style: TextStyle(
//                                   fontFamily: "braven",
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.bold,
//                                   letterSpacing: 5,
//                                 ),
//                               ),
//                               Text(
//                                 data['subTitle'],
//                                 style: TextStyle(
//                                   fontFamily: "Kreon",
//                                   fontSize: 15,
//                                   color: Colors.grey.shade600,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//           GestureDetector(
//             onTap: () {
//               if (currentIndex < 2) {
//                 _pageController.nextPage(
//                   duration: Duration(milliseconds: 300),
//                   curve: Curves.bounceIn,
//                 );
//               } else {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => Login()),
//                 );
//               }
//             },
//             child: Container(
//               height: 45,
//               margin: EdgeInsets.symmetric(horizontal: 20),

//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(20),
//                 color: Colors.red,
//               ),
//               child: Center(
//                 child: Center(
//                   child: Text(
//                     currentIndex < 2 ? "Next" : "Continue",
//                     style: TextStyle(fontSize: 16, color: Colors.blue),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
