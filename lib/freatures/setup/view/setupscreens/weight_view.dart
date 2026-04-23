import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/setup/view/setupscreens/goal_view.dart';
import 'package:fitness/freatures/setup/widget/age_scrole_widget.dart';
import 'package:fitness/freatures/setup/widget/unit_tab_widget.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WeightView extends StatefulWidget {
  const WeightView({super.key});

  @override
  State<WeightView> createState() => _WeightViewState();
}

class _WeightViewState extends State<WeightView> {
  int selectedWeight = 75;
  bool isKg = true;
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
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 20.h),
            TextWidget(
              text: AppText.whatIsYourWeight,
              color: AppColor.textWhite,
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: 16.h),
            TextWidget(
              text: AppText.weightSubtitle,
              color: AppColor.textWhite,
              fontSize: 12.sp,
              fontWeight: FontWeight.w300,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40.h),
            Container(
              width: double.infinity,
              height: 48.h,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColor.secondary, width: 1.5),
              ),
              child: Row(
                children: [
                  UnitTabWidget(
                    label: AppText.kg,
                    isSelected: isKg,
                    onTap: () => setState(() => isKg = true),
                  ),
                  UnitTabWidget(
                    label: AppText.lb,
                    isSelected: !isKg,
                    onTap: () => setState(() => isKg = false),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // Horizontal Number Picker
            AgeScroleWidget(
              initialValue: selectedWeight,
              minValue: 30,
              maxValue: 200,
              onChanged: (value) => setState(() => selectedWeight = value),
            ),
            SizedBox(height: 16.h),

            Icon(Icons.arrow_drop_up, color: AppColor.secondary, size: 32.sp),
            SizedBox(height: 8.h),

            // Selected weight display
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                TextWidget(
                  text: '$selectedWeight',
                  color: AppColor.textWhite,
                  fontSize: 64.sp,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(width: 4.w),
                Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: TextWidget(
                    text: isKg ? 'Kg' : 'Lb',
                    color: AppColor.textWhite,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            ElevatedButtonWidget(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => GoalView()),
                );
              },
              text: AppText.continu,
              backgroundColor: AppColor.button.withOpacity(0.09),
              textColor: AppColor.textWhite,
            ),
          ],
        ),
      ),
    );
  }
}
