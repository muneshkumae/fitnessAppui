// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intership_project/core/constants/app_color.dart';
// import 'package:intership_project/socialwidgetes/widgets/elevated_button_widget.dart';
// import 'package:intership_project/socialwidgetes/widgets/text_widget.dart';

// void showLogoutBottomSheet(BuildContext context) {
//   showModalBottomSheet(
//     context: context,
//     isDismissible: true,
//     backgroundColor: Colors.transparent,
//     builder: (context) => const LogoutBottomSheet(),
//   );
// }

// class LogoutBottomSheet extends StatefulWidget {
//   const LogoutBottomSheet({super.key});

//   @override
//   State<LogoutBottomSheet> createState() => _LogoutBottomSheetState();
// }

// class _LogoutBottomSheetState extends State<LogoutBottomSheet> {
//   bool _isLoading = false;

//   Future<void> _onLogout() async {
//     setState(() => _isLoading = true);

//     await Future.delayed(const Duration(seconds: 1));

//     setState(() => _isLoading = false);

//     if (mounted) Navigator.pop(context);
//   }

//   void _onCancel() {
//     Navigator.pop(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colors = theme.colorScheme;
//     final isDark = theme.brightness == Brightness.dark;

//     return Container(
//       decoration: BoxDecoration(
//         color: colors.surface,
//         borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(24.r),
//           topRight: Radius.circular(24.r),
//         ),
//       ),
//       padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           TextWidget(
//             text: 'Logout',
//             fontSize: 18.sp,
//             fontWeight: FontWeight.bold,
//             color: Colors.red,
//             textAlign: TextAlign.center,
//           ),
//           SizedBox(height: 12.h),
//           Divider(color: Colors.grey.shade200, thickness: 1),
//           SizedBox(height: 12.h),
//           TextWidget(
//             text: 'Are you sure you want to log out?',
//             fontSize: 16.sp,
//             color: AppColor.textsecondry,
//             textAlign: TextAlign.center,
//           ),
//           SizedBox(height: 24.h),
//           Row(
//             children: [
//               Expanded(
//                 child: ElevatedButtonWidget(
//                   onPressed: _onCancel,
//                   text: 'Cancel',
//                   textColor: colors.onSurface,
//                   backgroundColor:
//                       isDark ? AppColor.darkElevated : AppColor.white,
//                 ),
//               ),
//               SizedBox(width: 12.w),
//               Expanded(
//                 child:
//                     _isLoading
//                         ? Center(
//                           child: CircularProgressIndicator(
//                             color: AppColor.primarycolour,
//                           ),
//                         )
//                         : ElevatedButtonWidget(
//                           backgroundColor: AppColor.primarycolour,
//                           onPressed: _onLogout,
//                           text: 'Yes, Logout',
//                           textColor: AppColor.light,
//                         ),
//               ),
//             ],
//           ),
//           SizedBox(height: 12.h),
//         ],
//       ),
//     );
//   }
// }
