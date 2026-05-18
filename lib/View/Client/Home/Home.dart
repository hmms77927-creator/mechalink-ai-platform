import 'package:flutter/material.dart';
import 'package:mechalink/Constant/colors.dart';
import 'package:mechalink/Constant/images.dart';
import 'package:mechalink/View/Widgets/App_Container/app_container.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screencolor ,
      body: SafeArea(
        child: Column(
          children: [
            Topcontainer(text: 'Lahore', onPressed:(){}, onTap: (){}),
            Align(
                alignment: Alignment.topLeft,
                child: Customcontainer(text: 'Features')),
GestureDetector(
  onTap: (){},
  child: Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      border: Border.all(width: 1,color: AppColors.black)
    ),
    child: Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        children: [
      Container(
      child: Image.asset(AppImages.home1,fit: BoxFit.cover,),
      ),
          Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: Container(
              child: Text('Car Maintenance',style: TextStyle(color: AppColors.black,fontSize: 17,fontWeight: FontWeight.w600),),
            ),
          )
        ],
      ),
    ),
  ),
)
          ],
        ),
      ),
    );
  }
}
