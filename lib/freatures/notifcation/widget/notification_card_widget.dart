import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationCardWidget extends StatelessWidget {
  final Color color;
  final Widget icon;
  final String title;
  final String subtitle;
  const NotificationCardWidget({
    super.key,
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.screen16,
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.textWhite,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(width: 2.w),
        ),
        child: Padding(
          padding: AppPadding.screen16,
          child: Row(
            children: [
              CircleAvatar(backgroundColor: color, child: icon),
              Column(
                children: [
                  TextWidget(
                    text: title,
                    color: AppColor.textBlack,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  TextWidget(
                    text: subtitle,
                    color: AppColor.primary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
