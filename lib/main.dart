import 'package:flutter/material.dart';
import 'package:mechalink/View/Client/Client_profile/client_profile.dart';
import 'package:mechalink/View/Client/Client_profile/three_dots.dart';
import 'package:mechalink/View/Client/Home/Home.dart';
import 'package:mechalink/View/Client/Home/area.dart';

import 'package:mechalink/View/Client/Technicians/technicians.dart';
import 'package:mechalink/View/Registration_Technician/intro_signin.dart';
import 'package:mechalink/View/Technician%20Profile/dots.dart';
import 'package:mechalink/View/Technician%20Profile/technician_profile.dart';

import 'View/Clientortechnician/clientortechnician.dart';
import 'View/Registration_Technician/sigin.dart';
import 'View/Splash_screen/splashscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:ThreeDots(),
    );
  }
}
