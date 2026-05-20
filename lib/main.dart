import 'package:flutter/material.dart';
import 'package:mechalink/Features/Controllers/location_controller.dart';
import 'package:mechalink/View/Chat/chat_1.dart';
import 'package:mechalink/View/Client/Client_profile/client_profile.dart';
import 'package:mechalink/View/Client/Client_profile/three_dots.dart';
import 'package:mechalink/View/Client/Home/Home.dart';
import 'package:mechalink/View/Client/Home/area.dart';
import 'package:mechalink/View/Client/Technicians/technicians.dart';
import 'package:mechalink/View/Location/location_1.dart';
import 'package:mechalink/View/Registration_Technician/intro_signin.dart';
import 'package:mechalink/View/Technician%20Profile/dots.dart';
import 'package:mechalink/View/Technician%20Profile/technician_profile.dart';
import 'View/Clientortechnician/clientortechnician.dart';
import 'View/Registration_Technician/sigin.dart';
import 'View/Splash_screen/splashscreen.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialBinding: BindingsBuilder(() {
        Get.lazyPut(() => LocationController());
      }),
      home:Location1(),
    );
  }
}