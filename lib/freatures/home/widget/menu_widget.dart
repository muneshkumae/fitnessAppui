import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MenuWidget extends StatelessWidget {
  final String title;
  final Widget icon;
  final Color color;
  const MenuWidget({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: AppPadding.screen16,
          decoration: BoxDecoration(
            color: AppColor.background,
            borderRadius: BorderRadius.circular(14.r),
          ),
          child: icon,
        ),
        SizedBox(height: 6.h),
        TextWidget(
          text: title,
          color: color,
          fontSize: 12.sp,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
