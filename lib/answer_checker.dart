/// Compara respuestas de forma tolerante y según el idioma de la respuesta:
/// ignora mayúsculas, acentos, espacios sobrantes y los artículos o
/// partículas propios de ese idioma ("the"/"to" en inglés, "le/la/l'" en
/// francés, "der/die/das" en alemán…). Funciona también con cirílico.
/// Acepta cualquiera de las alternativas separadas por "/", "," o ";".
class AnswerChecker {
  static const _accents = {
    'á': 'a', 'à': 'a', 'ä': 'a', 'â': 'a', 'ã': 'a', 'å': 'a',
    'é': 'e', 'è': 'e', 'ë': 'e', 'ê': 'e',
    'í': 'i', 'ì': 'i', 'ï': 'i', 'î': 'i',
    'ó': 'o', 'ò': 'o', 'ö': 'o', 'ô': 'o', 'õ': 'o',
    'ú': 'u', 'ù': 'u', 'ü': 'u', 'û': 'u',
    'ñ': 'n', 'ç': 'c', 'ÿ': 'y',
    'œ': 'oe', 'æ': 'ae', 'ß': 'ss',
    'ё': 'е', // ruso: ё y е se aceptan igual
    '’': "'", 'ʼ': "'", '`': "'", '´': "'",
  };

  /// Artículos y partículas que se ignoran al principio de la respuesta.
  /// Los que acaban en ' (elisión) van pegados a la palabra: l'arbre.
  static const _prefixesByLang = <String, List<String>>{
    'en': ['to', 'the', 'a', 'an'],
    'es': ['el', 'la', 'los', 'las', 'un', 'una', 'unos', 'unas'],
    'fr': ["l'", "s'", 'le', 'la', 'les', 'un', 'une', 'des', 'se'],
    'de': ['der', 'die', 'das', 'den', 'ein', 'eine', 'sich', 'zu'],
    'it': ["l'", "un'", 'il', 'lo', 'la', 'i', 'gli', 'le', 'un', 'uno', 'una'],
    'pt': ['o', 'a', 'os', 'as', 'um', 'uma'],
  };

  static final _prefixRegex = <String, RegExp>{
    for (final e in _prefixesByLang.entries)
      e.key: RegExp(
        '^(?:${e.value.map((p) => p.endsWith("'") ? RegExp.escape(p) : '${RegExp.escape(p)}\\s+').join('|')})',
      ),
  };

  static final _notAllowed = RegExp(r"[^\p{L}\p{N}' -]", unicode: true);

  static String _normalize(String s, String lang) {
    final buf = StringBuffer();
    for (final ch in s.toLowerCase().trim().split('')) {
      buf.write(_accents[ch] ?? ch);
    }
    var out = buf.toString().replaceAll(_notAllowed, '');
    out = out.replaceAll(RegExp(r'\s+'), ' ').trim();
    final prefix = _prefixRegex[lang];
    if (prefix != null) out = out.replaceFirst(prefix, '').trim();
    return out;
  }

  static Set<String> _alternatives(String s, String lang) => s
      .split(RegExp(r'[/,;]'))
      .map((a) => _normalize(a, lang))
      .where((e) => e.isNotEmpty)
      .toSet();

  /// true si todo lo que escribió el usuario es una alternativa válida.
  /// [lang] es el idioma de la respuesta ("en" para inglés).
  static bool isCorrect(String answer, String expected, {String lang = 'en'}) {
    final accepted = _alternatives(expected, lang);
    final given = _alternatives(answer, lang);
    return given.isNotEmpty && given.every(accepted.contains);
  }
}
