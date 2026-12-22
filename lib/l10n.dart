import 'models.dart';
import 'storage.dart';

/// Textos de la interfaz en el idioma elegido por el usuario.
L10n get t => L10n.of(Repo.lang);

/// Todos los textos de la app. Cada idioma es una subclase.
abstract class L10n {
  const L10n();

  static L10n of(String code) => switch (code) {
        'fr' => const _Fr(),
        'de' => const _De(),
        'it' => const _It(),
        'pt' => const _Pt(),
        'uk' => const _Uk(),
        _ => const _Es(),
      };

  /// Se muestra la primera vez, antes de saber el idioma: va en todos.
  static const chooseLanguageAll = 'Elige tu idioma · Choisis ta langue · '
      'Wähle deine Sprache · Scegli la tua lingua · Escolha o seu idioma · '
      'Обери свою мову';

  // Temas
  String topicTitle(Topic topic);
  String learnNew(Topic topic);
  String finished(Topic topic, int n);

  // Inicio e idioma
  String get homeQuestion;
  String progress(int learned, int total);
  String get languageTitle;
  String get languageIntro;

  // Menú
  String get howToPractice;
  String toLearn(int n);
  String get review;
  String inYourList(int n);
  String get nothingLearned;
  String get myList;
  String get myListSub;

  // Preparar sesión
  String get quantity;
  String get whoChooses;
  String get optRandom;
  String get optPick;
  String get optWrite;
  String get noneLeft;
  String onlyLeft(int n);
  String randomN(int n);
  String pickUpTo(int n);
  String writeN(int n);
  String get rule;

  // Elegir de la lista
  String get pickTitle;
  String get search;
  String start(int n);

  // Escribir los tuyos
  String get writeTitle;
  String get writeHint;
  String get required;
  String get saveAndStart;
  String get verbInfinitive;
  String get pastLabel;
  String get participleLabel;
  String get meaningOptional;
  String get wordInEnglish;
  String get translation;

  // Preguntas
  String get translateHint;
  String get writeInEnglish;
  String get inEnglish;
  String get englishName;
  String correctIs(String x);
  String rightAnswerIs(String x);
  String get showAnswer;
  String get check;
  String get next;

  // Sesión de aprendizaje
  String get exitTitle;
  String get exitBody;
  String get keepGoing;
  String get exit;
  String get sessionDone;
  String round(int n);
  String get finishedSub;
  String get back;
  String revealedMsg(String x);
  String wrongMsg(String x);
  String learnedMsg(String x);
  String correctMsg(int s, int total);

  // Repaso
  String get answerShown;
  String get correctShort;
  String get wrongShort;
  String get removedFromList;
  String get forgotRemove;

  // Mi lista
  String listTitle(int n);
  String removedSnack(String x);
  String get undo;
  String get removeTooltip;

  // Buscar un verbo
  String get lookupTitle;
  String get lookupSub;
  String get lookupField;
  String get lookupNotFound;
  String get baseLabel;
  String get irregularVerb;
  String get regularVerb;
  String get regularNote;
}

