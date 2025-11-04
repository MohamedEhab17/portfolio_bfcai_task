import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.text,
    this.onPressed,
    this.buttonWidth = 200,
  });
  const CustomElevatedButton.password({
    super.key,
    required this.text,
    this.onPressed,
    this.buttonWidth = 200,
  });
  final String text;
  final void Function()? onPressed;
  final double buttonWidth;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xffFF6464),
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        minimumSize: Size(buttonWidth, 57),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Heebo',
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
      ),
    );
  }
}
