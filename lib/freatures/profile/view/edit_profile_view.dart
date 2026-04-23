import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/profile/widget/contenar_widget.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/profile_avtar_widget.dart';
import 'package:fitness/socaialwidgets/text_field_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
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
          text: AppText.myProfile,

          color: AppColor.textWhite,
          fontWeight: FontWeight.w700,
          fontSize: 20.sp,
        ),
        centerTitle: false,
      ),
      backgroundColor: AppColor.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: 393.w,
              height: 240.h,
              color: AppColor.primary,
              child: Column(
                children: [
                  ProfileAvatarWidget(onEditTap: () {}),

                  TextWidget(
                    text: AppText.name,
                    color: AppColor.textWhite,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  TextWidget(
                    text: AppText.emailprofile,
                    color: AppColor.textWhite,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w300,
                  ),
                  TextWidget(
                    text: AppText.birthday,
                    color: AppColor.textWhite,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
            ),
            ContenarWidget(),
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
                        text: AppText.email,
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
                    TextFieldWidget(hintText: AppText.mobileNumber),
                    Align(
                      alignment: Alignment.bottomLeft,

                      child: TextWidget(
                        text: AppText.weight,
                        color: AppColor.primary,
                        fontSize: 18.sp,

                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextFieldWidget(hintText: AppText.weight),

                    Align(
                      alignment: Alignment.bottomLeft,

                      child: TextWidget(
                        text: AppText.weight,
                        color: AppColor.primary,
                        fontSize: 18.sp,

                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextFieldWidget(hintText: AppText.weight),
                    Align(
                      alignment: Alignment.bottomLeft,

                      child: TextWidget(
                        text: AppText.height,
                        color: AppColor.primary,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextFieldWidget(hintText: AppText.height),
                    ElevatedButtonWidget(
                      onPressed: () {},
                      text: AppText.updateprofile,
                      backgroundColor: AppColor.secondary,
                      textColor: AppColor.textBlack,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
