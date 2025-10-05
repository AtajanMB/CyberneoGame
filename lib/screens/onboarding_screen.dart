import 'package:cyberneo/constants.dart';
import 'package:cyberneo/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import '../widgets/blur_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  final box = GetStorage();

  List<Map<String, dynamic>> getLocalizedPages(BuildContext context) {
    return [
      {
        "title": AppLocalizations.of(context).translate('welcome'),
        "subtitle": AppLocalizations.of(context).translate('your_goal'),
        "image": "assets/images/lending_image.png",
        "button": AppLocalizations.of(context).translate('next'),
      },
      {
        "title": AppLocalizations.of(context).translate('tap_swipe'),
        "subtitle": AppLocalizations.of(context).translate('dont_give_to_chaos'),
        "image": "assets/images/lending_image2.png",
        "button": AppLocalizations.of(context).translate('next'),
      },
      {
        "title": AppLocalizations.of(context).translate('use_bonus'),
        "subtitle": AppLocalizations.of(context).translate('use_bonus_desc'),
        "image": "assets/images/lending_image3.png",
        "button": AppLocalizations.of(context).translate('go'),
      },
    ];
  }

  // final List<Map<String, dynamic>> _pages = [
  //   {
  //     "title": AppLocalizations.of(context).translate('loading'),
  //     "subtitle": "Твоя цель — выжить в хаосе. Готов к скорости?",
  //     "image": "assets/images/lending_image.png",
  //     "button": "Далее"
  //   },
  //   {
  //     "title": "ЖМИ, СМАХИВАЙ, УДЕРЖИВАЙ",
  //     "subtitle": "Не дай хаосу победить!",
  //     "image": "assets/images/lending_image2.png",
  //     "button": "Далее"
  //   },
  //   {
  //     "title": "ИСПОЛЬЗУЙ БОНУСЫ",
  //     "subtitle": "Используй бонусы, чтобы выжить дольше",
  //     "image": "assets/images/lending_image3.png",
  //     "button": "Погнали"
  //   },
  // ];

  @override
  Widget build(BuildContext context) {
    final _pages = getLocalizedPages(context);
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/lending_background.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: PageView.builder(
          controller: _controller,
          itemCount: _pages.length,
          onPageChanged: (index) => setState(() => _currentPage = index),
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
              child: Column(
                children: [
                  const Spacer(),
                  Text(
                    _pages[index]["title"],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontFamily: 'PixelFont',
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _pages[index]["subtitle"],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                      fontFamily: 'Unbounded',
                    ),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                      width: double.infinity,
                      child: Image.asset(
                        _pages[index]["image"],
                        height: 300,
                      )),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: neonButton(
                      _pages[index]["button"],
                      blueButtonColor,
                      blueButtonBackColor,
                      blueButtonBorderColor,
                      () {
                        if (_currentPage == _pages.length - 1) {
                          box.write('onboarding_complete', true);
                          Navigator.pushReplacementNamed(context, '/main');
                        } else {
                          _controller.nextPage(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
