import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingPageWidget extends StatelessWidget {
  final String imagePath;
  final Widget icon;
  final String title;
  final int current;
  final int totalPages;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  OnboardingPageWidget({
    required this.imagePath,
    required this.icon,
    required this.title,
    required this.current,
    required this.totalPages,
    required this.onNext,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(imagePath, fit: BoxFit.cover),

          Positioned(
            top: 50.h,
            right: 20.w,
            child: GestureDetector(
              onTap: onSkip,
              child: Row(
                children: [
                  TextWidget(
                    text: AppText.skip,
                    fontSize: 14.sp,
                    color: AppColor.secondary,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(width: 4.w),
                  Icon(
                    Icons.arrow_right,
                    color: AppColor.secondary,
                    size: 14.sp,
                  ),
                ],
              ),
            ),
          ),

          // ── Center purple card
          Positioned(
            left: 20.w,
            right: 20.w,
            top: 337.h,
            child: Container(
              decoration: BoxDecoration(color: AppColor.primary),
              child: Column(
                children: [
                  icon,
                  SizedBox(height: 12.h),
                  TextWidget(
                    text: title,
                    textAlign: TextAlign.center,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColor.textWhite,
                  ),
                  SizedBox(height: 16.h),
                  // Dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(totalPages, (index) {
                      final isActive = index == current;
                      return AnimatedContainer(
                        duration: Duration(milliseconds: 300),
                        margin: EdgeInsets.symmetric(horizontal: 4.w),
                        width: isActive ? 24.w : 8.w,
                        height: 4.h,
                        decoration: BoxDecoration(
                          color:
                              isActive
                                  ? AppColor.textWhite
                                  : AppColor.textWhite.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(2.r),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),

          // ── Next / Get Started button
          Positioned(
            top: 543.h,
            left: 91.w,
            right: 91.w,
            child: ElevatedButtonWidget(
              onPressed: onNext,
              text:
                  current == totalPages - 1 ? AppText.getStarted : AppText.next,
              backgroundColor: AppColor.textWhite.withOpacity(0.09),
              foregroundColor: AppColor.textWhite,
              textColor: AppColor.textWhite,
            ),
          ),
        ],
      ),
    );
  }
}
