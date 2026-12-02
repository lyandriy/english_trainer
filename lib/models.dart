import 'l10n.dart';

/// Qué se está aprendiendo.
enum Topic { verbs, words }

/// Dirección de traducción para las palabras.
enum WordDirection { englishToNative, nativeToEnglish }

/// Idioma del usuario (desde el que aprende inglés).
class Language {
  final String code;
  final String name;
  const Language(this.code, this.name);
}

/// Idiomas disponibles. El orden coincide con las columnas de los datos.
const kLanguages = <Language>[
  Language('es', 'Español'),
  Language('fr', 'Français'),
  Language('de', 'Deutsch'),
  Language('it', 'Italiano'),
  Language('pt', 'Português'),
  Language('uk', 'Українська'),
];

Language languageByCode(String code) =>
    kLanguages.firstWhere((l) => l.code == code, orElse: () => kLanguages.first);

Map<String, String> _stringMap(Object? raw) =>
    raw is Map ? raw.map((k, v) => MapEntry(k as String, v as String)) : {};

/// Verbo irregular. Las formas pueden tener alternativas separadas por "/",
/// por ejemplo "was/were" o "learnt/learned".
class Verb {
  final String base;
  final String past;
  final String participle;

  /// Significado por código de idioma.
  final Map<String, String> meanings;

  const Verb(this.base, this.past, this.participle, [this.meanings = const {}]);

  String get id => base.trim().toLowerCase();

  String meaning(String lang) => meanings[lang] ?? '';

  Map<String, dynamic> toJson() =>
      {'base': base, 'past': past, 'participle': participle, 'meanings': meanings};

  factory Verb.fromJson(Map<String, dynamic> j) => Verb(
        j['base'] as String,
        j['past'] as String,
        j['participle'] as String,
        j['meanings'] != null
            ? _stringMap(j['meanings'])
            // formato antiguo: un solo significado en español
            : {if ((j['meaning'] as String? ?? '').isNotEmpty) 'es': j['meaning'] as String},
      );
}

/// Palabra con sus traducciones. Cada traducción puede tener alternativas
/// separadas por "/", por ejemplo "casa/hogar".
class Word {
  final String english;

  /// Traducción por código de idioma.
  final Map<String, String> translations;

  const Word(this.english, this.translations);

  String get id => english.trim().toLowerCase();

  String? translation(String lang) => translations[lang];

  Map<String, dynamic> toJson() => {'english': english, 'translations': translations};

  factory Word.fromJson(Map<String, dynamic> j) => Word(
        j['english'] as String,
        j['translations'] != null
            ? _stringMap(j['translations'])
            // formato antiguo: traducción única en español
            : {'es': j['translation'] as String},
      );
}

/// Un campo que el usuario tiene que rellenar. [lang] es el idioma en el que
/// se escribe la respuesta ("en" para inglés), y sirve para corregir.
class AnswerField {
  final String label;
  final String expected;
  final String lang;
  const AnswerField(this.label, this.expected, this.lang);
}

/// Una pregunta genérica: sirve tanto para verbos como para palabras.
class QuizItem {
  final String id;
  final String prompt;
  final String? hint;
  final List<AnswerField> fields;
  final String summary;

  const QuizItem({
    required this.id,
    required this.prompt,
    required this.fields,
    required this.summary,
    this.hint,
  });

  factory QuizItem.fromVerb(Verb v, String lang) {
    final meaning = v.meaning(lang);
    return QuizItem(
      id: v.id,
      prompt: v.base,
      hint: meaning.isEmpty ? null : meaning,
      fields: [
        AnswerField(t.pastLabel, v.past, 'en'),
        AnswerField(t.participleLabel, v.participle, 'en'),
      ],
      summary: '${v.base} – ${v.past} – ${v.participle}'
          '${meaning.isEmpty ? '' : '  ($meaning)'}',
    );
  }

  /// Solo se llama con palabras que tienen traducción en [lang].
  factory QuizItem.fromWord(Word w, String lang, WordDirection d) {
    final tr = w.translation(lang)!;
    return d == WordDirection.englishToNative
        ? QuizItem(
            id: w.id,
            prompt: w.english,
            hint: t.translateHint,
            fields: [AnswerField(t.translation, tr, lang)],
            summary: '${w.english} = $tr',
          )
        : QuizItem(
            id: w.id,
            prompt: tr,
            hint: t.writeInEnglish,
            fields: [AnswerField(t.inEnglish, w.english, 'en')],
            summary: '${w.english} = $tr',
          );
  }
}
