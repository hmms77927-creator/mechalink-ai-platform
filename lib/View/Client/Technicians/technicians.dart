import 'package:flutter/material.dart';
import 'package:mechalink/Constant/colors.dart';
import 'package:mechalink/Constant/images.dart';
import 'package:mechalink/View/Widgets/App_Buttons/app_buttons.dart';
import 'package:mechalink/View/Widgets/App_Container/app_container.dart';

class Technicians extends StatefulWidget {
  const Technicians({super.key});

  @override
  State<Technicians> createState() => _TechniciansState();
}

class _TechniciansState extends State<Technicians> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.screencolor,
      appBar: AppBar(
        title: Text('Technicians',style: TextStyle(color: AppColors.black,fontSize: 22,fontWeight: FontWeight.w700),),
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back,color: AppColors.black,)),
      ),
      body:Column(
        children: [
          Container(
            child: CircleAvatar(
              radius: 70,
              backgroundImage: AssetImage(AppImages.profile),
            ),
          ),
          Customcontainer(text: 'Juan Dela Cruz'),
Row(
  children: [
    Customicontextbutton(text: 'Reviews', icon: Icons.star, onPressed:(){},color:AppColors.blue, colors:AppColors.blue, colo:AppColors.white),
    Customicontextbutton(text: 'Massages', icon: Icons.message, onPressed:(){},color:AppColors.blue, colors:AppColors.blue, colo:AppColors.white),

  ],
)
        ],
      ) ,
    );
  }
}
