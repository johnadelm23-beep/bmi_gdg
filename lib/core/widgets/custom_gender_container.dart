import 'package:flutter/material.dart';

class CustomGenderContainer extends StatelessWidget {
  const CustomGenderContainer({super.key, required this.text, required this.icon, required this.onTap, required this.color});
  final String text;
  final IconData icon;
    final Color color;

  final void Function() onTap ;
   @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        // width: 155,
        // height: 180,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: color,
        ),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Icon(icon, size: 125, color: Colors.white),
            Text(
              text,
              style: TextStyle(fontSize: 25, color: Color(0xff8B8C9E)),
            ),
          ],
        ),
      ),
    );
  }
}
