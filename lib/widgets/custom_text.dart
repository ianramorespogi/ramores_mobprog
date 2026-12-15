import 'package:flutter/material.dart';
 
class CustomText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;
  final FontWeight fontWeight;
  final TextAlign? textAlign;
  final String? fontFamily;
 
  const CustomText({
    super.key,
    required this.text,
    this.fontSize = 14,
    this.color = Colors.black,
    this.fontWeight = FontWeight.normal,
    this.textAlign,
    this.fontFamily,
  });
 
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
        fontFamily: fontFamily,
      ),
    );
  }
}
 
class CustomFont extends CustomText {
  const CustomFont({
    super.key,
    required super.text,
    super.fontSize,
    super.color,
    super.fontWeight,
    super.textAlign,
    super.fontFamily,
  });
}