// ───────────────────────────── Español ─────────────────────────────
class _Es extends L10n {
  const _Es();
  @override
  String topicTitle(Topic topic) =>
      topic == Topic.verbs ? 'Verbos irregulares' : 'Palabras nuevas';
  @override
  String learnNew(Topic topic) =>
      topic == Topic.verbs ? 'Aprender verbos nuevos' : 'Aprender palabras nuevas';
  @override
  String finished(Topic topic, int n) => topic == Topic.verbs
      ? '¡Has aprendido $n ${n == 1 ? 'verbo' : 'verbos'}!'
      : '¡Has aprendido $n ${n == 1 ? 'palabra' : 'palabras'}!';
  @override
  String get homeQuestion => '¿Qué quieres aprender hoy?';
  @override
  String progress(int learned, int total) => 'Progreso: $learned / $total';
  @override
  String get languageTitle => 'Tu idioma';
  @override
  String get languageIntro => '¿Desde qué idioma aprendes inglés? La app, las traducciones '
      'y la corrección se adaptan a tu idioma. Puedes cambiarlo cuando quieras.';
  @override
  String get howToPractice => '¿Cómo quieres practicar?';
  @override
  String toLearn(int n) => 'Por aprender: $n';
  @override
  String get review => 'Repasar';
  @override
  String inYourList(int n) => 'En tu lista: $n';
  @override
  String get nothingLearned => 'Todavía no has aprendido nada aquí.';
  @override
  String get myList => 'Mi lista';
  @override
  String get myListSub => 'Consulta lo aprendido o quítalo de la lista';
  @override
  String get quantity => 'Cantidad';
  @override
  String get whoChooses => '¿Quién elige?';
  @override
  String get optRandom => 'Al azar (elige la app)';
  @override
  String get optPick => 'De la lista (elijo yo)';
  @override
  String get optWrite => 'Escribo yo';
  @override
  String get noneLeft => 'No queda nada por aprender en la lista';
  @override
  String onlyLeft(int n) => 'Solo quedan $n en la lista';
  @override
  String randomN(int n) => 'Se eligen $n al azar';
  @override
  String pickUpTo(int n) => 'Marca hasta $n';
  @override
  String writeN(int n) => 'Escribes tú $n';
  @override
  String get rule => 'Cada elemento pasa a tu lista cuando lo aciertas 3 rondas seguidas. '
      'Si fallas o miras la respuesta, su contador vuelve a 0.';
  @override
  String get pickTitle => 'Elige de la lista';
  @override
  String get search => 'Buscar…';
  @override
  String start(int n) => 'Empezar ($n)';
  @override
  String get writeTitle => 'Escribe tu lista';
  @override
  String get writeHint => 'Si hay varias respuestas válidas, sepáralas con "/" '
      '(por ejemplo: learnt/learned).';
  @override
  String get required => 'Obligatorio';
  @override
  String get saveAndStart => 'Guardar y empezar';
  @override
  String get verbInfinitive => 'Verbo (infinitivo)';
  @override
  String get pastLabel => '2ª forma (pasado simple)';
  @override
  String get participleLabel => '3ª forma (participio)';
  @override
  String get meaningOptional => 'Significado (opcional)';
  @override
  String get wordInEnglish => 'Palabra en inglés';
  @override
  String get translation => 'Traducción';
  @override
  String get translateHint => 'Escribe la traducción';
  @override
  String get writeInEnglish => 'Escríbelo en inglés';
  @override
  String get inEnglish => 'En inglés';
  @override
  String get englishName => 'Inglés';
  @override
  String correctIs(String x) => 'Correcto: $x';
  @override
  String rightAnswerIs(String x) => 'Respuesta correcta: $x';
  @override
  String get showAnswer => 'Ver respuesta';
  @override
  String get check => 'Comprobar';
  @override
  String get next => 'Siguiente';
  @override
  String get exitTitle => '¿Salir de la sesión?';
  @override
  String get exitBody =>
      'Lo que ya está aprendido se queda guardado. El progreso de lo demás se perderá.';
  @override
  String get keepGoing => 'Seguir';
  @override
  String get exit => 'Salir';
  @override
  String get sessionDone => '¡Sesión terminada!';
  @override
  String round(int n) => 'Ronda $n';
  @override
  String get finishedSub => 'Ya está todo en tu lista.';
  @override
  String get back => 'Volver';
  @override
  String revealedMsg(String x) => 'Has visto la respuesta. El contador de "$x" vuelve a 0.';
  @override
  String wrongMsg(String x) => 'Incorrecto. El contador de "$x" vuelve a 0.';
  @override
  String learnedMsg(String x) => '¡Hecho! "$x" ya está en tu lista.';
  @override
  String correctMsg(int s, int total) => '¡Correcto! $s de $total rondas.';
  @override
  String get answerShown => 'Respuesta mostrada';
  @override
  String get correctShort => '¡Correcto!';
  @override
  String get wrongShort => 'Incorrecto';
  @override
  String get removedFromList => 'Quitado de tu lista';
  @override
  String get forgotRemove => 'Lo he olvidado: quitar de mi lista';
  @override
  String listTitle(int n) => 'Mi lista ($n)';
  @override
  String removedSnack(String x) => '"$x" quitado de tu lista';
  @override
  String get undo => 'Deshacer';
  @override
  String get removeTooltip => 'Quitar de mi lista';
  @override
  String get lookupTitle => 'Buscar un verbo';
  @override
  String get lookupSub => 'Escribe un verbo y verás sus tres formas';
  @override
  String get lookupField => 'Verbo (en inglés o en español)';
  @override
  String get lookupNotFound => 'No se ha encontrado ese verbo.';
  @override
  String get baseLabel => '1ª forma (infinitivo)';
  @override
  String get irregularVerb => 'Verbo irregular';
  @override
  String get regularVerb => 'Verbo regular';
  @override
  String get regularNote => 'No está en la lista de irregulares, así que se forma '
      'añadiendo -ed. Si es un verbo poco común, comprueba la ortografía.';
}

