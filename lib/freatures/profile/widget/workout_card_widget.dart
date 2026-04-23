import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WorkoutCardWidget extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String image;
  final String? duration;
  final String? calories;
  final String? exercises;
  final bool isDetailed;

  const WorkoutCardWidget({
    super.key,
    required this.title,
    required this.image,
    this.subtitle,
    this.duration,
    this.calories,
    this.exercises,
    this.isDetailed = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppPadding.p8),
      padding: EdgeInsets.all(AppPadding.p12),
      decoration: BoxDecoration(
        color: AppColor.textWhite,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  text: title,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColor.textBlack,
                ),

                SizedBox(height: 6.h),

                if (isDetailed && subtitle != null)
                  TextWidget(
                    text: subtitle!,
                    fontSize: 13.sp,
                    color: AppColor.textBlack,
                    fontWeight: FontWeight.w300,
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (duration != null)
                        TextWidget(
                          text: "⏱ $duration",
                          fontSize: 12.sp,
                          color: AppColor.textBlack,
                        ),
                      if (calories != null)
                        TextWidget(
                          text: "🔥 $calories",
                          fontSize: 12.sp,
                          color: AppColor.textBlack,
                        ),
                      if (exercises != null)
                        TextWidget(
                          text: "🏋 $exercises",
                          fontSize: 12.sp,
                          color: AppColor.textBlack,
                        ),
                    ],
                  ),
              ],
            ),
          ),

          SizedBox(width: 10.w),

          /// RIGHT SIDE IMAGE
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: Image.asset(
                  image, // use network if needed
                  height: 90.h,
                  width: 110.w,
                  fit: BoxFit.cover,
                ),
              ),

              /// Play Icon
              Positioned.fill(
                child: Align(
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.play_circle_fill,
                    color: Colors.white,
                    size: 28.sp,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
