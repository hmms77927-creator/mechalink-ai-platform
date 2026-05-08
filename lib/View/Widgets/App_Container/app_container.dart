import 'package:flutter/material.dart';
import 'package:mechalink/Constant/colors.dart';

class Customcontainer extends StatelessWidget {
  final String text;
  const Customcontainer({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(text,style: TextStyle(color:AppColors.black,fontSize: 24 ),),
    );
  }
}



// Heder container
class HeaderContainer extends StatelessWidget {
  final String text;
  const HeaderContainer({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(text,style: TextStyle(color: AppColors.black,fontSize: 32),),
    );
  }
}

// SubHeader Container
class SubheaderContainer extends StatelessWidget {
  final String text;
  const SubheaderContainer({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(text,style: TextStyle(color: AppColors.black,fontSize: 25),),
    );
  }
}


// SubContainer

class SubContainer extends StatelessWidget {
  final String text;
  const SubContainer({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(text,style: TextStyle(color: AppColors.black,fontSize: 9),),
    );
  }
}
