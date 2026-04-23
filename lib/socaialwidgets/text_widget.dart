import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TextWidget extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color color;
  final TextAlign? textAlign;
  final FontStyle? fontstyle;
  const TextWidget({
    super.key,
    required this.text,
    this.fontSize,
    this.fontWeight,
    required this.color,
    this.textAlign,
    this.fontstyle,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign ?? TextAlign.start,

      style: GoogleFonts.poppins(
        fontSize: fontSize ?? 16,
        fontWeight: fontWeight ?? FontWeight.normal,
        color: color,
        fontStyle: fontstyle,
      ),
    );
  }
}
