import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'models.dart';
import 'screens/home_screen.dart';
import 'screens/language_screen.dart';
import 'storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Repo.init();
  runApp(EnglishTrainerApp(firstTime: Repo.languageCode == null));
}

class EnglishTrainerApp extends StatelessWidget {
  final bool firstTime;
  const EnglishTrainerApp({super.key, required this.firstTime});

  @override
  Widget build(BuildContext context) {
    // Al cambiar el idioma se reconstruye la app entera en el nuevo idioma
    // (incluidos los textos propios de Flutter: diálogos, copiar/pegar…).
    return ValueListenableBuilder<String>(
      valueListenable: Repo.languageNotifier,
      builder: (context, lang, _) => MaterialApp(
        title: 'English Trainer',
        debugShowCheckedModeBanner: false,
        locale: Locale(lang),
        supportedLocales: [for (final l in kLanguages) Locale(l.code)],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
        darkTheme: ThemeData(
          colorSchemeSeed: Colors.indigo,
          brightness: Brightness.dark,
          useMaterial3: true,
        ),
        home: firstTime ? const LanguageScreen(firstTime: true) : const HomeScreen(),
      ),
    );
  }
}
