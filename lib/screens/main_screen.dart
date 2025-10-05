import 'package:cyberneo/constants.dart';
import 'package:cyberneo/l10n/app_localizations.dart';
import 'package:cyberneo/screens/game_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../widgets/blur_button.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                    'assets/images/background.png'), // your blurred cyber bg
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Main content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Title
                  const Text(
                    'CyberNeo',
                    style: TextStyle(
                      fontFamily: 'PixelFont', // your pixel font
                      fontSize: 36,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 100),

                  // Solo button
                  neonButton(
                    AppLocalizations.of(context).translate('single'),
                    blueButtonColor,
                    blueButtonBackColor,
                    blueButtonBorderColor,
                    () {
                      // Navigator.pushNamed(context, '/game');
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const GameScreen(
                            mode: GameMode.solo,
                          ),
                        ),
                      );
                    },
                  ),

                  // Chaos button
                  neonButton(
                    AppLocalizations.of(context).translate('chaos'),
                    purpleButtonColor,
                    purpleButtonBackColor,
                    purpleButtonBorderColor,
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const GameScreen(
                            mode: GameMode.chaos,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            top: 45,
            right: 16,
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/settings');
              },
              child: SvgPicture.asset('assets/icons/settings_button.svg'),
            ),
          ),
        ],
      ),
    );
  }
}
