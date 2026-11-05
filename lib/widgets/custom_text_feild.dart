import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskat/Core/constants/colors.dart';

class CustomTextFeild extends StatelessWidget {
  const CustomTextFeild({
    super.key,
    this.label,
    this.preffix,
    this.suffix,
    this.hint,
    this.validator,
    required this.controller, this.maxLines, this.readOnly,
  });
  final String? hint;
  final String? label;
  final Widget? preffix;
  final Widget? suffix;
  final int? maxLines;
  final String? Function(String?)? validator;
  final TextEditingController controller;
  final bool? readOnly;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLines,
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        prefix: preffix,
        suffix: suffix,
        labelText: label,
        hintText: hint,
        labelStyle: TextStyle(
          fontSize: 12.sp,
          color: Appcolor.greyColor,
          fontWeight: FontWeight.w700,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: Appcolor.primaryColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: Appcolor.primaryColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: const Color.fromRGBO(255, 17, 0, 1)),
        ),
      ),
    );
  }
}
