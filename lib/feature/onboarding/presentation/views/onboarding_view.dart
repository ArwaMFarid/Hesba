import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hesba/core/assets/app_asstes.dart';
import 'package:hesba/core/localization/manager/locale_cubit.dart';
import 'package:hesba/core/widget/language_switch.dart';
import 'package:hesba/feature/auth/presentation/screens/loginscreen.dart';
import 'package:hesba/feature/onboarding/domain/entities/onboarding_entity.dart';
import 'package:hesba/generated/l10n.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingView extends StatefulWidget {
  static const String routeName = 'OnboardingView';

  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();
  double _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page ?? 0;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<OnboardingEntity> onboardingData = [
      OnboardingEntity(
        title: S.of(context).onboarding_title_1,
        description: S.of(context).onboarding_desc_1,
        imagePath: 'assets/image/onBoardingOne.png',
      ),
      OnboardingEntity(
        title: S.of(context).onboarding_title_2,
        description: S.of(context).onboarding_desc_2,
        imagePath: 'assets/image/onBoardingTwo.png',
      ),
      OnboardingEntity(
        title: S.of(context).onboarding_title_3,
        description: S.of(context).onboarding_desc_3,
        imagePath: 'assets/image/onBoardingThree.png',
      ),
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Row(
                textDirection: TextDirection.ltr,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _currentPage == 0
                      ? LanguageSwitch()
                      : SizedBox(
                    width: MediaQuery.of(context).size.width * .15,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * .6,
                    child: Image.asset(AppAsstes.onBoardingLogo),
                  ),

                  SizedBox(width: MediaQuery.of(context).size.width * .15),

                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                physics: NeverScrollableScrollPhysics(),
                controller: _pageController,
                itemCount: onboardingData.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Image.asset(onboardingData[index].imagePath),
                        Text(
                          onboardingData[index].title,
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                        Text(
                          onboardingData[index].description,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SmoothPageIndicator(
              controller: _pageController,
              count: 3,
              effect: JumpingDotEffect(
                verticalOffset: 15.0,
                dotHeight: 10,
                dotWidth: 10,
                jumpScale: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton(
                onPressed: () {
                  if (_currentPage < 2) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    Navigator.pushReplacementNamed(
                      context,
                      LoginScreen.routeName,
                    );
                  }
                },
                child: (_currentPage < 2)
                    ? Text(S.of(context).next)
                    : Text(S.of(context).get_started),
              ),
            ),
            _currentPage < 2
                ? TextButton(onPressed: () {
                  Navigator.pushReplacementNamed(context, LoginScreen.routeName);
            }, child: Text(S.of(context).skip))
                : SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}