// ───────────────────────────── Français ─────────────────────────────
class _Fr extends L10n {
  const _Fr();
  @override
  String topicTitle(Topic topic) =>
      topic == Topic.verbs ? 'Verbes irréguliers' : 'Nouveaux mots';
  @override
  String learnNew(Topic topic) =>
      topic == Topic.verbs ? 'Apprendre de nouveaux verbes' : 'Apprendre de nouveaux mots';
  @override
  String finished(Topic topic, int n) => topic == Topic.verbs
      ? 'Tu as appris $n ${n == 1 ? 'verbe' : 'verbes'} !'
      : 'Tu as appris $n ${n == 1 ? 'mot' : 'mots'} !';
  @override
  String get homeQuestion => 'Qu’est-ce que tu veux apprendre aujourd’hui ?';
  @override
  String progress(int learned, int total) => 'Progression : $learned / $total';
  @override
  String get languageTitle => 'Ta langue';
  @override
  String get languageIntro => 'Depuis quelle langue apprends-tu l’anglais ? L’appli, les '
      'traductions et la correction s’adaptent à ta langue. Tu peux la changer quand tu veux.';
  @override
  String get howToPractice => 'Comment veux-tu t’entraîner ?';
  @override
  String toLearn(int n) => 'À apprendre : $n';
  @override
  String get review => 'Réviser';
  @override
  String inYourList(int n) => 'Dans ta liste : $n';
  @override
  String get nothingLearned => 'Tu n’as encore rien appris ici.';
  @override
  String get myList => 'Ma liste';
  @override
  String get myListSub => 'Consulte ce que tu as appris ou retire-le de la liste';
  @override
  String get quantity => 'Combien ?';
  @override
  String get whoChooses => 'Qui choisit ?';
  @override
  String get optRandom => 'Au hasard (l’appli choisit)';
  @override
  String get optPick => 'Dans la liste (je choisis)';
  @override
  String get optWrite => 'Je les écris moi-même';
  @override
  String get noneLeft => 'Il ne reste rien à apprendre dans la liste';
  @override
  String onlyLeft(int n) => 'Il n’en reste que $n dans la liste';
  @override
  String randomN(int n) => 'Choix au hasard : $n';
  @override
  String pickUpTo(int n) => 'Coches-en jusqu’à $n';
  @override
  String writeN(int n) => 'Tu en écris $n';
  @override
  String get rule => 'Chaque élément passe dans ta liste quand tu le réussis 3 tours de suite. '
      'Si tu te trompes ou regardes la réponse, son compteur revient à 0.';
  @override
  String get pickTitle => 'Choisis dans la liste';
  @override
  String get search => 'Rechercher…';
  @override
  String start(int n) => 'Commencer ($n)';
  @override
  String get writeTitle => 'Écris ta liste';
  @override
  String get writeHint => 'S’il y a plusieurs réponses possibles, sépare-les par « / » '
      '(par exemple : learnt/learned).';
  @override
  String get required => 'Obligatoire';
  @override
  String get saveAndStart => 'Enregistrer et commencer';
  @override
  String get verbInfinitive => 'Verbe (infinitif)';
  @override
  String get pastLabel => '2e forme (prétérit)';
  @override
  String get participleLabel => '3e forme (participe passé)';
  @override
  String get meaningOptional => 'Sens (facultatif)';
  @override
  String get wordInEnglish => 'Mot en anglais';
  @override
  String get translation => 'Traduction';
  @override
  String get translateHint => 'Écris la traduction';
  @override
  String get writeInEnglish => 'Écris-le en anglais';
  @override
  String get inEnglish => 'En anglais';
  @override
  String get englishName => 'Anglais';
  @override
  String correctIs(String x) => 'Correct : $x';
  @override
  String rightAnswerIs(String x) => 'Bonne réponse : $x';
  @override
  String get showAnswer => 'Voir la réponse';
  @override
  String get check => 'Vérifier';
  @override
  String get next => 'Suivant';
  @override
  String get exitTitle => 'Quitter la session ?';
  @override
  String get exitBody =>
      'Ce qui est déjà appris reste enregistré. La progression du reste sera perdue.';
  @override
  String get keepGoing => 'Continuer';
  @override
  String get exit => 'Quitter';
  @override
  String get sessionDone => 'Session terminée !';
  @override
  String round(int n) => 'Tour $n';
  @override
  String get finishedSub => 'Tout est maintenant dans ta liste.';
  @override
  String get back => 'Retour';
  @override
  String revealedMsg(String x) =>
      'Tu as regardé la réponse. Le compteur de « $x » revient à 0.';
  @override
  String wrongMsg(String x) => 'Incorrect. Le compteur de « $x » revient à 0.';
  @override
  String learnedMsg(String x) => 'Bravo ! « $x » est dans ta liste.';
  @override
  String correctMsg(int s, int total) => 'Correct ! $s tour(s) sur $total.';
  @override
  String get answerShown => 'Réponse affichée';
  @override
  String get correctShort => 'Correct !';
  @override
  String get wrongShort => 'Incorrect';
  @override
  String get removedFromList => 'Retiré de ta liste';
  @override
  String get forgotRemove => 'J’ai oublié : retirer de ma liste';
  @override
  String listTitle(int n) => 'Ma liste ($n)';
  @override
  String removedSnack(String x) => '« $x » retiré de ta liste';
  @override
  String get undo => 'Annuler';
  @override
  String get removeTooltip => 'Retirer de ma liste';
  @override
  String get lookupTitle => 'Chercher un verbe';
  @override
  String get lookupSub => 'Écris un verbe pour voir ses trois formes';
  @override
  String get lookupField => 'Verbe (en anglais ou en français)';
  @override
  String get lookupNotFound => 'Verbe introuvable.';
  @override
  String get baseLabel => '1re forme (infinitif)';
  @override
  String get irregularVerb => 'Verbe irrégulier';
  @override
  String get regularVerb => 'Verbe régulier';
  @override
  String get regularNote => "Il n'est pas dans la liste des irréguliers : on ajoute -ed. "
      "Si c'est un verbe peu courant, vérifie l'orthographe.";
}

