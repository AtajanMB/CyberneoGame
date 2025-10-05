import 'package:cyberneo/l10n/app_localizations.dart';
import 'package:cyberneo/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get_storage/get_storage.dart';
// import 'package:get_storage/get_storage.dart';
import 'screens/loading_screen.dart';
import 'screens/main_screen.dart';
import 'screens/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const GameApp());
}

class GameApp extends StatefulWidget {
  const GameApp({super.key});

  @override
  State<GameApp> createState() => _GameAppState();
}

class _GameAppState extends State<GameApp> {
   Locale _locale = const Locale('ru'); // По умолчанию русский

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _setLocaleFromSystem();
  }

  void _setLocaleFromSystem() {
    Locale systemLocale = WidgetsBinding.instance.platformDispatcher.locale;
    List<String> supportedLanguages = ['en', 'ru'];

    setState(() {
      _locale = supportedLanguages.contains(systemLocale.languageCode)
          ? systemLocale
          : const Locale('ru');
    });
  }


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: _locale,
      supportedLocales: const [
        Locale('en', ''), // Английский
        Locale('ru', ''), // Русский
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      initialRoute: '/',
      routes: {
        '/': (context) => const LoadingScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/main': (context) => const MainScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
