import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/setup/view/setupscreens/fill_your_profile.dart';
import 'package:fitness/freatures/setup/widget/activity_option_widget.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActivityLavelView extends StatefulWidget {
  const ActivityLavelView({super.key});

  @override
  State<ActivityLavelView> createState() => _ActivityLavelViewState();
}

class _ActivityLavelViewState extends State<ActivityLavelView> {
  int selectedIndex = -1;

  void select(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_left, color: AppColor.secondary, size: 14.sp),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: TextWidget(
          text: AppText.back,
          color: AppColor.secondary,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
        titleSpacing: -8,
        centerTitle: false,
      ),
      backgroundColor: AppColor.background,
      body: Column(
        children: [
          SizedBox(height: 20.h),
          TextWidget(
            text: AppText.physicalActivityLevel,
            color: AppColor.textWhite,
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
          ),
          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: TextWidget(
              text: AppText.activitySubtitle,
              color: AppColor.textWhite,
              fontSize: 12.sp,
              fontWeight: FontWeight.w300,
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 50.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                ActivityOptionWidget(
                  title: AppText.beginner,
                  isSelected: selectedIndex == 0,
                  onTap: () => select(0),
                ),
                ActivityOptionWidget(
                  title: AppText.intermediate,
                  isSelected: selectedIndex == 1,
                  onTap: () => select(1),
                ),
                ActivityOptionWidget(
                  title: AppText.advance,
                  isSelected: selectedIndex == 2,
                  onTap: () => select(2),
                ),
              ],
            ),
          ),
          Spacer(),
          ElevatedButtonWidget(
            width: 178.w,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FillYourProfile()),
              );
            },
            text: AppText.continu,
            backgroundColor: AppColor.button,
            textColor: AppColor.textWhite,
          ),
          SizedBox(height: 30.h),
        ],
      ),
    );
  }
}
