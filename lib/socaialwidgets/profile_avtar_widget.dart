import 'package:fitness/core/constant/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileAvatarWidget extends StatelessWidget {
  final VoidCallback? onEditTap;

  const ProfileAvatarWidget({super.key, this.onEditTap});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        CircleAvatar(
          radius: 60,
          backgroundImage: AssetImage('assets/images/profile.jpeg'),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: GestureDetector(
            onTap: onEditTap,
            child: Container(
              width: 30.w,
              height: 30.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.secondary,
              ),
              child: Image.asset(
                'assets/images/edit.png',
                height: 12.h,
                width: 16.w,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
