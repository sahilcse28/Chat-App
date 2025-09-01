import 'package:flutter/material.dart';

class Circle extends StatelessWidget {
  final double size;
  const Circle({super.key,required this.size});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size,
      // child: ImageIcon(AssetImage("assets/images/pexels-photo-3385234.webp")),
    );
  }
}
