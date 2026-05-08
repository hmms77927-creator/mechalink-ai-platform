import 'package:flutter/material.dart';
import 'package:mechalink/Constant/colors.dart';
import 'package:mechalink/Constant/images.dart';
import 'package:mechalink/View/Widgets/App_Buttons/app_buttons.dart';

class Clientortechnician extends StatefulWidget {
  const Clientortechnician({super.key});

  @override
  State<Clientortechnician> createState() => _ClientortechnicianState();
}

class _ClientortechnicianState extends State<Clientortechnician> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Column(
          children: [
            Center(
              child: Container(
                width: 214,
                height: 214,
                child: Image.asset(AppImages.logo,fit: BoxFit.cover,),
              ),
            ),
CustomButton(text: 'SIGN IN AS a TECHNICIAN', onPressed: (){}),
CustomButton(text: 'SIGN IN AS a CLIENT', onPressed: (){}),

          ],
        ),
      ),
    );
  }
}
