import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/profile/widget/swithch_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationSettingView extends StatefulWidget {
  const NotificationSettingView({super.key});

  @override
  State<NotificationSettingView> createState() =>
      _NotificationSettingViewState();
}

class _NotificationSettingViewState extends State<NotificationSettingView> {
  bool general = true;
  bool sound = true;
  bool dnd = true;
  bool vibrate = false;
  bool lockScreen = false;
  bool reminders = true;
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
          text: AppText.notificationsetting,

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
            SwithchWidget(
              title: AppText.generalNotification,
              value: general,
              onChanged: (val) {
                setState(() => general = val);
              },
            ),
            SwithchWidget(
              title: AppText.sound,
              value: sound,
              onChanged: (val) {
                setState(() => sound = val);
              },
            ),
            SwithchWidget(
              title: AppText.dontDisturbMode,
              value: dnd,
              onChanged: (val) {
                setState(() => dnd = val);
              },
            ),
            SwithchWidget(
              title: AppText.vibrate,
              value: vibrate,
              onChanged: (val) {
                setState(() => vibrate = val);
              },
            ),
            SwithchWidget(
              title: AppText.lockScreen,
              value: lockScreen,
              onChanged: (val) {
                setState(() => lockScreen = val);
              },
            ),
            SwithchWidget(
              title: AppText.reminders,
              value: reminders,
              onChanged: (val) {
                setState(() => reminders = val);
              },
            ),
          ],
        ),
      ),
    );
  }
}