// ───────────────────────────── Deutsch ─────────────────────────────
class _De extends L10n {
  const _De();
  @override
  String topicTitle(Topic topic) =>
      topic == Topic.verbs ? 'Unregelmäßige Verben' : 'Neue Wörter';
  @override
  String learnNew(Topic topic) =>
      topic == Topic.verbs ? 'Neue Verben lernen' : 'Neue Wörter lernen';
  @override
  String finished(Topic topic, int n) => topic == Topic.verbs
      ? 'Du hast $n ${n == 1 ? 'Verb' : 'Verben'} gelernt!'
      : 'Du hast $n ${n == 1 ? 'Wort' : 'Wörter'} gelernt!';
  @override
  String get homeQuestion => 'Was möchtest du heute lernen?';
  @override
  String progress(int learned, int total) => 'Fortschritt: $learned / $total';
  @override
  String get languageTitle => 'Deine Sprache';
  @override
  String get languageIntro => 'Von welcher Sprache aus lernst du Englisch? Die App, die '
      'Übersetzungen und die Korrektur passen sich deiner Sprache an. Du kannst sie jederzeit ändern.';
  @override
  String get howToPractice => 'Wie möchtest du üben?';
  @override
  String toLearn(int n) => 'Noch zu lernen: $n';
  @override
  String get review => 'Wiederholen';
  @override
  String inYourList(int n) => 'In deiner Liste: $n';
  @override
  String get nothingLearned => 'Du hast hier noch nichts gelernt.';
  @override
  String get myList => 'Meine Liste';
  @override
  String get myListSub => 'Gelerntes ansehen oder aus der Liste entfernen';
  @override
  String get quantity => 'Wie viele?';
  @override
  String get whoChooses => 'Wer wählt aus?';
  @override
  String get optRandom => 'Zufällig (die App wählt)';
  @override
  String get optPick => 'Aus der Liste (ich wähle)';
  @override
  String get optWrite => 'Ich schreibe sie selbst';
  @override
  String get noneLeft => 'In der Liste ist nichts mehr zu lernen';
  @override
  String onlyLeft(int n) => 'Nur noch $n in der Liste';
  @override
  String randomN(int n) => 'Zufällige Auswahl: $n';
  @override
  String pickUpTo(int n) => 'Wähle bis zu $n aus';
  @override
  String writeN(int n) => 'Du schreibst $n selbst';
  @override
  String get rule => 'Jedes Element kommt in deine Liste, wenn du es 3 Runden hintereinander '
      'richtig hast. Bei einem Fehler oder wenn du die Antwort ansiehst, fällt sein Zähler auf 0.';
  @override
  String get pickTitle => 'Aus der Liste wählen';
  @override
  String get search => 'Suchen…';
  @override
  String start(int n) => 'Starten ($n)';
  @override
  String get writeTitle => 'Schreib deine Liste';
  @override
  String get writeHint => 'Wenn mehrere Antworten richtig sind, trenne sie mit „/“ '
      '(zum Beispiel: learnt/learned).';
  @override
  String get required => 'Pflichtfeld';
  @override
  String get saveAndStart => 'Speichern und starten';
  @override
  String get verbInfinitive => 'Verb (Infinitiv)';
  @override
  String get pastLabel => '2. Form (Simple Past)';
  @override
  String get participleLabel => '3. Form (Partizip Perfekt)';
  @override
  String get meaningOptional => 'Bedeutung (optional)';
  @override
  String get wordInEnglish => 'Wort auf Englisch';
  @override
  String get translation => 'Übersetzung';
  @override
  String get translateHint => 'Schreib die Übersetzung';
  @override
  String get writeInEnglish => 'Schreib es auf Englisch';
  @override
  String get inEnglish => 'Auf Englisch';
  @override
  String get englishName => 'Englisch';
  @override
  String correctIs(String x) => 'Richtig: $x';
  @override
  String rightAnswerIs(String x) => 'Richtige Antwort: $x';
  @override
  String get showAnswer => 'Antwort zeigen';
  @override
  String get check => 'Prüfen';
  @override
  String get next => 'Weiter';
  @override
  String get exitTitle => 'Sitzung verlassen?';
  @override
  String get exitBody =>
      'Bereits Gelerntes bleibt gespeichert. Der Fortschritt beim Rest geht verloren.';
  @override
  String get keepGoing => 'Weitermachen';
  @override
  String get exit => 'Verlassen';
  @override
  String get sessionDone => 'Sitzung beendet!';
  @override
  String round(int n) => 'Runde $n';
  @override
  String get finishedSub => 'Jetzt ist alles in deiner Liste.';
  @override
  String get back => 'Zurück';
  @override
  String revealedMsg(String x) =>
      'Du hast die Antwort angesehen. Der Zähler von „$x“ fällt auf 0.';
  @override
  String wrongMsg(String x) => 'Falsch. Der Zähler von „$x“ fällt auf 0.';
  @override
  String learnedMsg(String x) => 'Geschafft! „$x“ ist jetzt in deiner Liste.';
  @override
  String correctMsg(int s, int total) => 'Richtig! $s von $total Runden.';
  @override
  String get answerShown => 'Antwort angezeigt';
  @override
  String get correctShort => 'Richtig!';
  @override
  String get wrongShort => 'Falsch';
  @override
  String get removedFromList => 'Aus deiner Liste entfernt';
  @override
  String get forgotRemove => 'Vergessen: aus meiner Liste entfernen';
  @override
  String listTitle(int n) => 'Meine Liste ($n)';
  @override
  String removedSnack(String x) => '„$x“ aus deiner Liste entfernt';
  @override
  String get undo => 'Rückgängig';
  @override
  String get removeTooltip => 'Aus meiner Liste entfernen';
  @override
  String get lookupTitle => 'Verb nachschlagen';
  @override
  String get lookupSub => 'Gib ein Verb ein und sieh seine drei Formen';
  @override
  String get lookupField => 'Verb (auf Englisch oder Deutsch)';
  @override
  String get lookupNotFound => 'Dieses Verb wurde nicht gefunden.';
  @override
  String get baseLabel => '1. Form (Infinitiv)';
  @override
  String get irregularVerb => 'Unregelmäßiges Verb';
  @override
  String get regularVerb => 'Regelmäßiges Verb';
  @override
  String get regularNote => 'Nicht in der Liste der unregelmäßigen Verben, also wird -ed '
      'angehängt. Prüfe bei seltenen Verben die Schreibweise.';
}

