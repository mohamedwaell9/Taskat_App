import 'package:flutter/material.dart';

class color_circle extends StatelessWidget {
  const color_circle({
    super.key, required this.color,
  });
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(90),
        border: Border.all(
          width: 20,
          color: color
        ),
      ),
      
      child: Icon(Icons.check),
    );
  }
}
