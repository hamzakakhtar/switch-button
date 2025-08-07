import 'package:flutter/material.dart';

class SmartThings extends StatelessWidget {
  Color color;
  Widget child;
  SmartThings({super.key,required this.color,required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadiusDirectional.circular(10),
        ),
        child: child);
  }
}
