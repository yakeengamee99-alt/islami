import 'package:flutter/material.dart';
import 'package:islami/core/routes/app_routes.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreens extends StatefulWidget {
  const OnboardingScreens({super.key});

  @override
  State<OnboardingScreens> createState() => _OnboardingScreensState();
}

class _OnboardingScreensState extends State<OnboardingScreens> {
  Future<void> finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('onboardingSeen', true);

    if (!mounted) return;

    Navigator.pushReplacementNamed(context, AppRoutes.home);
  }

  @override
  void initState() {
    super.initState();
    checkOnboarding();
  }

  Future<void> checkOnboarding() async {
    final prefs = await SharedPreferences.getInstance();

    final bool seen = prefs.getBool('onboardingSeen') ?? false;

    if (seen && mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }

  final PageController pageController = PageController();
  int currentIndex = 0;

  final List<String> images = [
    "assets/images/Frame 3 (6).png",
    "assets/images/Frame 3.png",
    "assets/images/Frame 3 (1).png",
    "assets/images/Frame 3 (4).png",
    "assets/images/Frame 3 (2).png",
  ];

  final List<String> titles = [
    "Welcome To Islmi App",
    "Welcome To Islami",
    "Reading the Quran",
    "Bearish",
    "Holy Quran Radio",
  ];

  final List<String?> descriptions = [
    null,
    "We Are Very Excited To Have You In Our Community",
    "Read, and your Lord is the Most Generous",
    "Praise the name of your Lord, the Most High",
    "You can listen to the Holy Quran Radio through the application for free and easily",
  ];

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: size.height * 0.02),
            Image.asset(
              "assets/images/Group 30.png",
              width: size.width * 0.4,
              fit: BoxFit.contain,
            ),
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: images.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        images[index],
                        height: size.height * 0.34,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(height: size.height * 0.03),
                      Text(
                        titles[index],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.gold,
                          fontSize: size.width * 0.055,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (descriptions[index] != null) ...[
                        SizedBox(height: size.height * 0.015),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: size.width * 0.08,
                          ),
                          child: Text(
                            descriptions[index]!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.gold,
                              fontSize: size.width * 0.04,
                            ),
                          ),
                        ),
                      ],
                    ],
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.05,
                vertical: size.height * 0.02,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: size.width * 0.18,
                    child: currentIndex > 0
                        ? TextButton(
                            onPressed: () {
                              pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: Text(
                              "Back",
                              style: TextStyle(
                                color: AppColors.gold,
                                fontSize: size.width * 0.04,
                              ),
                            ),
                          )
                        : const SizedBox(),
                  ),
                  Row(
                    children: List.generate(
                      images.length,
                      (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: currentIndex == index ? 18 : 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: currentIndex == index
                              ? AppColors.gold
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: size.width * 0.18,
                    child: TextButton(
                      onPressed: () {
                        if (currentIndex < images.length - 1) {
                          pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        } else {
                          finishOnboarding();
                        }
                      },
                      child: Text(
                        currentIndex == images.length - 1 ? "Finish" : "Next",
                        style: TextStyle(
                          color: AppColors.gold,
                          fontSize: size.width * 0.04,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
