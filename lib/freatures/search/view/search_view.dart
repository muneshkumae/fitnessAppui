import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/profile/view/my_profile_view.dart';
import 'package:fitness/freatures/search/view/search_nutration_view.dart';
import 'package:fitness/freatures/search/view/search_workoout_view.dart';
import 'package:fitness/socaialwidgets/faverate_contenar_widget.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/exercise_card_widget.dart';
import 'package:fitness/socaialwidgets/text_field_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:fitness/socaialwidgets/video_contener_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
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
      body: Column(
        children: [
          TextFieldWidget(hintText: AppText.search, higit: 26.h),
          Padding(
            padding: AppPadding.vertical16,
            child: Row(
              children: [
                ElevatedButtonWidget(
                  width: 104.w,
                  height: 32.h,
                  onPressed: () {},
                  backgroundColor: AppColor.secondary,
                  text: AppText.all,
                  textColor: AppColor.textBlack,
                ),
                SizedBox(width: 16.w),
                ElevatedButtonWidget(
                  width: 104.w,
                  height: 32.h,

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
                SizedBox(width: 16.w),
                ElevatedButtonWidget(
                  width: 104.w,
                  height: 32.h,

                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SearchNutrationView(),
                      ),
                    );
                  },
                  backgroundColor: AppColor.textWhite,
                  text: AppText.nutrition,
                  textColor: AppColor.primary,
                ),
              ],
            ),
          ),

          Padding(
            padding: AppPadding.vertical16,
            child: Row(
              children: [
                ExerciseCardWidget(
                  title: AppText.squatexercise,
                  image: 'image/assets/workout1.png',
                  duration: AppText.minutes12,
                  exercises: AppText.kal120,
                ),
                ExerciseCardWidget(
                  title: AppText.squatexercise,
                  image: 'image/assets/workout1.png',
                  duration: AppText.minutes12,
                  exercises: AppText.kal120,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                FaverateContenarWidget(
                  title: AppText.boostenergyandvitality,
                  subtitle: AppText.incorporatingphysical,
                  imagePath: 'assets/images/workout1.png',
                ),
                SizedBox(height: 20.h),
                VideoContenerWidget(
                  title: AppText.upperbody,
                  duration: AppText.minutes12,
                  imagePath: 'assets/images/workout1.png',
                  exercises: AppText.exercises5,
                  kal: AppText.kal120,
                ),
                FaverateContenarWidget(
                  title: AppText.boostenergyandvitality,
                  subtitle: AppText.incorporatingphysical,
                  imagePath: 'assets/images/workout1.png',
                ),
                SizedBox(height: 20.h),
                VideoContenerWidget(
                  title: AppText.upperbody,
                  duration: AppText.minutes12,
                  imagePath: 'assets/images/workout1.png',
                  exercises: AppText.exercises5,
                  kal: AppText.kal120,
                ),
                FaverateContenarWidget(
                  title: AppText.boostenergyandvitality,
                  subtitle: AppText.incorporatingphysical,
                  imagePath: 'assets/images/workout1.png',
                ),
                SizedBox(height: 20.h),
                VideoContenerWidget(
                  title: AppText.upperbody,
                  duration: AppText.minutes12,
                  imagePath: 'assets/images/workout1.png',
                  exercises: AppText.exercises5,
                  kal: AppText.kal120,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
