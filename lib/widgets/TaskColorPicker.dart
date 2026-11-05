import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskat/Core/constants/colors.dart';

class TaskColorPicker extends StatelessWidget {
  final int selectedColor;
  final Function(int) onColorSelected; // "Callback" to send data back

  const TaskColorPicker({
    super.key,
    required this.selectedColor,
    required this.onColorSelected,
  });

  @override
  Widget build(BuildContext context) {
    // List of colors from your Appcolor class
    final List<Color> colors = [
      Appcolor.primaryColor,
      Appcolor.orangeColor,
      Appcolor.pinkColor
    ];

    return Row(
      children: List.generate(colors.length, (index) {
        return Padding(
          padding: EdgeInsets.only(right: 10.w),
          child: GestureDetector(
            onTap: () => onColorSelected(index), // Trigger the callback
            child: CircleAvatar(
              backgroundColor: colors[index],
              child: selectedColor == index
                  ? const Icon(Icons.check, color: Colors.white)
                  : null,
            ),
          ),
        );
      }),
    );
  }
}