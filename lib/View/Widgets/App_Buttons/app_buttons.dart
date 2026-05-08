import 'package:mechalink/Constant/colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CustomButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor:AppColors.blue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)
          )
        ),
        onPressed: onPressed, label:Text(text,style: TextStyle(color: AppColors.white,fontSize: 16),),icon: Icon(Icons.arrow_forward,color: AppColors.white,),);
  }
}


// Text1Button
class Textbuttons extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const Textbuttons({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(onPressed: onPressed, child:Text(text,style: TextStyle(color: AppColors.black,fontSize: 14),));
  }
}

// Customicontextbutton
class Customicontextbutton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;
  final Color color;
  final Color colors;
  final Color colo;
  const Customicontextbutton({super.key, required this.text, required this.icon, required this.onPressed, required this.color, required this.colors, required this.colo});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
        style: TextButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(12),
            side: BorderSide(color: colors, width: 1),
          )
        ),
        onPressed: onPressed, label:Text(text,style: TextStyle(color: colo,fontSize: 13,),),icon: Icon(icon),);
  }
}
