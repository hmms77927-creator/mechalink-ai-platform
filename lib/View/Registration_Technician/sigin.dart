import 'package:flutter/material.dart';
import 'package:mechalink/Constant/colors.dart';
import 'package:mechalink/View/Widgets/App_Container/app_container.dart';
import 'package:mechalink/View/Widgets/App_TextField/app_textfield.dart';
import 'package:mechalink/View/Widgets/App_Buttons/app_buttons.dart';



import '../../Constant/images.dart';
class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  TextEditingController emailcontroller =TextEditingController();
  TextEditingController passwordcontroller =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screencolor ,
      body: SafeArea(child: Column(
        children: [
          Center(
            child: Container(
              width: 214,
              height: 214,
              child: Image.asset(AppImages.logo,fit: BoxFit.cover,),
            ),
          ),
          Customcontainer(text: 'Sign in'),
CustomTextfield(controller:emailcontroller , text:'abc@email.com', icons:Icons.email),
CustomTextfield(controller:passwordcontroller , text:'Your password', icons:Icons.lock),

          Textbuttons(text:'Forgot Password?', onPressed:(){}),
          CustomButton(text: 'Sign in', onPressed:(){}),
        ],
      ),
      ),

    );
  }
}
