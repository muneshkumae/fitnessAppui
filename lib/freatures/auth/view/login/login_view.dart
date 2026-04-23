import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/auth/view/forgotpassword/forgot_password_view.dart';
import 'package:fitness/freatures/auth/view/login/signup_view.dart';
import 'package:fitness/freatures/auth/widget/socal_button_widget.dart';
import 'package:fitness/freatures/home/view/home/home_view.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/text_field_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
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
          text: AppText.login,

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
                    text: AppText.welcomsubtitle,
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
                            text: AppText.usernameOrEmail,
                            color: AppColor.textBlack,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w300,
                            textAlign: TextAlign.start,
                          ),
                          TextFieldWidget(hintText: AppText.usernameOrEmail),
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
                          Align(
                            alignment: Alignment.centerRight,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ForgotPasswordView(),
                                  ),
                                );
                              },
                              child: TextWidget(
                                text: AppText.forgotPassword,
                                color: AppColor.textBlack,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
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
                        MaterialPageRoute(builder: (context) => HomeView()),
                      );
                    },
                    text: AppText.login,

                    backgroundColor: AppColor.button,

                    textColor: AppColor.textWhite,
                  ),
                  SizedBox(height: 20.h),
                  TextWidget(
                    text: AppText.orSigninWith,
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
                  text: AppText.noAccount,
                  color: AppColor.textWhite,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w300,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignupView()),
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
    );
  }
}
