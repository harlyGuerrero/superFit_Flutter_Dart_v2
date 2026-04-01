import 'package:flutter/material.dart';
import 'onboarding_1_screen.dart';
import 'onboarding_2_screen.dart';
import 'onboarding_3_screen.dart';
import 'sign_in_screen.dart';

class OnboardingFlowScreen extends StatefulWidget {
  const OnboardingFlowScreen({super.key});

  @override
  State<OnboardingFlowScreen> createState() => _OnboardingFlowScreenState();
}

class _OnboardingFlowScreenState extends State<OnboardingFlowScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  void _nextPage() {
    if (_currentIndex < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _goToSignIn();
    }
  }

  void _skipOnboarding() {
    _goToSignIn();
  }

  void _goToSignIn() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const SignInScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: [
          OnBoarding1Screen(
            currentIndex: _currentIndex,
            onNext: _nextPage,
            onSkip: _skipOnboarding,
          ),
          OnBoarding2Screen(
            currentIndex: _currentIndex,
            onNext: _nextPage,
            onSkip: _skipOnboarding,
          ),
          OnBoarding3Screen(
            currentIndex: _currentIndex,
            onNext: _goToSignIn,
          ),
        ],
      ),
    );
  }
}