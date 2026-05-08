import 'package:flutter/material.dart';
import 'package:mechalink/Constant/images.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: Stack(
  children: [
    Container(
      width: double.infinity,
      height: double.infinity,
      child: Image.asset(AppImages.splash,fit: BoxFit.cover,),
    )
  ],
),
    );
  }
}