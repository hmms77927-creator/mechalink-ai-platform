import 'package:flutter/material.dart';
import 'package:mechalink/Constant/colors.dart';
import 'package:mechalink/View/Widgets/App_Card/app_card.dart';
import 'package:mechalink/View/Widgets/App_Container/app_container.dart';

class Area extends StatefulWidget {
  const Area({super.key});

  @override
  State<Area> createState() => _AreaState();
}

class _AreaState extends State<Area> {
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
                child: Customcontainer(text: 'Automotive Specialties')),
            MechanicCard(text: 'Engine Specialist'),
            MechanicCard(text: 'Brake Technician'),
            MechanicCard(text: 'Tire and Wheel Specilist'),
            MechanicCard(text: 'HVAC Technician'),
            MechanicCard(text: 'All around'),
          ],
        ),
      ),
    );
  }
}
