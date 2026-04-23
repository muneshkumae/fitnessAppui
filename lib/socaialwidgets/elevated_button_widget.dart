import 'dart:ui';

import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ElevatedButtonWidget extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final double? height;
  final double? width;
  final double? fontSize;
  final double? borderRadius;
  final Color? foregroundColor;

  const ElevatedButtonWidget({
    super.key,
    required this.onPressed,
    required this.text,
    required this.backgroundColor,
    this.foregroundColor,
    required this.textColor,
    this.height,
    this.width,
    this.fontSize,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 44.h,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30.r),

        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: backgroundColor,
              foregroundColor: foregroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? 100.r),
              ),
              elevation: 0,
            ),
            child: TextWidget(
              text: text,
              color: textColor,
              fontSize: fontSize ?? 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
