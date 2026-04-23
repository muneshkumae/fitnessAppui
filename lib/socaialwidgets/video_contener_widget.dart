import 'package:fitness/core/constant/app_padding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';

class VideoContenerWidget extends StatefulWidget {
  final String title;
  final String duration;
  final String imagePath;
  final VoidCallback? onTap;
  final VoidCallback? onPlayTap;
  final String exercises;
  final String kal;

  const VideoContenerWidget({
    super.key,
    required this.title,
    required this.duration,
    required this.imagePath,
    required this.exercises,
    required this.kal,

    this.onTap,
    this.onPlayTap,
  });

  @override
  State<VideoContenerWidget> createState() => _VideoContenerWidgetState();
}

class _VideoContenerWidgetState extends State<VideoContenerWidget> {
  bool isFavorite = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.textWhite,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(width: 2.w),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(
                    text: widget.title,
                    color: AppColor.textBlack,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),

                  SizedBox(height: 4.h),

                  Row(
                    children: [
                      Image.asset(
                        'assets/images/fire.png',
                        color: AppColor.textBlack,
                      ),
                      SizedBox(width: 5.sp),
                      TextWidget(
                        text: widget.duration,
                        color: AppColor.textBlack,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w300,
                      ),
                      SizedBox(width: 5.w),
                      Image.asset(
                        'assets/images/fire.png',
                        color: AppColor.textBlack,
                      ),

                      TextWidget(
                        text: widget.kal,
                        color: AppColor.textBlack,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w300,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/fire.png',
                        color: AppColor.textBlack,
                      ),

                      SizedBox(width: 5.sp),
                      TextWidget(
                        text: widget.exercises,
                        color: AppColor.textBlack,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w300,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// IMAGE + PLAY BUTTON
            Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.asset(
                    widget.imagePath,
                    height: 125.h,
                    width: 157.w,
                    fit: BoxFit.cover,
                  ),
                ),

                /// ▶ Play Button (CENTER)
                GestureDetector(
                  onTap: widget.onPlayTap,
                  child: Container(
                    child: Icon(
                      Icons.play_circle_fill,
                      size: 40.sp,
                      color: AppColor.primary,
                    ),
                  ),
                ),
                Positioned(
                  top: 8.h,
                  right: 8.w,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isFavorite = !isFavorite;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.star,
                        size: 18.sp,
                        color:
                            isFavorite
                                ? AppColor.secondary
                                : AppColor.textWhite,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
