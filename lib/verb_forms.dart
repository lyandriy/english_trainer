import 'answer_checker.dart';
import 'models.dart';
import 'storage.dart';

/// Resultado de buscar un verbo: sus tres formas y si es irregular
/// (sacado de la lista) o regular (formas generadas con -ed).
class VerbLookupResult {
  final Verb verb;
  final bool irregular;
  const VerbLookupResult(this.verb, {required this.irregular});
}

class VerbForms {
  /// Busca [query] entre los verbos irregulares (incluidos los del usuario):
  /// vale cualquiera de sus formas o su significado en [lang].
  /// Si no aparece y parece una palabra inglesa, genera las formas regulares.
  static List<VerbLookupResult> lookup(String query, String lang) {
    final q = query.trim();
    if (q.isEmpty) return [];

    final found = <VerbLookupResult>[];
    for (final v in Repo.allVerbs()) {
      final byForm = AnswerChecker.isCorrect(q, v.base) ||
          AnswerChecker.isCorrect(q, v.past) ||
          AnswerChecker.isCorrect(q, v.participle);
      final meaning = v.meaning(lang);
      final byMeaning =
          meaning.isNotEmpty && AnswerChecker.isCorrect(q, meaning, lang: lang);
      if (byForm || byMeaning) found.add(VerbLookupResult(v, irregular: true));
    }
    if (found.isNotEmpty) return found;

    final base = q.toLowerCase().replaceFirst(RegExp(r'^to\s+'), '').trim();
    if (!RegExp(r'^[a-z]+$').hasMatch(base)) return [];
    final ed = regularPast(base);
    return [VerbLookupResult(Verb(base, ed, ed), irregular: false)];
  }

  /// Verbos de varias sílabas con el acento al final: doblan la consonante.
  static const _doubleFinal = {
    'admit', 'commit', 'permit', 'submit', 'omit', 'emit', 'transmit',
    'prefer', 'refer', 'confer', 'defer', 'infer', 'occur', 'recur', 'incur',
    'regret', 'control', 'patrol', 'compel', 'expel', 'propel', 'repel',
    'rebel', 'equip', 'forget', 'begin', 'upset', 'abhor', 'deter',
  };

  static final _vowels = RegExp('[aeiou]');

  /// Pasado / participio regular: work → worked, live → lived,
  /// study → studied, stop → stopped, play → played.
  static String regularPast(String v) {
    if (v.endsWith('e')) return '${v}d';
    if (v.length > 1 && v.endsWith('y') && !_vowels.hasMatch(v[v.length - 2])) {
      return '${v.substring(0, v.length - 1)}ied';
    }
    if (v.endsWith('c')) return '${v}ked'; // panic → panicked
    if (_doublesConsonant(v)) return '$v${v[v.length - 1]}ed';
    return '${v}ed';
  }

  /// Consonante-vocal-consonante al final de una sílaba tónica
  /// (stop, plan, chat…), sin contar w, x, y.
  static bool _doublesConsonant(String v) {
    if (v.length < 3) return false;
    final c1 = v[v.length - 3], vow = v[v.length - 2], c2 = v[v.length - 1];
    final cvc = !_vowels.hasMatch(c1) && _vowels.hasMatch(vow) && !_vowels.hasMatch(c2);
    if (!cvc || 'wxy'.contains(c2)) return false;
    if (_doubleFinal.contains(v)) return true;
    // Una sola sílaba: un único grupo de vocales.
    return RegExp('[aeiouy]+').allMatches(v).length == 1;
  }
}
