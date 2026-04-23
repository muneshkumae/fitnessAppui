import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeHaderWidget extends StatelessWidget {
  final VoidCallback notifcation;
  final VoidCallback profile;
  final VoidCallback serach;

  const HomeHaderWidget({
    super.key,
    required this.notifcation,
    required this.profile,
    required this.serach,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget(
              text: AppText.hiMadison,
              color: AppColor.primary,
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: 4.h),
            TextWidget(
              text: AppText.subTitle,
              color: AppColor.textWhite,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
        Row(
          children: [
            IconButton(
              icon: Icon(Icons.search, color: AppColor.primary),
              onPressed: serach,
            ),
            IconButton(
              icon: Icon(Icons.notifications, color: AppColor.primary),
              onPressed: notifcation,
            ),
            IconButton(
              icon: Icon(Icons.person, color: AppColor.primary),
              onPressed: profile,
            ),
          ],
        ),
      ],
    );
  }
}
