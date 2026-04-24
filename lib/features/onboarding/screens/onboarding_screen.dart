import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/routes.dart';
import '../models/onboarding_model.dart';
import '../widgets/onboarding_body.dart';

/// Screen that introduces the app's key features to new users via a slider.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<OnboardingModel> _pages = [
    OnboardingModel(
      image: 'assets/images/onboard_one.png',
      title: 'Healthcare Made Easy',
      description:
          'Choose from a wide range of specialists and book appointments with ease.',
      buttonText: 'Next',
    ),
    OnboardingModel(
      image: 'assets/images/onboard_two.png',
      title: 'Here for You, Always',
      description:
          'Save your test results, access prescriptions, and manage appointments in one place.',
      buttonText: 'Next',
    ),
    OnboardingModel(
      image: 'assets/images/onboard_three.png',
      title: 'Secure & Reliable',
      description:
          'Your health data is encrypted and safe with us. Connect with doctors securely.',
      buttonText: 'Get started',
    ),
  ];

  /// Moves to the next page or navigates to the Auth Gateway if on the last page.
  void _handleNext() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.authGateway);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (idx) => setState(() => _currentPage = idx),
                itemCount: _pages.length,
                itemBuilder: (context, index) =>
                    OnboardingBody(data: _pages[index]),
              ),
            ),
            // Page Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: _currentPage == index ? 24 : 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? AppColors.primaryTeal
                        : Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            // Action Button
            Padding(
              padding: const EdgeInsets.all(32.0),
              child: ElevatedButton(
                onPressed: _handleNext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryTeal,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                child: Text(
                  _pages[_currentPage].buttonText,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
