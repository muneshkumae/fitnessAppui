import 'dart:async';

import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/auth/view/onboarding/onboardin_view.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnboardinView()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Spacer(),
          Container(
            child: Column(
              children: [
                Image.asset('assets/images/logo.png', height: 62.h, width: 135),
                TextWidget(
                  text: AppText.fitbody,
                  color: AppColor.secondary,
                  fontSize: 40.sp,
                  fontWeight: FontWeight.w800,
                  fontstyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          Spacer(),
          Center(
            child: SpinKitCircle(
              color: AppColor.textWhite,
              size: 35.0,
              duration: Duration(milliseconds: 1200),
            ),
          ),
          SizedBox(height: 80.h),
        ],
      ),
    );
  }
}