// ───────────────────────────── Italiano ─────────────────────────────
class _It extends L10n {
  const _It();
  @override
  String topicTitle(Topic topic) =>
      topic == Topic.verbs ? 'Verbi irregolari' : 'Parole nuove';
  @override
  String learnNew(Topic topic) =>
      topic == Topic.verbs ? 'Impara nuovi verbi' : 'Impara nuove parole';
  @override
  String finished(Topic topic, int n) => topic == Topic.verbs
      ? 'Hai imparato $n ${n == 1 ? 'verbo' : 'verbi'}!'
      : 'Hai imparato $n ${n == 1 ? 'parola' : 'parole'}!';
  @override
  String get homeQuestion => 'Cosa vuoi imparare oggi?';
  @override
  String progress(int learned, int total) => 'Progressi: $learned / $total';
  @override
  String get languageTitle => 'La tua lingua';
  @override
  String get languageIntro => 'Da quale lingua impari l’inglese? L’app, le traduzioni e la '
      'correzione si adattano alla tua lingua. Puoi cambiarla quando vuoi.';
  @override
  String get howToPractice => 'Come vuoi esercitarti?';
  @override
  String toLearn(int n) => 'Da imparare: $n';
  @override
  String get review => 'Ripassa';
  @override
  String inYourList(int n) => 'Nella tua lista: $n';
  @override
  String get nothingLearned => 'Non hai ancora imparato niente qui.';
  @override
  String get myList => 'La mia lista';
  @override
  String get myListSub => 'Consulta ciò che hai imparato o toglilo dalla lista';
  @override
  String get quantity => 'Quantità';
  @override
  String get whoChooses => 'Chi sceglie?';
  @override
  String get optRandom => 'A caso (sceglie l’app)';
  @override
  String get optPick => 'Dalla lista (scelgo io)';
  @override
  String get optWrite => 'Scrivo io';
  @override
  String get noneLeft => 'Non resta niente da imparare nella lista';
  @override
  String onlyLeft(int n) => 'Ne restano solo $n nella lista';
  @override
  String randomN(int n) => 'Scelta casuale: $n';
  @override
  String pickUpTo(int n) => 'Selezionane fino a $n';
  @override
  String writeN(int n) => 'Ne scrivi $n tu';
  @override
  String get rule => 'Ogni elemento entra nella tua lista quando lo indovini per 3 turni di fila. '
      'Se sbagli o guardi la risposta, il suo contatore torna a 0.';
  @override
  String get pickTitle => 'Scegli dalla lista';
  @override
  String get search => 'Cerca…';
  @override
  String start(int n) => 'Inizia ($n)';
  @override
  String get writeTitle => 'Scrivi la tua lista';
  @override
  String get writeHint => 'Se ci sono più risposte valide, separale con "/" '
      '(ad esempio: learnt/learned).';
  @override
  String get required => 'Obbligatorio';
  @override
  String get saveAndStart => 'Salva e inizia';
  @override
  String get verbInfinitive => 'Verbo (infinito)';
  @override
  String get pastLabel => '2ª forma (passato semplice)';
  @override
  String get participleLabel => '3ª forma (participio passato)';
  @override
  String get meaningOptional => 'Significato (facoltativo)';
  @override
  String get wordInEnglish => 'Parola in inglese';
  @override
  String get translation => 'Traduzione';
  @override
  String get translateHint => 'Scrivi la traduzione';
  @override
  String get writeInEnglish => 'Scrivilo in inglese';
  @override
  String get inEnglish => 'In inglese';
  @override
  String get englishName => 'Inglese';
  @override
  String correctIs(String x) => 'Giusto: $x';
  @override
  String rightAnswerIs(String x) => 'Risposta giusta: $x';
  @override
  String get showAnswer => 'Vedi risposta';
  @override
  String get check => 'Controlla';
  @override
  String get next => 'Avanti';
  @override
  String get exitTitle => 'Uscire dalla sessione?';
  @override
  String get exitBody =>
      'Ciò che hai già imparato resta salvato. I progressi del resto andranno persi.';
  @override
  String get keepGoing => 'Continua';
  @override
  String get exit => 'Esci';
  @override
  String get sessionDone => 'Sessione finita!';
  @override
  String round(int n) => 'Turno $n';
  @override
  String get finishedSub => 'Ora è tutto nella tua lista.';
  @override
  String get back => 'Indietro';
  @override
  String revealedMsg(String x) => 'Hai guardato la risposta. Il contatore di "$x" torna a 0.';
  @override
  String wrongMsg(String x) => 'Sbagliato. Il contatore di "$x" torna a 0.';
  @override
  String learnedMsg(String x) => 'Fatto! "$x" è nella tua lista.';
  @override
  String correctMsg(int s, int total) => 'Giusto! $s turni su $total.';
  @override
  String get answerShown => 'Risposta mostrata';
  @override
  String get correctShort => 'Giusto!';
  @override
  String get wrongShort => 'Sbagliato';
  @override
  String get removedFromList => 'Tolto dalla tua lista';
  @override
  String get forgotRemove => 'L’ho dimenticato: togli dalla mia lista';
  @override
  String listTitle(int n) => 'La mia lista ($n)';
  @override
  String removedSnack(String x) => '"$x" tolto dalla tua lista';
  @override
  String get undo => 'Annulla';
  @override
  String get removeTooltip => 'Togli dalla mia lista';
  @override
  String get lookupTitle => 'Cerca un verbo';
  @override
  String get lookupSub => 'Scrivi un verbo e vedrai le sue tre forme';
  @override
  String get lookupField => 'Verbo (in inglese o in italiano)';
  @override
  String get lookupNotFound => 'Verbo non trovato.';
  @override
  String get baseLabel => '1ª forma (infinito)';
  @override
  String get irregularVerb => 'Verbo irregolare';
  @override
  String get regularVerb => 'Verbo regolare';
  @override
  String get regularNote => "Non è nella lista degli irregolari, quindi si aggiunge -ed. "
      "Se è un verbo poco comune, controlla l'ortografia.";
}

