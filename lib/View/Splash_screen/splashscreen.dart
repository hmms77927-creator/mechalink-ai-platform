// import 'dart:async';
//
// import 'package:flutter/material.dart';
// import 'package:mechalink/Constant/images.dart';
// import 'package:mechalink/View/Technician%20Profile/technician_profile.dart';
//
// class Splashscreen extends StatefulWidget {
//   const Splashscreen({super.key});
//
//   @override
//   State<Splashscreen> createState() => _SplashscreenState();
// }
//
// class _SplashscreenState extends State<Splashscreen> {
//   @override
//
//   void initState() {
//    Timer?   _timer ;
//     super.initState();
//     _timer =Timer(Duration( seconds: 5) ,Get.to(()=>TechnicianProfile()) );
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
// body: Stack(
//   children: [
//     Container(
//       width: double.infinity,
//       height: double.infinity,
//       child: Image.asset(AppImages.splash,fit: BoxFit.cover,),
//     )
//   ],
// ),
//     );
//   }
// }

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mechalink/Constant/images.dart';
import 'package:mechalink/View/Technician%20Profile/technician_profile.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() =>
      _SplashscreenState();
}

class _SplashscreenState
    extends State<Splashscreen> {

  @override
  void initState() {
    super.initState();

    Timer(

      const Duration(seconds: 5),

          () {

        Get.to(
              () => TechnicianProfile(),
        );

      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Stack(

        children: [

          SizedBox(

            width: double.infinity,
            height: double.infinity,

            child: Image.asset(
              AppImages.splash,
              fit: BoxFit.cover,
            ),
          )

        ],
      ),
    );
  }
}