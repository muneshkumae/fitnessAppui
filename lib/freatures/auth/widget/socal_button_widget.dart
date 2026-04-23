import 'package:fitness/core/constant/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SocalButtonWidget extends StatelessWidget {
  final Widget imagePath;
  final VoidCallback onPressed;
  final Color? color;

  const SocalButtonWidget({
    super.key,
    required this.imagePath,
    required this.onPressed,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34.w,
      height: 34.h,
      decoration: BoxDecoration(
        color: AppColor.textWhite,
        borderRadius: BorderRadius.circular(13.r),
      ),
      child: IconButton(onPressed: onPressed, icon: imagePath),
    );
  }
}
