import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/socaialwidgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AgeScroleWidget extends StatefulWidget {
  final int initialValue;
  final int minValue;
  final int maxValue;
  final ValueChanged<int> onChanged;

  const AgeScroleWidget({
    super.key,
    this.initialValue = 28,
    this.minValue = 1,
    this.maxValue = 100,
    required this.onChanged,
  });

  @override
  State<AgeScroleWidget> createState() => _AgeScroleWidgetState();
}

class _AgeScroleWidgetState extends State<AgeScroleWidget> {
  late int selectedValue;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final offset =
          (widget.initialValue - widget.minValue) * 60.w -
          (MediaQuery.of(context).size.width / 2) +
          30.w;
      _scrollController.jumpTo(
        offset.clamp(0, _scrollController.position.maxScrollExtent),
      );
    });
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onItemTap(int value) {
    setState(() => selectedValue = value);
    widget.onChanged(value);

    final offset =
        (value - widget.minValue) * 60.w -
        (MediaQuery.of(context).size.width / 2) +
        30.w;
    _scrollController.animateTo(
      offset.clamp(0, _scrollController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Highlight background
          Container(
            width: 60.w,
            height: 80.h,
            decoration: BoxDecoration(
              color: AppColor.button,
              border: Border.all(color: AppColor.textWhite),
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
          // Horizontal list
          ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: widget.maxValue - widget.minValue + 1,
            itemExtent: 60.w,
            itemBuilder: (context, index) {
              final value = index + widget.minValue;
              final isSelected = value == selectedValue;
              return GestureDetector(
                onTap: () => _onItemTap(value),
                child: Center(
                  child: TextWidget(
                    text: '$value',
                    color: isSelected ? AppColor.textWhite : AppColor.textBlack,
                    fontSize: isSelected ? 40.sp : 35.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
