import 'package:flutter/material.dart';
import 'package:mechalink/Constant/colors.dart';

class ThreeDots extends StatefulWidget {
  const ThreeDots({super.key});

  @override
  State<ThreeDots> createState() => _ThreeDotsState();
}

class _ThreeDotsState extends State<ThreeDots> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.screencolor ,
      appBar: AppBar(title: Text('Profile',style: TextStyle(color: AppColors.black,fontSize: 16,fontWeight: FontWeight.w600),),),
   body: Column(
     children: [

     ],
   ),
    );
  }
}
