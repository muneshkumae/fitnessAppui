import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/home/widget/fitnees_card_widget.dart';
import 'package:fitness/freatures/home/widget/home_hader_widget.dart';
import 'package:fitness/freatures/home/widget/weekly_chalenge_card.dart';
import 'package:fitness/freatures/notifcation/view/notifcation_view.dart';
import 'package:fitness/freatures/profile/view/my_profile_view.dart';
import 'package:fitness/freatures/search/view/search_view.dart';
import 'package:fitness/socaialwidgets/exercise_card_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool isactive = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHaderWidget(
                notifcation: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => NotifcationView()),
                  );
                },
                profile: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyProfileView()),
                  );
                },
                serach: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SearchView()),
                  );
                },
              ),

              Padding(
                padding: AppPadding.screen16,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextWidget(
                          text: AppText.recommendations,
                          color: AppColor.secondary,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            child: Row(
                              children: [
                                TextWidget(
                                  text: AppText.seeAll,
                                  color: AppColor.textWhite,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                Icon(
                                  Icons.arrow_right,
                                  color: AppColor.secondary,
                                  size: 16.sp,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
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
                    Padding(
                      padding: AppPadding.vertical16,
                      child: Container(
                        color: AppColor.primary,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppPadding.p8,
                            vertical: AppPadding.p8,
                          ),
                          child: WeeklyChallengeWidget(
                            title: AppText.weeklyChallenge,
                            subtitle: AppText.plankwithhiptwist,
                            imagePath: 'assets/images/workout1.png',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              TextWidget(
                text: AppText.articlesTips,
                color: AppColor.secondary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
              Row(
                children: [
                  FitnessCard(
                    imagePath: 'assets/images/workout1.png',
                    title: AppText.supplementguide,
                  ),
                  FitnessCard(
                    imagePath: 'assets/images/workout1.png',
                    title: AppText.quickeffectivedailyroutines,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
