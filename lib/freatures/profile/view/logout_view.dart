import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/socaialwidgets/elevated_button_widget.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showLogoutViewSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isDismissible: true,
    backgroundColor: Color.fromRGBO(0, 0, 0, 0),
    builder: (context) => LogoutView(),
  );
}

class LogoutView extends StatefulWidget {
  const LogoutView({super.key});

  @override
  State<LogoutView> createState() => _LogoutViewState();
}

class _LogoutViewState extends State<LogoutView> {
  bool _isLoading = false;

  Future<void> _onLogout() async {
    setState(() => _isLoading = true);

    await Future.delayed(Duration(seconds: 1));

    setState(() => _isLoading = false);

    if (mounted) Navigator.pop(context);
  }

  void _onCancel() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.primary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(31.r),
          topRight: Radius.circular(31.r),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextWidget(
            text: 'Are you sure you want to\n log out?',
            fontSize: 16.sp,
            color: AppColor.textBlack,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24.h),
          Row(
            children: [
              Expanded(
                child: ElevatedButtonWidget(
                  onPressed: _onCancel,
                  text: AppText.cancel,
                  textColor: AppColor.primary,
                  backgroundColor: AppColor.textWhite,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child:
                    _isLoading
                        ? Center(
                          child: CircularProgressIndicator(
                            color: AppColor.primary,
                          ),
                        )
                        : ElevatedButtonWidget(
                          backgroundColor: AppColor.secondary,
                          onPressed: _onLogout,
                          text: AppText.yeslogout,
                          textColor: AppColor.textBlack,
                        ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
        ],
      ),
    );
  }
}
