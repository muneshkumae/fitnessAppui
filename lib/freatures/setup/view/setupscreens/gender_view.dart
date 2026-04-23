import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/setup/view/setupscreens/age_view.dart';
import 'package:fitness/freatures/setup/widget/gendeer_option_widget.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GenderView extends StatefulWidget {
  const GenderView({super.key});

  @override
  State<GenderView> createState() => _GenderViewState();
}

class _GenderViewState extends State<GenderView> {
  String? selectedGender;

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
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            SizedBox(height: 20.h),
            TextWidget(
              text: AppText.whatsYourGender,
              color: AppColor.textWhite,
              fontSize: 25.sp,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: 16.h),
            Container(
              color: AppColor.primary,

              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: TextWidget(
                  text: AppText.genderSubtitle,
                  color: AppColor.textWhite,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w300,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            SizedBox(height: 40.h),
            GenderOptionWidget(
              label: AppText.male,
              icon: Icons.male,
              isSelected: selectedGender == AppText.male,
              onTap: () => setState(() => selectedGender = AppText.male),
            ),
            GenderOptionWidget(
              label: AppText.female,
              icon: Icons.female,
              isSelected: selectedGender == AppText.female,
              onTap: () => setState(() => selectedGender = AppText.female),
            ),
            Spacer(),
            ElevatedButtonWidget(
              width: 178.w,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AgeView()),
                );
              },
              text: AppText.continu,
              backgroundColor: AppColor.button,
              textColor: AppColor.textWhite,
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
