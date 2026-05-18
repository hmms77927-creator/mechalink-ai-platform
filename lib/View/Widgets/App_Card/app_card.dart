import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mechalink/Constant/colors.dart';

class CustomCard extends StatelessWidget {
  final String text;
  final String image;

  const CustomCard({
    super.key,
    required this.text,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Container(
            child: SvgPicture.asset(image),
          ),
          Container(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// Dotcard
class Dotcard extends StatelessWidget {
  final String text;
  final IconData icon;
  const Dotcard({super.key, required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          child: Icon(icon),
        ),
        Container(
          child: Text(text,style: TextStyle(color: AppColors.black),),
        )
      ],
    );
  }
}

// Mechanic card
class MechanicCard extends StatelessWidget {
  final String text;
  const MechanicCard({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        width: 300,
        height: 70,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(width: 1,color: AppColors.black),
        ),
        child: Center(child: Text(text,style: TextStyle(color: AppColors.black,fontSize: 18,fontWeight: FontWeight.w500),)),
      ),
    );
  }
}



// Techniciancard
class TechnicanCard extends StatelessWidget {
  final String image;
  final String text;
  final String title;
  final String subtitle;
  const TechnicanCard({super.key, required this.image, required this.text, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        color: Colors.grey,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                  bottomRight:  Radius.circular(18),
                  bottomLeft:  Radius.circular(18),
                ),
                child: Image.asset(image,fit: BoxFit.cover,width: 218,height: 203,),
              ),
            ),
             Container(
              child: Text(text,style: TextStyle(color: AppColors.black,fontSize: 20),),
            ),
            Container(
              child: Text(title,style: TextStyle(color: AppColors.black,fontSize: 15),),
            ),
            Container(
              child: Text(subtitle,style: TextStyle(color: AppColors.black,fontSize: 12),),
            )
          ],
        ),
      ),
    );
  }
}



// userprofile card
class Userprofilecard extends StatelessWidget {
  final IconData icon;
  final String text;
  const Userprofilecard({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 355,
      height: 90,
      child: Card(
        color: AppColors.white,
        child: Row(
          children: [
            Container(child: Icon(icon),),
            Container(child: Text(text,style: TextStyle(color: AppColors.black,fontSize: 18,fontWeight: FontWeight.w400),),)
          ],
        ),
      ),
    );
  }
}
