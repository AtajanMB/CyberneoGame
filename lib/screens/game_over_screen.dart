import 'package:cyberneo/l10n/app_localizations.dart';
import 'package:cyberneo/screens/game_screen.dart';
import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/blur_button.dart';

class GameOverScreen extends StatelessWidget {
  final GameMode gameMode;

  const GameOverScreen({
    super.key,
    required this.gameMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 40, 0, 30),
              Color.fromARGB(255, 20, 0, 40)
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color:
                      const Color.fromARGB(255, 249, 104, 104).withOpacity(0.6),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
              border: Border.all(
                  color: const Color.fromARGB(255, 253, 182, 206), width: 1.5),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppLocalizations.of(context).translate('haos_win'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontFamily: 'PixelFont',
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  AppLocalizations.of(context)
                      .translate('return_and_show_who_first'),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontFamily: 'Unbounded',
                  ),
                ),
                const SizedBox(height: 50),
                neonButton(
                  AppLocalizations.of(context)
                      .translate('replay'),
                  blueButtonColor,
                  blueButtonBackColor,
                  blueButtonBorderColor,
                  () {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => GameScreen(
                                  mode: gameMode,
                                )));
                  },
                ),
                neonButton(
                  AppLocalizations.of(context)
                      .translate('to_menu'),
                  whiteColor50,
                  const Color.fromARGB(41, 3, 3, 3),
                  whiteColor,
                  () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
