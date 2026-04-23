import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategiryTabWidget extends StatelessWidget {
  final String title;
  final bool isActive;
  const CategiryTabWidget({
    super.key,
    required this.title,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: isActive ? AppColor.secondary : AppColor.textWhite,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: TextWidget(
        text: title,

        fontSize: 12.sp,
        color: isActive ? AppColor.textBlack : AppColor.primary,
      ),
    );
  }
}
