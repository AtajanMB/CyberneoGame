import 'package:cyberneo/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:get_storage/get_storage.dart';

// import 'package:get_storage/get_storage.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  int _dotCount = 0;
  late Timer _dotTimer;
  late Timer _navigateTimer;

  @override
  void initState() {
    super.initState();
    final box = GetStorage();
    bool seenOnBoarding = box.read('onboarding_complete') ?? false;

    // Анимация точек "..."
    _dotTimer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      setState(() {
        _dotCount = (_dotCount + 1) % 4; // 0,1,2,3
      });
    });

    // Автопереход через 3 секунды
    _navigateTimer = Timer(const Duration(seconds: 3), () {
      _dotTimer.cancel();
      if (seenOnBoarding) {
        Navigator.pushReplacementNamed(context, '/main');
      } else {
        Navigator.pushReplacementNamed(context, '/onboarding');
      }
    });
  }

  @override
  void dispose() {
    _dotTimer.cancel();
    _navigateTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AbsorbPointer(
        // Блокирует нажатия
        absorbing: true,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                  "assets/images/lending_background.png"), // Your background image
              fit: BoxFit.cover, // Cover the whole screen
            ),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppLocalizations.of(context).translate('loading'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontFamily: 'PixelFont',
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  '.' * _dotCount, // "..." эффект
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontFamily: 'PixelFont',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
