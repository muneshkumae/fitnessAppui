import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/auth/view/login/login_view.dart';
import 'package:fitness/freatures/auth/widget/socal_button_widget.dart';
import 'package:fitness/freatures/setup/view/setupscreens/set_up_view.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/rich_text_widget.dart';
import 'package:fitness/socaialwidgets/text_field_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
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
          text: AppText.createAccount,

          color: AppColor.secondary,
          fontWeight: FontWeight.w700,
          fontSize: 20.sp,
        ),
        centerTitle: true,
      ),
      backgroundColor: AppColor.background,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: 20.h),
              Align(
                alignment: Alignment.topCenter,
                child: Column(
                  children: [
                    TextWidget(
                      text: AppText.letsStart,
                      color: AppColor.textWhite,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    SizedBox(height: 20.h),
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
                              text: AppText.fullName,
                              color: AppColor.textBlack,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w300,
                              textAlign: TextAlign.start,
                            ),
                            TextFieldWidget(hintText: AppText.fullName),
                            TextWidget(
                              text: AppText.emailOrMobile,
                              color: AppColor.textBlack,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w300,
                              textAlign: TextAlign.start,
                            ),
                            TextFieldWidget(hintText: AppText.emailOrMobile),
                            TextWidget(
                              text: AppText.password,
                              color: AppColor.textBlack,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w300,
                              textAlign: TextAlign.start,
                            ),
                            TextFieldWidget(
                              hintText: AppText.password,
                              obscureText: true,
                            ),
                            TextWidget(
                              text: AppText.confirmPassword,
                              color: AppColor.textBlack,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w300,
                              textAlign: TextAlign.start,
                            ),
                            TextFieldWidget(
                              hintText: AppText.confirmPassword,
                              obscureText: true,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    RichTextWidget(
                      normalText: AppText.conditiontitle,
                      highlightedText: AppText.terms,
                      fontSize: 13.sp,
                      highlightedColor: AppColor.secondary,
                    ),
                    SizedBox(height: 20.h),
                    ElevatedButtonWidget(
                      width: 178.w,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SetUpView()),
                        );
                      },
                      text: AppText.signUp,

                      backgroundColor: AppColor.button,

                      textColor: AppColor.textWhite,
                    ),
                    SizedBox(height: 20.h),
                    TextWidget(
                      text: AppText.orSignUpWith,
                      color: AppColor.textWhite,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w300,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocalButtonWidget(
                    imagePath: Image.asset('assets/images/gmail.png'),
                    onPressed: () {},
                    color: AppColor.textWhite,
                  ),
                  SizedBox(width: 20.w),
                  SocalButtonWidget(
                    imagePath: Image.asset('assets/images/mark.png'),
                    onPressed: () {},
                    color: AppColor.textWhite,
                  ),
                  SizedBox(width: 20.w),

                  SocalButtonWidget(
                    imagePath: Image.asset('assets/images/facebook.png'),
                    onPressed: () {},
                    color: AppColor.textWhite,
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextWidget(
                    text: AppText.haveAccount,
                    color: AppColor.textWhite,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w300,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginView()),
                      );
                    },
                    child: TextWidget(
                      text: AppText.signUpButton,
                      color: AppColor.secondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
