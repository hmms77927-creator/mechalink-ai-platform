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

// TopContainer
class Topcontainer extends StatelessWidget {
  final String text;
 final VoidCallback onPressed;
 final VoidCallback onTap;
 final TextEditingController? controller;
  const Topcontainer({super.key, required this.text, required this.onPressed, required this.onTap, this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft:Radius.circular(18) ,
            bottomRight: Radius.circular(18) ,
          ),
        color: AppColors.blue,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(onPressed: onPressed, icon:Icon(Icons.menu,color: AppColors.white,)),
              Column(
                children: [
                  Container(
                    child: Text('Current Location',style: TextStyle(color: AppColors.white,fontSize: 16),),
                  ),
                  Container(
                    child: Text(text,style: TextStyle(color: AppColors.white,fontSize: 16),),
                  ),
                ],
              ),
              IconButton(onPressed: onTap, icon:Icon(Icons.notifications_active,color: AppColors.white,)),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top:30.0),
            child: TextField(controller: controller,
              style: TextStyle(color: AppColors.white),
            decoration: InputDecoration(
              border: InputBorder.none,
              hint: Text('| Search',style: TextStyle(color: AppColors.white),),
              prefixIcon: Icon(Icons.search,color: AppColors.white,)
            ),
            ),
          )
        ],
      ),
    );
  }
}

