import 'package:flutter/material.dart';
import 'package:mechalink/Constant/colors.dart';
import 'package:mechalink/Constant/images.dart';
import 'package:mechalink/View/Widgets/App_Buttons/app_buttons.dart';
import 'package:mechalink/View/Widgets/App_Card/app_card.dart';
import 'package:mechalink/View/Widgets/App_Container/app_container.dart';

class IntroSignin extends StatefulWidget {
  const IntroSignin({super.key});

  @override
  State<IntroSignin> createState() => _IntroSigninState();
}

class _IntroSigninState extends State<IntroSignin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screencolor ,
      body: SafeArea(child: Column(
        children: [
HeaderContainer(text: 'Become a Technician'),
SubheaderContainer(text: 'Requirements to Join us'),
SubContainer(text: 'It is very important that we select the best technicians to join our app!'),
          SubContainer(text: 'Applicants are expected to meet the following requirements:'),
          Row(
            children: [
              CustomCard(text: '18 years and above with\n a valid ID', image: AppSvg.icon1,),
              CustomCard(text: 'has a smartphone', image: AppSvg.icon2,),
            ],
          ),
          Row(
            children: [
              CustomCard(text: 'High School Graduate or\n completion of relevant\n vocational/trade course', image: AppSvg.icon3,),
              CustomCard(text: 'One (1) year of relevant\n experience', image: AppSvg.icon4,),
            ],
          ),
          CustomButton(text: 'Get started as a technician', onPressed: (){}),
        ],
      )),
    );
  }
}



