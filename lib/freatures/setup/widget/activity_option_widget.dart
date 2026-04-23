import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActivityOptionWidget extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const ActivityOptionWidget({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 8.h, right: 12.w, left: 12.w, bottom: 6.h),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.only(bottom: 20.h),
          height: 55.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColor.secondary : AppColor.textWhite,
            borderRadius: BorderRadius.circular(30.r),
          ),
          child: TextWidget(
            text: title,

            color: isSelected ? AppColor.textBlack : AppColor.primary,
            fontWeight: FontWeight.w500,
            fontSize: 24.sp,
          ),
        ),
      ),
    );
  }
}
