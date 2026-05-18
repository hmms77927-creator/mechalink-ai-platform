import 'package:flutter/material.dart';
import 'package:mechalink/Constant/colors.dart';
import 'package:mechalink/Constant/images.dart';
import 'package:mechalink/View/Widgets/App_Card/app_card.dart';
import 'package:mechalink/View/Widgets/App_Container/app_container.dart';

class ClientProfile extends StatefulWidget {
  const ClientProfile({super.key});

  @override
  State<ClientProfile> createState() => _ClientProfileState();
}

class _ClientProfileState extends State<ClientProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screencolor,
      appBar: AppBar(actions: [
        IconButton(onPressed: (){}, icon: Icon(Icons.more_horiz)),
      ],),
      body: Column(
        children: [
          Container(
            child: CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage(AppImages.profile),
            ),
          ),
          Customcontainer(text: 'Maria Fee'),
          Userprofilecard(icon: Icons.location_on, text: 'Blk 7 Halang San Francisco, Laguna',),
          Userprofilecard(icon: Icons.phone_android, text: '03324522609',),
          Userprofilecard(icon: Icons.car_repair, text: 'SUV',),

        ],
      ),
    );
  }
}
