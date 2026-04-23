import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/setup/view/setupscreens/weight_view.dart';
import 'package:fitness/freatures/setup/widget/age_scrole_widget.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AgeView extends StatefulWidget {
  const AgeView({super.key});

  @override
  State<AgeView> createState() => _AgeViewState();
}

class _AgeViewState extends State<AgeView> {
  int selectedAge = 28;
  late final FixedExtentScrollController scrollController;
  void initState() {
    super.initState();
    scrollController = FixedExtentScrollController(
      initialItem: selectedAge - 1,
    );
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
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
            text: AppText.howOldAreYou,
            color: AppColor.textWhite,
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
          ),
          SizedBox(height: 16.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: TextWidget(
              text: AppText.ageSubtitle,
              color: AppColor.textWhite,
              fontSize: 12.sp,
              fontWeight: FontWeight.w300,
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 40.h),
          TextWidget(
            text: '$selectedAge',
            color: AppColor.textWhite,
            fontSize: 64.sp,
            fontWeight: FontWeight.w700,
          ),
          Icon(Icons.arrow_drop_up, color: AppColor.secondary, size: 32.sp),
          SizedBox(height: 16.h),
          Container(
            color: AppColor.primary,
            child: AgeScroleWidget(
              initialValue: 28,
              maxValue: 100,
              minValue: 18,
              onChanged: (value) {
                setState(() => selectedAge = value);
              },
            ),
          ),
          Spacer(),
          ElevatedButtonWidget(
            width: 178.w,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => WeightView()),
              );
            },
            text: AppText.continu,
            backgroundColor: AppColor.button,
            textColor: AppColor.textWhite,
          ),
          SizedBox(height: 40.h),
        ],
      ),
    );
  }
}
