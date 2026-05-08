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