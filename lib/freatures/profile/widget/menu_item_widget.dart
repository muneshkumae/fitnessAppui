import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MenuItemWidget extends StatelessWidget {
  final Widget? icon;
  final String title;
  final VoidCallback ontab;
  final Widget icondata;
  const MenuItemWidget({
    super.key,
    this.icon,
    required this.title,
    required this.ontab,
    required this.icondata,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontab,
      child: Container(
        child: Row(
          children: [
            CircleAvatar(backgroundColor: AppColor.primary, child: icon),
            SizedBox(width: 10.w),
            Expanded(
              child: TextWidget(
                text: title,
                color: AppColor.textWhite,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            Spacer(),
            icondata,
          ],
        ),
      ),
    );
  }
}
