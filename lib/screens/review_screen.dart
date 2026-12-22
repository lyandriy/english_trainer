import 'dart:math';

import 'package:flutter/material.dart';

import '../answer_checker.dart';
import '../l10n.dart';
import '../theme.dart';
import '../models.dart';
import '../storage.dart';
import '../widgets/question_view.dart';

/// Repaso: sale al azar un elemento aprendido, sin fin, con marcador.
class ReviewScreen extends StatefulWidget {
  final Topic topic;
  const ReviewScreen({super.key, required this.topic});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final _rnd = Random();
  late final List<QuizItem> _items = Repo.learnedItems(widget.topic);
  final _controllers = List.generate(2, (_) => TextEditingController());
  final _focusNodes = List.generate(2, (_) => FocusNode());
  final _nextFocus = FocusNode();

  QuizItem? _current;
  List<bool>? _results;
  bool _revealed = false;
  int _correct = 0;
  int _total = 0;
  bool _unlearned = false;

  @override
  void initState() {
    super.initState();
    if (_items.isNotEmpty) _next();
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    _nextFocus.dispose();
    super.dispose();
  }

  void _next() {
    QuizItem pick;
    do {
      pick = _items[_rnd.nextInt(_items.length)];
    } while (_items.length > 1 && pick == _current);
    for (final c in _controllers) {
      c.clear();
    }
    setState(() {
      _current = pick;
      _results = null;
      _revealed = false;
      _unlearned = false;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNodes.first.requestFocus();
    });
  }

  void _check() {
    final fields = _current!.fields;
    if (List.generate(fields.length, (i) => _controllers[i].text.trim()).every((t) => t.isEmpty)) {
      return;
    }
    final results = [
      for (var i = 0; i < fields.length; i++)
        AnswerChecker.isCorrect(_controllers[i].text, fields[i].expected,
            lang: fields[i].lang),
    ];
    setState(() {
      _results = results;
      _total++;
      if (results.every((r) => r)) _correct++;
    });
    _focusNext();
  }

  /// Muestra la respuesta correcta; cuenta como fallo en el marcador.
  void _reveal() {
    final fields = _current!.fields;
    for (var i = 0; i < fields.length; i++) {
      _controllers[i].text = fields[i].expected;
    }
    setState(() {
      _revealed = true;
      _results = List.filled(fields.length, false);
      _total++;
    });
    _focusNext();
  }

  void _focusNext() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _nextFocus.requestFocus();
    });
  }

  Future<void> _sendBackToLearn() async {
    await Repo.unlearn(widget.topic, _current!.id);
    setState(() => _unlearned = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(t.review),
        actions: [
          // Marcador del repaso: aciertos (verde) y fallos (rojo).
          Tooltip(
            message: '${t.correctShort} $_correct · ${t.wrongShort} ${_total - _correct}',
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: AppColors.success, size: 20),
                  const SizedBox(width: 4),
                  Text('$_correct',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(width: 12),
                  const Icon(Icons.cancel, color: AppColors.error, size: 20),
                  const SizedBox(width: 4),
                  Text('${_total - _correct}',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: _items.isEmpty
            ? Center(child: Text(t.nothingLearned))
            : _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    final ok = _results?.every((r) => r);
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        QuestionView(
          item: _current!,
          controllers: _controllers,
          focusNodes: _focusNodes,
          results: _results,
          revealed: _revealed,
          onSubmit: _check,
        ),
        if (ok != null)
          Text(
            _revealed ? t.answerShown : (ok ? t.correctShort : t.wrongShort),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _revealed ? AppColors.warning : (ok ? AppColors.success : AppColors.error),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        const SizedBox(height: 12),
        SizedBox(
          height: 52,
          child: _results == null
              ? CheckButtons(onCheck: _check, onReveal: _reveal)
              : FilledButton.icon(
                  focusNode: _nextFocus,
                  onPressed: _next,
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(t.next),
                ),
        ),
        if (ok == false) ...[
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: _unlearned ? null : _sendBackToLearn,
            icon: Icon(_unlearned ? Icons.check : Icons.undo),
            label: Text(_unlearned
                ? t.removedFromList
                : t.forgotRemove),
          ),
        ],
      ],
    );
  }
}
