import 'dart:ui';

import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GenderOptionWidget extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  const GenderOptionWidget({
    super.key,
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          ClipOval(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),

              child: Container(
                width: 162.w,
                height: 162.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                      isSelected
                          ? AppColor.secondary
                          : AppColor.button.withOpacity(0.09),
                  border: Border.all(
                    color: isSelected ? AppColor.secondary : AppColor.textWhite,
                    width: 2,
                  ),
                ),
                child: Icon(
                  icon,
                  color: isSelected ? AppColor.textBlack : AppColor.textWhite,
                  size: 64.sp,
                ),
              ),
            ),
          ),
          SizedBox(height: 10.h),
          TextWidget(
            text: label,
            color: AppColor.textWhite,
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
          ),
        ],
      ),
    );
  }
}
