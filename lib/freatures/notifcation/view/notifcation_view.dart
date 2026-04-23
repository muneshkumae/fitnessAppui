import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/notifcation/widget/notification_card_widget.dart';
import 'package:fitness/freatures/profile/view/my_profile_view.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotifcationView extends StatefulWidget {
  const NotifcationView({super.key});

  @override
  State<NotifcationView> createState() => _NotifcationViewState();
}

class _NotifcationViewState extends State<NotifcationView> {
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
          text: AppText.notifications,

          color: AppColor.primary,
          fontWeight: FontWeight.w700,
          fontSize: 20.sp,
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: AppColor.primary),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.notifications, color: AppColor.primary),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.person, color: AppColor.primary),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MyProfileView()),
              );
            },
          ),
        ],
        centerTitle: false,
      ),
      backgroundColor: AppColor.background,
      body: Padding(
        padding: EdgeInsets.all(AppPadding.p16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButtonWidget(
                  width: 155.w,
                  height: 29.h,
                  onPressed: () {},
                  text: AppText.reminders,
                  backgroundColor: AppColor.secondary,
                  textColor: AppColor.textBlack,
                ),

                ElevatedButtonWidget(
                  width: 155.w,
                  height: 29.h,
                  onPressed: () {},
                  text: AppText.system,
                  backgroundColor: AppColor.textWhite,
                  textColor: AppColor.primary,
                ),
              ],
            ),
            // SingleChildScrollView(
            //   scrollDirection: Axis.vertical,
            //   child: ListView(
            //     children: [
            Column(
              children: [
                TextWidget(
                  text: AppText.today,
                  color: AppColor.secondary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
                NotificationCardWidget(
                  color: AppColor.primary,
                  icon: Image.asset(
                    'assets/images/fevrate.png',
                    color: AppColor.textBlack,
                  ),
                  title: AppText.drinkWater,
                  subtitle: AppText.today10AM,
                ),
                TextWidget(
                  text: AppText.yesterday,
                  color: AppColor.secondary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
                NotificationCardWidget(
                  color: AppColor.primary,
                  icon: Image.asset(
                    'assets/images/fevrate.png',
                    color: AppColor.textBlack,
                  ),
                  title: AppText.drinkWater,
                  subtitle: AppText.today10AM,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
