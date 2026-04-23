import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/auth/view/forgotpassword/set_fingerprinet_view.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/text_field_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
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
          text: AppText.forgottenPassword,

          color: AppColor.secondary,
          fontWeight: FontWeight.w700,
          fontSize: 20.sp,
        ),
        centerTitle: true,
      ),
      backgroundColor: AppColor.background,
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 20.h),
            Align(
              alignment: Alignment.topCenter,
              child: Column(
                children: [
                  TextWidget(
                    text: AppText.welcome,
                    color: AppColor.textWhite,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  SizedBox(height: 20.h),
                  TextWidget(
                    text: AppText.forgotsubtitle,
                    color: AppColor.textWhite,
                    fontSize: 12.sp,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w300,
                  ),
                  SizedBox(height: 60.h),
                  Container(
                    color: AppColor.primary,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 16.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          TextWidget(
                            text: AppText.enteryouremailaddress,
                            color: AppColor.textBlack,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w300,
                            textAlign: TextAlign.start,
                          ),
                          TextFieldWidget(
                            hintText: AppText.enteryouremailaddress,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 50.h),
                  ElevatedButtonWidget(
                    width: 178.w,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SetFingerprinetView(),
                        ),
                      );
                    },
                    text: AppText.continu,

                    backgroundColor: AppColor.button,

                    textColor: AppColor.textWhite,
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
