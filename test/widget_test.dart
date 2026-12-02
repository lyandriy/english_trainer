import 'package:english_trainer/answer_checker.dart';
import 'package:english_trainer/data/verbs_data.dart';
import 'package:english_trainer/data/words_data.dart';
import 'package:english_trainer/l10n.dart';
import 'package:english_trainer/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AnswerChecker (inglés)', () {
    test('acepta mayúsculas, espacios y alternativas', () {
      expect(AnswerChecker.isCorrect('  WENT ', 'went'), isTrue);
      expect(AnswerChecker.isCorrect('were', 'was/were'), isTrue);
      expect(AnswerChecker.isCorrect('was / were', 'was/were'), isTrue);
      expect(AnswerChecker.isCorrect('borrow', 'to borrow'), isTrue);
    });

    test('rechaza respuestas incorrectas o vacías', () {
      expect(AnswerChecker.isCorrect('goed', 'went'), isFalse);
      expect(AnswerChecker.isCorrect('', 'went'), isFalse);
      expect(AnswerChecker.isCorrect('was/is', 'was/were'), isFalse);
    });
  });

  group('AnswerChecker según idioma', () {
    test('español: acentos y artículos', () {
      expect(AnswerChecker.isCorrect('arbol', 'árbol', lang: 'es'), isTrue);
      expect(AnswerChecker.isCorrect('la casa', 'casa/hogar', lang: 'es'), isTrue);
      // "a" no es artículo en español: "a menudo" no se convierte en "menudo"
      expect(AnswerChecker.isCorrect('menudo', 'a menudo', lang: 'es'), isFalse);
    });

    test('francés: artículos y elisión', () {
      expect(AnswerChecker.isCorrect('arbre', "l'arbre", lang: 'fr'), isTrue);
      expect(AnswerChecker.isCorrect('l’arbre', "l'arbre", lang: 'fr'), isTrue);
      expect(AnswerChecker.isCorrect('maison', 'la maison', lang: 'fr'), isTrue);
      expect(AnswerChecker.isCorrect('soeur', 'la sœur', lang: 'fr'), isTrue);
    });

    test('alemán: artículos, mayúsculas y ß', () {
      expect(AnswerChecker.isCorrect('haus', 'das Haus', lang: 'de'), isTrue);
      expect(AnswerChecker.isCorrect('Die Strasse', 'die Straße', lang: 'de'), isTrue);
    });

    test('ucraniano: cirílico y apóstrofo', () {
      expect(AnswerChecker.isCorrect('Будинок', 'будинок', lang: 'uk'), isTrue);
      expect(AnswerChecker.isCorrect('кіт', 'будинок', lang: 'uk'), isFalse);
      expect(AnswerChecker.isCorrect('мʼясо', "м'ясо", lang: 'uk'), isTrue);
    });
  });

  test('no hay verbos ni palabras repetidos', () {
    final verbIds = builtInVerbs.map((v) => v.id).toList();
    final wordIds = builtInWords.map((w) => w.id).toList();
    expect(verbIds.toSet().length, verbIds.length);
    expect(wordIds.toSet().length, wordIds.length);
    // ignore: avoid_print
    print('Verbos: ${verbIds.length} · Palabras: ${wordIds.length}');
  });

  test('no queda el ruso y hay 6 idiomas', () {
    expect(kLanguages.map((l) => l.code), ['es', 'fr', 'de', 'it', 'pt', 'uk']);
  });

  test('cada idioma tiene su propia interfaz', () {
    for (final l in kLanguages) {
      expect(L10n.of(l.code).check, isNotEmpty);
    }
    expect(L10n.of('fr').check, 'Vérifier');
    expect(L10n.of('uk').check, 'Перевірити');
  });

  test('todos los datos tienen traducción en todos los idiomas', () {
    for (final w in builtInWords) {
      for (final l in kLanguages) {
        expect(w.translation(l.code)?.trim(), isNotEmpty, reason: '${w.english}/${l.code}');
      }
    }
    for (final v in builtInVerbs) {
      for (final l in kLanguages) {
        expect(v.meaning(l.code).trim(), isNotEmpty, reason: '${v.base}/${l.code}');
      }
    }
  });
}
