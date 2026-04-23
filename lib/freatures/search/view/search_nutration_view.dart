import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/notifcation/view/notifcation_view.dart';
import 'package:fitness/freatures/profile/view/my_profile_view.dart';
import 'package:fitness/freatures/search/view/search_view.dart';
import 'package:fitness/freatures/search/view/search_workoout_view.dart';
import 'package:fitness/freatures/search/viewmodel/search_contener_widget.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/text_field_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchNutrationView extends StatefulWidget {
  const SearchNutrationView({super.key});

  @override
  State<SearchNutrationView> createState() => _SearchNutrationViewState();
}

class _SearchNutrationViewState extends State<SearchNutrationView> {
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
          text: AppText.search,

          color: AppColor.primary,
          fontWeight: FontWeight.w700,
          fontSize: 20.sp,
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications, color: AppColor.primary),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NotifcationView()),
              );
            },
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
      body: Column(
        children: [
          TextFieldWidget(hintText: AppText.search, higit: 26.h),
          Row(
            children: [
              ElevatedButtonWidget(
                width: 104.w,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SearchView()),
                  );
                },
                backgroundColor: AppColor.textWhite,
                text: AppText.all,
                textColor: AppColor.primary,
              ),

              ElevatedButtonWidget(
                width: 104.w,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SearchWorkooutView(),
                    ),
                  );
                },
                backgroundColor: AppColor.textWhite,
                text: AppText.workout,
                textColor: AppColor.primary,
              ),

              ElevatedButtonWidget(
                width: 104.w,
                onPressed: () {},
                backgroundColor: AppColor.secondary,
                text: AppText.nutrition,
                textColor: AppColor.textWhite,
              ),
            ],
          ),
          Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: TextWidget(
                  text: AppText.topsearch,
                  color: AppColor.secondary,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              ListView(
                children: [
                  SearchContenerWidget(title: AppText.breakfast, ontab: () {}),
                  SearchContenerWidget(title: AppText.smoothie, ontab: () {}),
                  SearchContenerWidget(title: AppText.yogurt, ontab: () {}),
                  SearchContenerWidget(title: AppText.vegetarian, ontab: () {}),
                  SearchContenerWidget(title: AppText.smoothie, ontab: () {}),
                  SearchContenerWidget(title: AppText.breakfast, ontab: () {}),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
