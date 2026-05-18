import 'package:flutter/material.dart';
import 'package:mechalink/Constant/colors.dart';
import 'package:mechalink/Constant/images.dart';
import 'package:mechalink/View/Widgets/App_Card/app_card.dart';
import 'package:mechalink/View/Widgets/App_Container/app_container.dart';

class TechniciansPerArea extends StatefulWidget {
  const TechniciansPerArea({super.key});

  @override
  State<TechniciansPerArea> createState() => _TechniciansPerAreaState();
}

class _TechniciansPerAreaState extends State<TechniciansPerArea> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(
        child: Column(
          children: [
            Topcontainer(text: 'Lahore', onPressed:(){}, onTap: (){}),
            Align(
                alignment: Alignment.topLeft,
                child: Customcontainer(text: 'Technicians')),
        SizedBox(
          height:350,
          width: 300,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
            TechnicanCard(image: AppImages.profile, text: 'Juan Dala Cruz', title:'Engine Repair Specialist', subtitle:'San Francisco Binan, Laguna'),
            TechnicanCard(image: AppImages.profile, text: 'Juan Dala Cruz', title:'Engine Repair Specialist', subtitle:'San Francisco Binan, Laguna'),
            TechnicanCard(image: AppImages.profile, text: 'Juan Dala Cruz', title:'Engine Repair Specialist', subtitle:'San Francisco Binan, Laguna'),
            ],
          ),
        ),
            Container(
              width: 327,
              height: 128,
              child: Image.asset(AppImages.happypic,fit: BoxFit.cover,),
            )
          ],
        ),
      ),
    );
  }
}
