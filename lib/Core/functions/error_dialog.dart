import 'package:flutter/material.dart';
import 'package:taskat/Core/constants/colors.dart';
import 'package:taskat/Core/constants/textStyle.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

errorDialog(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    behavior: SnackBarBehavior.floating,
                    margin: EdgeInsets.all(10.r),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10.r),
                    ),
                    backgroundColor: Appcolor.pinkColor,
                    content: Text(
                      text,
                      style: AppStyles.regular(color: Appcolor.wite),
                    ),
                  ),
                );
}