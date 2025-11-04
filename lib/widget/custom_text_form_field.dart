import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.nameController,
    this.isPassword = false,
    required this.hintText,
    required this.icon, this.validator,
  });

  const CustomTextFormField.password({
    super.key,
    required this.nameController,
    this.isPassword = true,
    required this.hintText,
    required this.icon, this.validator,
  });

  final TextEditingController nameController;
  final String hintText;
  final bool isPassword;
  final IconData icon;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: nameController,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hintText,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        prefixIcon: Icon(icon, color: Color(0xff21243D)),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xff21243D)),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      validator: validator,
    );
  }
}
