import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/home/view/home/home_view.dart';
import 'package:fitness/socaialwidgets/profile_avtar_widget.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/text_field_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FillYourProfile extends StatefulWidget {
  const FillYourProfile({super.key});

  @override
  State<FillYourProfile> createState() => _FillYourProfileState();
}

class _FillYourProfileState extends State<FillYourProfile> {
  // File? profileImage;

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
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            TextWidget(
              text: AppText.fillYourProfile,
              color: AppColor.textWhite,
              fontSize: 25.sp,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: 16.h),
            TextWidget(
              text: AppText.fillProfileSubtitle,
              color: AppColor.textWhite,
              fontSize: 14.sp,
              fontWeight: FontWeight.w300,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32.h),
            Container(
              width: double.infinity,
              color: AppColor.primary,
              child: Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: ProfileAvatarWidget(onEditTap: () {}),
                ),
              ),
            ),
            Padding(
              padding: AppPadding.horizontal16,
              child: Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.bottomLeft,

                      child: TextWidget(
                        text: AppText.fullName,
                        color: AppColor.primary,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        textAlign: TextAlign.start,
                      ),
                    ),
                    TextFieldWidget(hintText: AppText.fullName),
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: TextWidget(
                        text: AppText.nickname,
                        color: AppColor.primary,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextFieldWidget(hintText: AppText.nickname),
                    Align(
                      alignment: Alignment.bottomLeft,

                      child: TextWidget(
                        text: AppText.nickname,
                        color: AppColor.primary,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextFieldWidget(hintText: AppText.emailHint),
                    Align(
                      alignment: Alignment.bottomLeft,

                      child: TextWidget(
                        text: AppText.mobileNumber,
                        color: AppColor.primary,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextFieldWidget(
                      hintText: AppText.mobileNumber,
                      keyboardType: TextInputType.number,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20.h),
            ElevatedButtonWidget(
              width: 178.w,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeView()),
                );
              },
              text: AppText.start,
              backgroundColor: AppColor.secondary,
              textColor: AppColor.textBlack,
            ),
          ],
        ),
      ),
    );
  }
}
