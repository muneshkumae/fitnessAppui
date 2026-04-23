import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/profile/view/notification_setting_view.dart';
import 'package:fitness/freatures/profile/view/password_setting.dart';
import 'package:fitness/freatures/profile/widget/menu_item_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingView extends StatefulWidget {
  const SettingView({super.key});

  @override
  State<SettingView> createState() => _SettingViewState();
}

class _SettingViewState extends State<SettingView> {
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
          text: AppText.settings,

          color: AppColor.textWhite,
          fontWeight: FontWeight.w700,
          fontSize: 20.sp,
        ),
        centerTitle: false,
      ),
      backgroundColor: AppColor.background,
      body: Padding(
        padding: AppPadding.screen16,
        child: Column(
          children: [
            Padding(
              padding: AppPadding.vertical16,
              child: MenuItemWidget(
                ontab: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NotificationSettingView(),
                    ),
                  );
                },
                title: AppText.notificationsetting,
                icon: Icon(Icons.notifications, color: AppColor.textWhite),
                icondata: Icon(
                  Icons.arrow_drop_down,
                  color: AppColor.secondary,
                ),
              ),
            ),
            SizedBox(height: 20.h),

            MenuItemWidget(
              ontab: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PasswordSetting()),
                );
              },
              title: AppText.passwordsetting,
              icon: Image.asset(
                'assets/images/passwordsetting.png',
                color: AppColor.textWhite,
              ),
              icondata: Icon(Icons.arrow_drop_down, color: AppColor.secondary),
            ),
            SizedBox(height: 20.h),

            MenuItemWidget(
              ontab: () {},
              title: AppText.deleteaccount,
              icon: Icon(Icons.person, color: AppColor.textWhite),
              icondata: Icon(Icons.arrow_drop_down, color: AppColor.secondary),
            ),
          ],
        ),
      ),
    );
  }
}
