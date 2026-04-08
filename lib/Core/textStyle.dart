import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppStyles {
  static TextStyle regular({Color? color}) {
    return TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
      fontFamily: 'Poppins',
      color: color ?? Colors.black, 
    );
  }

  static TextStyle title({Color? color}) {
    return TextStyle(
      fontSize: 24.sp,
      fontWeight: FontWeight.bold,
      fontFamily: 'Poppins',
      color: color ?? Colors.black,
    );
  }

  
  static TextStyle medium({Color? color}) {
    return TextStyle(
      fontSize: 20.sp,
      fontWeight: FontWeight.w500,
      fontFamily: 'Poppins',
      color: color ?? Colors.black,
    );
  }

  static TextStyle semi({Color? color}) {
    return TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w600,
      fontFamily: 'Poppins',
      color: color ?? Colors.black,
    );
  }
}