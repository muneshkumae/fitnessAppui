import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/profile/view/faverate_view.dart';
import 'package:fitness/freatures/profile/view/logout_view.dart';
import 'package:fitness/freatures/profile/view/setting_view.dart';
import 'package:fitness/freatures/profile/widget/contenar_widget.dart';
import 'package:fitness/freatures/profile/widget/menu_item_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyProfileView extends StatefulWidget {
  const MyProfileView({super.key});

  @override
  State<MyProfileView> createState() => _MyProfileViewState();
}

class _MyProfileViewState extends State<MyProfileView> {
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
      body: Column(
        children: [
          Stack(
            alignment: Alignment.center,

            children: [
              Container(
                width: 393.w,
                height: 240.h,
                color: AppColor.primary,
                child: Column(
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage('assets/images/profile.jpeg'),
                      radius: 50.r,
                    ),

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
              Positioned(top: 290.h, left: 36.w, child: ContenarWidget()),
            ],
          ),
          SizedBox(height: 10.h),
          Padding(
            padding: AppPadding.vertical8,
            child: MenuItemWidget(
              icondata: Icon(
                Icons.arrow_right,
                color: AppColor.secondary,
                size: 20.sp,
              ),

              icon: Icon(Icons.person, color: AppColor.textWhite, size: 25.sp),
              title: AppText.profile,
              ontab: () {},
            ),
          ),
          Padding(
            padding: AppPadding.vertical8,
            child: MenuItemWidget(
              icondata: Icon(
                Icons.arrow_right,
                color: AppColor.secondary,
                size: 20.sp,
              ),

              icon: Image.asset('assets/images/fevrate.png'),
              title: AppText.favorite,
              ontab: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FaverateView()),
                );
              },
            ),
          ),
          SizedBox(height: 10.h),

          Padding(
            padding: AppPadding.vertical8,
            child: MenuItemWidget(
              icondata: Icon(
                Icons.arrow_right,
                color: AppColor.secondary,
                size: 20.sp,
              ),

              icon: Image.asset('assets/images/privecy.png'),
              title: AppText.privacyPolicy,
              ontab: () {},
            ),
          ),
          Padding(
            padding: AppPadding.vertical8,
            child: MenuItemWidget(
              icondata: Icon(
                Icons.arrow_right,
                color: AppColor.secondary,
                size: 20.sp,
              ),

              icon: Image.asset('assets/images/setting.png'),
              title: AppText.settings,
              ontab: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SettingView()),
                );
              },
            ),
          ),
          Padding(
            padding: AppPadding.vertical8,
            child: MenuItemWidget(
              icondata: Icon(
                Icons.arrow_right,
                color: AppColor.secondary,
                size: 20.sp,
              ),

              icon: Image.asset('assets/images/help.png'),
              title: AppText.help,
              ontab: () {},
            ),
          ),
          Padding(
            padding: AppPadding.vertical8,
            child: MenuItemWidget(
              icondata: Icon(
                Icons.arrow_right,
                color: AppColor.secondary,
                size: 20.sp,
              ),

              icon: Image.asset('assets/images/logout.png'),
              title: AppText.logout,
              ontab: () => showLogoutViewSheet(context),
            ),
          ),
        ],
      ),
    );
  }
}
