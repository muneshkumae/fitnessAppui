import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/setup/view/setupscreens/gender_view.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SetUpView extends StatefulWidget {
  const SetUpView({super.key});

  @override
  State<SetUpView> createState() => _SetUpViewState();
}

class _SetUpViewState extends State<SetUpView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: Column(
        children: [
          Container(
            height: 463.h,
            width: 393.w,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/fitness.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Align(
              alignment: Alignment.center,
              child: TextWidget(
                text: AppText.setuptitle,
                color: AppColor.secondary,
                fontSize: 30.sp,
                fontWeight: FontWeight.w500,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          SizedBox(height: 10.h),
          Container(
            decoration: BoxDecoration(
              color: AppColor.primary.withOpacity(0.85),
            ),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w),
                  child: TextWidget(
                    text: AppText.setupsubtitle,
                    textAlign: TextAlign.center,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w300,
                    color: AppColor.textBlack,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          ElevatedButtonWidget(
            width: 178.w,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => GenderView()),
              );
            },
            text: AppText.next,
            backgroundColor: AppColor.button,
            textColor: AppColor.textWhite,
          ),
        ],
      ),
    );
  }
}
