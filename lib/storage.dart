import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/verbs_data.dart';
import 'data/words_data.dart';
import 'models.dart';

/// Guarda en el dispositivo lo aprendido, los verbos/palabras escritos por
/// el usuario, su idioma y la dirección de traducción.
class Repo {
  Repo._();

  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    languageNotifier.value = lang;
  }

  static String _learnedKey(Topic t) => 'learned_${t.name}';
  static String _customKey(Topic t) => 'custom_${t.name}';

  // ---------- Idioma ----------

  /// null si el usuario todavía no ha elegido idioma.
  /// null si el usuario todavía no ha elegido idioma (o eligió uno que ya
  /// no existe en la app).
  static String? get languageCode {
    final code = _prefs.getString('language');
    return kLanguages.any((l) => l.code == code) ? code : null;
  }

  static String get lang => languageCode ?? 'es';

  static Language get language => languageByCode(lang);

  /// Avisa a la app cuando cambia el idioma, para traducir toda la interfaz.
  static final languageNotifier = ValueNotifier<String>('es');

  static Future<void> setLanguage(String code) async {
    await _prefs.setString('language', code);
    languageNotifier.value = code;
  }

  // ---------- Aprendidos ----------

  static Set<String> learnedIds(Topic t) =>
      (_prefs.getStringList(_learnedKey(t)) ?? const []).toSet();

  static Future<void> markLearned(Topic t, String id) async {
    final ids = learnedIds(t)..add(id);
    await _prefs.setStringList(_learnedKey(t), ids.toList());
  }

  static Future<void> unlearn(Topic t, String id) async {
    final ids = learnedIds(t)..remove(id);
    await _prefs.setStringList(_learnedKey(t), ids.toList());
  }

  // ---------- Dirección de las palabras ----------

  static WordDirection get direction => WordDirection.values.firstWhere(
        (d) => d.name == _prefs.getString('word_direction'),
        orElse: () => WordDirection.englishToNative,
      );

  static Future<void> setDirection(WordDirection d) =>
      _prefs.setString('word_direction', d.name);

  // ---------- Verbos y palabras ----------

  static List<Map<String, dynamic>> _customRaw(Topic t) {
    final raw = _prefs.getString(_customKey(t));
    if (raw == null) return [];
    return (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
  }

  static List<Verb> _customVerbs() => _customRaw(Topic.verbs).map(Verb.fromJson).toList();
  static List<Word> _customWords() => _customRaw(Topic.words).map(Word.fromJson).toList();

  /// Todos los verbos: los incluidos más los del usuario. Si el usuario escribió
  /// uno que ya existe, sus formas mandan y los significados se combinan.
  static List<Verb> allVerbs() {
    final map = {for (final v in builtInVerbs) v.id: v};
    for (final c in _customVerbs()) {
      final old = map[c.id];
      map[c.id] = Verb(c.base, c.past, c.participle, {...?old?.meanings, ...c.meanings});
    }
    return map.values.toList()..sort((a, b) => a.id.compareTo(b.id));
  }

  /// Palabras con traducción en el idioma actual.
  static List<Word> allWords() {
    final map = {for (final w in builtInWords) w.id: w};
    for (final c in _customWords()) {
      final old = map[c.id];
      map[c.id] = Word(c.english, {...?old?.translations, ...c.translations});
    }
    return map.values.where((w) => w.translation(lang) != null).toList()
      ..sort((a, b) => a.id.compareTo(b.id));
  }

  static Future<void> addCustomVerbs(List<Verb> verbs) async {
    final map = {for (final v in _customVerbs()) v.id: v};
    for (final v in verbs) {
      final old = map[v.id];
      map[v.id] = Verb(v.base, v.past, v.participle, {...?old?.meanings, ...v.meanings});
    }
    await _prefs.setString(
        _customKey(Topic.verbs), jsonEncode(map.values.map((v) => v.toJson()).toList()));
  }

  static Future<void> addCustomWords(List<Word> words) async {
    final map = {for (final w in _customWords()) w.id: w};
    for (final w in words) {
      final old = map[w.id];
      map[w.id] = Word(w.english, {...?old?.translations, ...w.translations});
    }
    await _prefs.setString(
        _customKey(Topic.words), jsonEncode(map.values.map((w) => w.toJson()).toList()));
  }

  // ---------- Preguntas ----------

  static List<QuizItem> allItems(Topic t) => t == Topic.verbs
      ? allVerbs().map((v) => QuizItem.fromVerb(v, lang)).toList()
      : allWords().map((w) => QuizItem.fromWord(w, lang, direction)).toList();

  static List<QuizItem> learnedItems(Topic t) {
    final ids = learnedIds(t);
    return allItems(t).where((i) => ids.contains(i.id)).toList();
  }

  static List<QuizItem> newItems(Topic t) {
    final ids = learnedIds(t);
    return allItems(t).where((i) => !ids.contains(i.id)).toList();
  }

  static List<QuizItem> itemsFor(Topic t, Iterable<String> ids) {
    final wanted = ids.toSet();
    return allItems(t).where((i) => wanted.contains(i.id)).toList();
  }
}
