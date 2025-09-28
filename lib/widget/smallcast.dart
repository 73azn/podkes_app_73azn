import 'package:flutter/material.dart';


/*
this widget for the library views 
 */

class SmallCast extends StatelessWidget {
  final ColorFiltered image;
  final String title;
  final Color color;
  const SmallCast(this.image, this.title, this.color, {super.key});




  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          child: image,
        ),
        Container(width: 150, child: Text(title)),
      ],
    );
  }
}
