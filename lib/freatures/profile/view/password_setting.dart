import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/text_field_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PasswordSetting extends StatefulWidget {
  const PasswordSetting({super.key});

  @override
  State<PasswordSetting> createState() => _PasswordSettingState();
}

class _PasswordSettingState extends State<PasswordSetting> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primary,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_left, color: AppColor.secondary, size: 20.sp),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: TextWidget(
          text: AppText.passwordsetting,

          color: AppColor.textWhite,
          fontWeight: FontWeight.w700,
          fontSize: 20.sp,
        ),
        centerTitle: false,
      ),
      backgroundColor: AppColor.background,
      body: Column(
        children: [
          Align(
            alignment: Alignment.bottomLeft,
            child: TextWidget(
              text: AppText.currentPassword,
              color: AppColor.primary,
            ),
          ),
          TextFieldWidget(
            hintText: AppText.currentPassword,
            obscureText: true,
            keyboardType: TextInputType.visiblePassword,
            prefixIcon: Icon(Icons.remove_red_eye, color: AppColor.primary),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: GestureDetector(
              onTap: () {},
              child: TextWidget(
                text: AppText.forgotPassword,
                color: AppColor.textWhite,
              ),
            ),
          ),

          SizedBox(height: 20.h),
          Align(
            alignment: Alignment.bottomLeft,
            child: TextWidget(
              text: AppText.currentnewPassword,
              color: AppColor.primary,
            ),
          ),
          TextFieldWidget(
            hintText: AppText.currentnewPassword,
            suffixIcon: Icon(Icons.remove_red_eye_outlined),
            obscureText: true,
            keyboardType: TextInputType.visiblePassword,
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: TextWidget(
              text: AppText.confirmPassword,
              color: AppColor.primary,
            ),
          ),
          TextFieldWidget(
            hintText: AppText.confirmPassword,
            suffixIcon: Icon(Icons.remove_red_eye_outlined),
            obscureText: true,
            keyboardType: TextInputType.visiblePassword,
          ),
          Spacer(),
          ElevatedButtonWidget(
            width: 198.w,
            onPressed: () {},
            text: AppText.changepassword,
            backgroundColor: AppColor.secondary,
            textColor: AppColor.textBlack,
          ),
          SizedBox(height: 40.h),
        ],
      ),
    );
  }
}
