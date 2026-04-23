import 'package:fitness/core/constant/app_color.dart';
import 'package:fitness/core/constant/app_text.dart';
import 'package:fitness/freatures/auth/view/login/login_view.dart';
import 'package:fitness/freatures/auth/widget/onboarding_page_widget.dart';
import 'package:flutter/material.dart';

class OnboardinView extends StatefulWidget {
  const OnboardinView({super.key});

  @override
  State<OnboardinView> createState() => _OnboardinViewState();
}

class _OnboardinViewState extends State<OnboardinView> {
  final controller = PageController();
  int current = 0;
  final int _totalPages = 3;

  void _onNextPressed() {
    if (current < _totalPages - 1) {
      controller.nextPage(
        duration: Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => LoginView()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: Stack(
        children: [
          PageView(
            controller: controller,
            onPageChanged: (index) {
              setState(() => current = index);
            },
            children: [
              OnboardingPageWidget(
                imagePath: 'assets/images/onboardingbg.jpg',
                icon: Image.asset('assets/images/onboardingicon1.png'),
                title: AppText.onboardingTitle,
                current: current,
                totalPages: _totalPages,
                onNext: _onNextPressed,
                onSkip: _onNextPressed,
              ),
              OnboardingPageWidget(
                imagePath: 'assets/images/onboardingbg2.jpg',
                icon: Image.asset('assets/images/onboardin2icon.png'),
                title: AppText.onboardingTitle1,
                current: current,
                totalPages: _totalPages,
                onNext: _onNextPressed,
                onSkip: _onNextPressed,
              ),
              OnboardingPageWidget(
                imagePath: 'assets/images/onbordingbg3.jpg',
                icon: Image.asset('assets/images/onboardin3icon.png'),
                title: AppText.onboardingTitle2,
                current: current,
                totalPages: _totalPages,
                onNext: _onNextPressed,
                onSkip: _onNextPressed,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
