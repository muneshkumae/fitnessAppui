import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExerciseCardWidget extends StatelessWidget {
  final String title;
  final String image;
  final String duration;
  final String exercises;
  final bool isFavorite;

  const ExerciseCardWidget({
    super.key,
    required this.title,
    required this.image,
    required this.duration,
    required this.exercises,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 157.w,
      height: 138.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          /// 🔹 Dark Gradient Overlay
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColor.button],
              ),
            ),
          ),

          Positioned(
            top: 8,
            right: 8,
            child: Icon(
              Icons.star,
              color: isFavorite ? Colors.limeAccent : Colors.white,
              size: 18.sp,
            ),
          ),

          /// ▶ Play Button
          Positioned(
            right: 8,
            bottom: 50,
            child: Container(
              padding: AppPadding.small8,
              decoration: BoxDecoration(
                color: AppColor.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.play_arrow,
                color: AppColor.textWhite,
                size: 18.sp,
              ),
            ),
          ),

          Positioned(
            left: 10,
            right: 10,
            bottom: 8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  text: title,

                  color: AppColor.secondary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),

                SizedBox(height: 4.h),

                Row(
                  children: [
                    Image.asset('assets/images/fire.png'),
                    TextWidget(
                      text: duration,
                      color: AppColor.textWhite,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w300,
                    ),

                    Image.asset('assets/images/fire.png'),
                    TextWidget(
                      text: exercises,
                      color: AppColor.textWhite,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w300,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
