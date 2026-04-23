import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FitnessCard extends StatefulWidget {
  final String imagePath;
  final String title;

  const FitnessCard({super.key, required this.imagePath, required this.title});

  @override
  State<FitnessCard> createState() => _FitnessCardState();
}

class _FitnessCardState extends State<FitnessCard> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: AppPadding.small8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  widget.imagePath,
                  height: 134.h,
                  width: 157.w,
                  fit: BoxFit.cover,
                ),
              ),

              /// Star Icon (Top Right)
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
                    padding: AppPadding.screen16,
                    decoration: BoxDecoration(shape: BoxShape.circle),
                    child: Image.asset(
                      'assets/images/fevrate.png',
                      color:
                          isFavorite ? AppColor.secondary : AppColor.textWhite,
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 8.h),

          /// Title
          TextWidget(
            text: widget.title,
            color: AppColor.textWhite,
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
          ),
        ],
      ),
    );
  }
}
