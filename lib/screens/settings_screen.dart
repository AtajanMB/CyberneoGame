import 'package:cyberneo/constants.dart';
import 'package:cyberneo/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../widgets/blur_button.dart';

class SettingsScreen extends StatelessWidget {
  final String privacyUrl = 'https://google.com';
  final String termsUrl = 'https://google.com';

  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        padding: const EdgeInsets.fromLTRB(25, 100, 25, 50),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Center(
              child: Text(
                AppLocalizations.of(context).translate('settings'),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'PixelFont',
                ),
              ),
            ),
            const SizedBox(height: 50),
            settingsItem(AppLocalizations.of(context).translate('confidentiality'), 'assets/icons/lock.svg', () {
              _openUrl(privacyUrl);
            }),
            const SizedBox(height: 20),
            settingsItem(AppLocalizations.of(context).translate('terms_of_using'), 'assets/icons/user.svg', () {
              _openUrl(termsUrl);
            }),
            const SizedBox(height: 20),
            settingsItem(
                AppLocalizations.of(context).translate('Оценить'), 'assets/icons/star.svg', () => _openRating(context)),
            const Spacer(),
            neonButton(
              AppLocalizations.of(context).translate('to_menu'),
              whiteColor50,
              const Color.fromARGB(41, 3, 3, 3),
              whiteColor,
              () {
                Navigator.pop(context); // Главный экран
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget settingsItem(String text, String iconPath, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 16,
                fontFamily: 'Unbounded',
              ),
            ),
          ),
          SvgPicture.asset(iconPath, width: 24, color: Colors.white),
        ],
      ),
    );
  }

  void _openUrl(String url) async {
    await InAppBrowser.openWithSystemBrowser(url: WebUri(url));
  }

  void _openRating(BuildContext context) async {
    const bundleId = 'com.example.cyberneo';
    const playStoreUrl =
        'https://play.google.com/store/apps/details?id=$bundleId';
    _openUrl(playStoreUrl);
  }
}
