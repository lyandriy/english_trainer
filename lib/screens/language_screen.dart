import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../models.dart';
import '../storage.dart';
import 'home_screen.dart';

/// Elegir el idioma del usuario. Con [firstTime] se muestra al abrir la app
/// por primera vez y, al elegir, lleva a la pantalla de inicio.
class LanguageScreen extends StatelessWidget {
  final bool firstTime;
  const LanguageScreen({super.key, this.firstTime = false});

  Future<void> _select(BuildContext context, Language l) async {
    await Repo.setLanguage(l.code);
    if (!context.mounted) return;
    if (firstTime) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = Repo.languageCode;
    return Scaffold(
      appBar: AppBar(
        title: firstTime ? const Icon(Icons.language) : Text(t.languageTitle),
        automaticallyImplyLeading: !firstTime,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              // La primera vez aún no sabemos el idioma: se pregunta en todos.
              firstTime ? L10n.chooseLanguageAll : t.languageIntro,
              style: firstTime ? Theme.of(context).textTheme.titleMedium : null,
            ),
          ),
          for (final l in kLanguages)
            Card(
              child: ListTile(
                leading: Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: l.code == current ? AppColors.primaryGradient : null,
                    color: l.code == current ? null : AppColors.surfaceHigh,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(l.code.toUpperCase(),
                      style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.white)),
                ),
                title: Text(l.name, style: const TextStyle(fontSize: 18)),
                trailing: l.code == current
                    ? Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary)
                    : null,
                onTap: () => _select(context, l),
              ),
            ),
        ],
      ),
    );
  }
}
