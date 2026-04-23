import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/profile/widget/categiry_tab_widget.dart';
import 'package:fitness/socaialwidgets/faverate_contenar_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:fitness/socaialwidgets/video_contener_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FaverateView extends StatefulWidget {
  const FaverateView({super.key});

  @override
  State<FaverateView> createState() => _FaverateViewState();
}

class _FaverateViewState extends State<FaverateView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_left, color: AppColor.secondary, size: 20.sp),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: TextWidget(
          text: AppText.favorite,

          color: AppColor.primary,
          fontWeight: FontWeight.w700,
          fontSize: 20.sp,
        ),
        centerTitle: false,
      ),
      backgroundColor: AppColor.background,
      body: Padding(
        padding: EdgeInsets.all(AppPadding.p16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 FILTER ROW
            Row(
              children: [
                TextWidget(
                  text: AppText.shortby,
                  fontSize: 12.sp,
                  color: AppColor.secondary,
                  fontWeight: FontWeight.w300,
                ),
                SizedBox(width: 10.w),

                CategiryTabWidget(title: AppText.seeAll, isActive: true),
                SizedBox(width: 8.w),
                CategiryTabWidget(title: AppText.video, isActive: false),
                SizedBox(width: 8.w),
                CategiryTabWidget(title: AppText.artical, isActive: false),
              ],
            ),
            SizedBox(height: 15.h),

            /// LIST
            Expanded(
              child: ListView(
                children: [
                  FaverateContenarWidget(
                    title: AppText.boostenergyandvitality,
                    subtitle: AppText.incorporatingphysical,
                    imagePath: 'assets/images/workout1.png',
                  ),
                  SizedBox(height: 20.h),
                  VideoContenerWidget(
                    title: AppText.upperbody,
                    duration: AppText.minutes12,
                    imagePath: 'assets/images/workout1.png',
                    exercises: AppText.exercises5,
                    kal: AppText.kal120,
                  ),
                  FaverateContenarWidget(
                    title: AppText.boostenergyandvitality,
                    subtitle: AppText.incorporatingphysical,
                    imagePath: 'assets/images/workout1.png',
                  ),
                  SizedBox(height: 20.h),
                  VideoContenerWidget(
                    title: AppText.upperbody,
                    duration: AppText.minutes12,
                    imagePath: 'assets/images/workout1.png',
                    exercises: AppText.exercises5,
                    kal: AppText.kal120,
                  ),
                  FaverateContenarWidget(
                    title: AppText.boostenergyandvitality,
                    subtitle: AppText.incorporatingphysical,
                    imagePath: 'assets/images/workout1.png',
                  ),
                  SizedBox(height: 20.h),
                  VideoContenerWidget(
                    title: AppText.upperbody,
                    duration: AppText.minutes12,
                    imagePath: 'assets/images/workout1.png',
                    exercises: AppText.exercises5,
                    kal: AppText.kal120,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