// ───────────────────────────── Português ─────────────────────────────
class _Pt extends L10n {
  const _Pt();
  @override
  String topicTitle(Topic topic) =>
      topic == Topic.verbs ? 'Verbos irregulares' : 'Palavras novas';
  @override
  String learnNew(Topic topic) =>
      topic == Topic.verbs ? 'Aprender verbos novos' : 'Aprender palavras novas';
  @override
  String finished(Topic topic, int n) => topic == Topic.verbs
      ? 'Você aprendeu $n ${n == 1 ? 'verbo' : 'verbos'}!'
      : 'Você aprendeu $n ${n == 1 ? 'palavra' : 'palavras'}!';
  @override
  String get homeQuestion => 'O que você quer aprender hoje?';
  @override
  String progress(int learned, int total) => 'Progresso: $learned / $total';
  @override
  String get languageTitle => 'Seu idioma';
  @override
  String get languageIntro => 'A partir de qual idioma você aprende inglês? O app, as traduções '
      'e a correção se adaptam ao seu idioma. Você pode mudá-lo quando quiser.';
  @override
  String get howToPractice => 'Como você quer praticar?';
  @override
  String toLearn(int n) => 'Para aprender: $n';
  @override
  String get review => 'Revisar';
  @override
  String inYourList(int n) => 'Na sua lista: $n';
  @override
  String get nothingLearned => 'Você ainda não aprendeu nada aqui.';
  @override
  String get myList => 'Minha lista';
  @override
  String get myListSub => 'Veja o que aprendeu ou tire da lista';
  @override
  String get quantity => 'Quantidade';
  @override
  String get whoChooses => 'Quem escolhe?';
  @override
  String get optRandom => 'Ao acaso (o app escolhe)';
  @override
  String get optPick => 'Da lista (eu escolho)';
  @override
  String get optWrite => 'Eu escrevo';
  @override
  String get noneLeft => 'Não há mais nada para aprender na lista';
  @override
  String onlyLeft(int n) => 'Só restam $n na lista';
  @override
  String randomN(int n) => 'Escolha aleatória: $n';
  @override
  String pickUpTo(int n) => 'Marque até $n';
  @override
  String writeN(int n) => 'Você escreve $n';
  @override
  String get rule => 'Cada item vai para a sua lista quando você acerta 3 rodadas seguidas. '
      'Se errar ou olhar a resposta, o contador volta a 0.';
  @override
  String get pickTitle => 'Escolha da lista';
  @override
  String get search => 'Buscar…';
  @override
  String start(int n) => 'Começar ($n)';
  @override
  String get writeTitle => 'Escreva sua lista';
  @override
  String get writeHint => 'Se houver várias respostas válidas, separe-as com "/" '
      '(por exemplo: learnt/learned).';
  @override
  String get required => 'Obrigatório';
  @override
  String get saveAndStart => 'Salvar e começar';
  @override
  String get verbInfinitive => 'Verbo (infinitivo)';
  @override
  String get pastLabel => '2ª forma (passado simples)';
  @override
  String get participleLabel => '3ª forma (particípio)';
  @override
  String get meaningOptional => 'Significado (opcional)';
  @override
  String get wordInEnglish => 'Palavra em inglês';
  @override
  String get translation => 'Tradução';
  @override
  String get translateHint => 'Escreva a tradução';
  @override
  String get writeInEnglish => 'Escreva em inglês';
  @override
  String get inEnglish => 'Em inglês';
  @override
  String get englishName => 'Inglês';
  @override
  String correctIs(String x) => 'Certo: $x';
  @override
  String rightAnswerIs(String x) => 'Resposta certa: $x';
  @override
  String get showAnswer => 'Ver resposta';
  @override
  String get check => 'Verificar';
  @override
  String get next => 'Próximo';
  @override
  String get exitTitle => 'Sair da sessão?';
  @override
  String get exitBody =>
      'O que já foi aprendido fica salvo. O progresso do resto será perdido.';
  @override
  String get keepGoing => 'Continuar';
  @override
  String get exit => 'Sair';
  @override
  String get sessionDone => 'Sessão concluída!';
  @override
  String round(int n) => 'Rodada $n';
  @override
  String get finishedSub => 'Agora está tudo na sua lista.';
  @override
  String get back => 'Voltar';
  @override
  String revealedMsg(String x) => 'Você viu a resposta. O contador de "$x" volta a 0.';
  @override
  String wrongMsg(String x) => 'Errado. O contador de "$x" volta a 0.';
  @override
  String learnedMsg(String x) => 'Pronto! "$x" está na sua lista.';
  @override
  String correctMsg(int s, int total) => 'Certo! $s de $total rodadas.';
  @override
  String get answerShown => 'Resposta mostrada';
  @override
  String get correctShort => 'Certo!';
  @override
  String get wrongShort => 'Errado';
  @override
  String get removedFromList => 'Removido da sua lista';
  @override
  String get forgotRemove => 'Esqueci: tirar da minha lista';
  @override
  String listTitle(int n) => 'Minha lista ($n)';
  @override
  String removedSnack(String x) => '"$x" removido da sua lista';
  @override
  String get undo => 'Desfazer';
  @override
  String get removeTooltip => 'Tirar da minha lista';
  @override
  String get lookupTitle => 'Procurar um verbo';
  @override
  String get lookupSub => 'Escreva um verbo e veja as suas três formas';
  @override
  String get lookupField => 'Verbo (em inglês ou em português)';
  @override
  String get lookupNotFound => 'Verbo não encontrado.';
  @override
  String get baseLabel => '1ª forma (infinitivo)';
  @override
  String get irregularVerb => 'Verbo irregular';
  @override
  String get regularVerb => 'Verbo regular';
  @override
  String get regularNote => 'Não está na lista dos irregulares, por isso acrescenta-se -ed. '
      'Se for um verbo pouco comum, verifique a ortografia.';
}

