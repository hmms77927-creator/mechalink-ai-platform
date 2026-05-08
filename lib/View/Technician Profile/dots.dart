import 'package:flutter/material.dart';
import 'package:mechalink/Constant/colors.dart';
import 'package:mechalink/Constant/images.dart';
import 'package:mechalink/View/Widgets/App_Card/app_card.dart';
import 'package:mechalink/View/Widgets/App_Container/app_container.dart';

class Dots extends StatefulWidget {
  const Dots({super.key});

  @override
  State<Dots> createState() => _DotsState();
}

class _DotsState extends State<Dots> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screencolor,
      body: SafeArea(child:Column(
        children: [
          Container(
            child: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(AppImages.profile),
            ),
          ),
          Customcontainer(text: 'Juan Dela Cruz'),
Dotcard(text: 'My Profile', icon:Icons.person),
Dotcard(text: 'Massage', icon:Icons.comment),
Dotcard(text: 'Edit Profile', icon:Icons.calendar_today),
Dotcard(text: 'Contact Us', icon:Icons.email),
Dotcard(text: 'Settings', icon:Icons.settings),
Dotcard(text: 'Helps & FAQs', icon:Icons.help_center_outlined),
Dotcard(text: 'Sign Out', icon:Icons.logout),

        ],
      )),
    );
  }
}
