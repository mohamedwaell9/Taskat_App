import 'package:flutter/material.dart';
import 'package:taskat/Core/constants/colors.dart';

class CustomPickerField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final VoidCallback onTap;
  final FormFieldValidator? validator;

  const CustomPickerField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    required this.onTap,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      readOnly: true,
      controller: controller,
      onTap: onTap,
      decoration: InputDecoration(
        hintText: hint,
        suffixIcon: Icon(icon, color: Appcolor.primaryColor),
      ),
    );
  }
}