// ───────────────────────────── Українська ─────────────────────────────
class _Uk extends L10n {
  const _Uk();
  @override
  String topicTitle(Topic topic) =>
      topic == Topic.verbs ? 'Неправильні дієслова' : 'Нові слова';
  @override
  String learnNew(Topic topic) =>
      topic == Topic.verbs ? 'Вивчати нові дієслова' : 'Вивчати нові слова';
  @override
  String finished(Topic topic, int n) => 'Чудово! Вивчено: $n';
  @override
  String get homeQuestion => 'Що ти хочеш вивчити сьогодні?';
  @override
  String progress(int learned, int total) => 'Прогрес: $learned / $total';
  @override
  String get languageTitle => 'Твоя мова';
  @override
  String get languageIntro => 'З якої мови ти вивчаєш англійську? Застосунок, переклади та '
      'перевірка підлаштовуються під твою мову. Її можна змінити будь-коли.';
  @override
  String get howToPractice => 'Як ти хочеш тренуватися?';
  @override
  String toLearn(int n) => 'Ще вивчити: $n';
  @override
  String get review => 'Повторити';
  @override
  String inYourList(int n) => 'У твоєму списку: $n';
  @override
  String get nothingLearned => 'Тут ще нічого не вивчено.';
  @override
  String get myList => 'Мій список';
  @override
  String get myListSub => 'Переглянь вивчене або прибери його зі списку';
  @override
  String get quantity => 'Скільки?';
  @override
  String get whoChooses => 'Хто обирає?';
  @override
  String get optRandom => 'Випадково (обирає застосунок)';
  @override
  String get optPick => 'Зі списку (обираю я)';
  @override
  String get optWrite => 'Написати власні';
  @override
  String get noneLeft => 'У списку більше нічого вивчати';
  @override
  String onlyLeft(int n) => 'У списку залишилося лише $n';
  @override
  String randomN(int n) => 'Випадковий вибір: $n';
  @override
  String pickUpTo(int n) => 'Познач до $n';
  @override
  String writeN(int n) => 'Ти пишеш: $n';
  @override
  String get rule => 'Кожен елемент потрапляє до твого списку, коли ти правильно відповідаєш '
      '3 раунди поспіль. Якщо помилишся або подивишся відповідь, лічильник повертається до 0.';
  @override
  String get pickTitle => 'Обери зі списку';
  @override
  String get search => 'Пошук…';
  @override
  String start(int n) => 'Почати ($n)';
  @override
  String get writeTitle => 'Напиши свій список';
  @override
  String get writeHint => 'Якщо правильних відповідей кілька, розділи їх знаком «/» '
      '(наприклад: learnt/learned).';
  @override
  String get required => 'Обовʼязково';
  @override
  String get saveAndStart => 'Зберегти й почати';
  @override
  String get verbInfinitive => 'Дієслово (інфінітив)';
  @override
  String get pastLabel => '2-га форма (Past Simple)';
  @override
  String get participleLabel => '3-тя форма (Past Participle)';
  @override
  String get meaningOptional => 'Значення (необовʼязково)';
  @override
  String get wordInEnglish => 'Слово англійською';
  @override
  String get translation => 'Переклад';
  @override
  String get translateHint => 'Напиши переклад';
  @override
  String get writeInEnglish => 'Напиши англійською';
  @override
  String get inEnglish => 'Англійською';
  @override
  String get englishName => 'Англійська';
  @override
  String correctIs(String x) => 'Правильно: $x';
  @override
  String rightAnswerIs(String x) => 'Правильна відповідь: $x';
  @override
  String get showAnswer => 'Показати відповідь';
  @override
  String get check => 'Перевірити';
  @override
  String get next => 'Далі';
  @override
  String get exitTitle => 'Вийти із сесії?';
  @override
  String get exitBody => 'Уже вивчене залишиться збереженим. Прогрес решти буде втрачено.';
  @override
  String get keepGoing => 'Продовжити';
  @override
  String get exit => 'Вийти';
  @override
  String get sessionDone => 'Сесію завершено!';
  @override
  String round(int n) => 'Раунд $n';
  @override
  String get finishedSub => 'Тепер усе у твоєму списку.';
  @override
  String get back => 'Назад';
  @override
  String revealedMsg(String x) => 'Відповідь показано. Лічильник «$x» повертається до 0.';
  @override
  String wrongMsg(String x) => 'Неправильно. Лічильник «$x» повертається до 0.';
  @override
  String learnedMsg(String x) => 'Готово! «$x» тепер у твоєму списку.';
  @override
  String correctMsg(int s, int total) => 'Правильно! Раундів: $s з $total.';
  @override
  String get answerShown => 'Відповідь показано';
  @override
  String get correctShort => 'Правильно!';
  @override
  String get wrongShort => 'Неправильно';
  @override
  String get removedFromList => 'Прибрано з твого списку';
  @override
  String get forgotRemove => 'Забуто: прибрати з мого списку';
  @override
  String listTitle(int n) => 'Мій список ($n)';
  @override
  String removedSnack(String x) => '«$x» прибрано з твого списку';
  @override
  String get undo => 'Скасувати';
  @override
  String get removeTooltip => 'Прибрати з мого списку';
  @override
  String get lookupTitle => 'Знайти дієслово';
  @override
  String get lookupSub => 'Напиши дієслово й побач його три форми';
  @override
  String get lookupField => 'Дієслово (англійською чи українською)';
  @override
  String get lookupNotFound => 'Такого дієслова не знайдено.';
  @override
  String get baseLabel => '1-ша форма (інфінітив)';
  @override
  String get irregularVerb => 'Неправильне дієслово';
  @override
  String get regularVerb => 'Правильне дієслово';
  @override
  String get regularNote => 'Його немає в списку неправильних, тому додається -ed. '
      'Якщо це рідкісне дієслово, перевір написання.';
}
