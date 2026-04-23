import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/setup/view/setupscreens/activity_lavel_view.dart';
import 'package:fitness/freatures/setup/widget/goal_option_widget.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GoalView extends StatefulWidget {
  const GoalView({super.key});

  @override
  State<GoalView> createState() => _GoalViewState();
}

class _GoalViewState extends State<GoalView> {
  int selectedIndex = -1;
  void select(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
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
      body: Column(
        children: [
          SizedBox(height: 20.h),
          TextWidget(
            text: AppText.whatIsYourGoal,
            color: AppColor.textWhite,
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
          ),
          SizedBox(height: 16.h),
          TextWidget(
            text: AppText.goalSubtitle,
            color: AppColor.textWhite,
            fontSize: 12.sp,
            fontWeight: FontWeight.w300,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 40.h),
          Container(
            color: AppColor.primary,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 16.w, horizontal: 24.w),
              child: Column(
                children: [
                  GoalOptionWidget(
                    title: AppText.loseWeight,
                    isSelected: selectedIndex == 0,
                    onTap: () => select(0),
                  ),

                  GoalOptionWidget(
                    title: AppText.gainWeight,
                    isSelected: selectedIndex == 1,
                    onTap: () => select(1),
                  ),

                  GoalOptionWidget(
                    title: AppText.muscleMassGain,
                    isSelected: selectedIndex == 2,
                    onTap: () => select(2),
                  ),

                  GoalOptionWidget(
                    title: AppText.shapeBody,
                    isSelected: selectedIndex == 3,
                    onTap: () => select(3),
                  ),

                  GoalOptionWidget(
                    title: AppText.others,
                    isSelected: selectedIndex == 4,
                    onTap: () => select(4),
                  ),
                ],
              ),
            ),
          ),
          Spacer(),
          ElevatedButtonWidget(
            width: 178.w,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ActivityLavelView()),
              );
            },
            text: AppText.continu,
            backgroundColor: AppColor.button,
            textColor: AppColor.textWhite,
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }
}
