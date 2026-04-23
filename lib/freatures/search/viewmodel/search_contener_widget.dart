import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_padding.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchContenerWidget extends StatelessWidget {
  final String title;
  final VoidCallback ontab;
  const SearchContenerWidget({
    super.key,
    required this.title,
    required this.ontab,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.screen16,
      child: GestureDetector(
        onTap: ontab,
        child: Container(
          decoration: BoxDecoration(
            color: AppColor.textWhite,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(width: 2.w),
          ),
          child: Padding(
            padding: AppPadding.screen16,
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColor.secondary,
                  child: Icon(
                    Icons.search,
                    size: 28.sp,
                    color: AppColor.primary,
                  ),
                ),
                TextWidget(
                  text: title,
                  color: AppColor.textBlack,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
