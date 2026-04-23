import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContenarWidget extends StatelessWidget {
  const ContenarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 323.w,
      height: 60.h,
      decoration: BoxDecoration(
        color: AppColor.primarydark,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: [
              TextWidget(
                text: AppText.weightValue,
                color: AppColor.textWhite,
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
              ),
              TextWidget(
                text: AppText.weight,
                color: AppColor.textWhite,
                fontSize: 15.sp,
                fontWeight: FontWeight.w300,
              ),
            ],
          ),
          Divider(thickness: 1, height: 41.h, color: AppColor.textWhite),

          Column(
            children: [
              TextWidget(
                text: AppText.ageValue,
                color: AppColor.textWhite,
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
              ),
              TextWidget(
                text: AppText.age,
                color: AppColor.textWhite,
                fontSize: 15.sp,
                fontWeight: FontWeight.w300,
              ),
            ],
          ),
          Divider(thickness: 1, height: 41.h, color: AppColor.textWhite),
          Column(
            children: [
              TextWidget(
                text: AppText.heightValue,
                color: AppColor.textWhite,
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
              ),
              TextWidget(
                text: AppText.height,
                color: AppColor.textWhite,
                fontSize: 15.sp,
                fontWeight: FontWeight.w300,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
