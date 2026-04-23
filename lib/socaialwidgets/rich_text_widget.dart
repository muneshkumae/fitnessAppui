import 'package:fitness/core/constant/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RichTextWidget extends StatelessWidget {
  final String normalText;
  final String highlightedText;
  final Color normalColor;
  final Color? highlightedColor;
  final FontWeight normalWeight;
  final FontWeight highlightedWeight;
  final double fontSize;

  const RichTextWidget({
    super.key,
    required this.normalText,
    required this.highlightedText,
    this.normalColor = Colors.black,
    this.highlightedColor,
    this.normalWeight = FontWeight.w300,
    this.highlightedWeight = FontWeight.w300,
    this.fontSize = 13,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: fontSize.sp,
          color: AppColor.textWhite,
          fontWeight: normalWeight,
        ),
        children: [
          TextSpan(text: normalText),
          TextSpan(
            text: highlightedText,
            style: TextStyle(
              color: highlightedColor,
              fontWeight: highlightedWeight,
            ),
          ),
        ],
      ),
    );
  }
}
