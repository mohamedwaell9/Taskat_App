import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskat/Core/constants/colors.dart';

class main_button extends StatelessWidget {
  const main_button({super.key, required this.title, required this.width, required this.onPress,});
  final String title;
  final double width;
  final void Function() onPress;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: 67.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Appcolor.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(15.r),
          ),
        ),
        onPressed: onPress,
        child: Text(
          title,
          style: TextStyle(color: Appcolor.wite, fontSize: 20.sp),
        ),
      ),
    );
  }
}
