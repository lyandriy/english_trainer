import 'dart:math';

import 'package:flutter/material.dart';

import '../answer_checker.dart';
import '../l10n.dart';
import '../theme.dart';
import '../models.dart';
import '../storage.dart';
import '../widgets/question_view.dart';

/// Aciertos seguidos necesarios para pasar un elemento a "aprendidos".
const kRoundsToLearn = 3;

class _Entry {
  final QuizItem item;
  int streak = 0;
  _Entry(this.item);
  bool get done => streak >= kRoundsToLearn;
}

/// Sesión de aprendizaje. Cada ronda pregunta, en orden aleatorio, todos los
/// elementos que aún no están aprendidos. Un acierto suma 1; un fallo pone el
/// contador a 0. Al llegar a 3 rondas seguidas bien, se guarda como aprendido.
class PracticeScreen extends StatefulWidget {
  final Topic topic;
  final List<QuizItem> items;
  const PracticeScreen({super.key, required this.topic, required this.items});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  final _rnd = Random();
  late final List<_Entry> _entries = widget.items.map(_Entry.new).toList();
  final _controllers = List.generate(2, (_) => TextEditingController());
  final _focusNodes = List.generate(2, (_) => FocusNode());
  final _nextFocus = FocusNode();

  List<_Entry> _queue = [];
  _Entry? _current;
  int _round = 0;
  List<bool>? _results;
  bool _revealed = false;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _advance();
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

  void _advance() {
    if (_queue.isEmpty) {
      final remaining = _entries.where((e) => !e.done).toList();
      if (remaining.isEmpty) {
        setState(() => _finished = true);
        return;
      }
      remaining.shuffle(_rnd);
      // Evita que salga el mismo dos veces seguidas al cambiar de ronda.
      if (remaining.length > 1 && remaining.first == _current) {
        remaining.add(remaining.removeAt(0));
      }
      _queue = remaining;
      _round++;
    }
    for (final c in _controllers) {
      c.clear();
    }
    setState(() {
      _current = _queue.removeAt(0);
      _results = null;
      _revealed = false;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNodes.first.requestFocus();
    });
  }

  void _check() {
    final e = _current!;
    final fields = e.item.fields;
    if (List.generate(fields.length, (i) => _controllers[i].text.trim()).every((t) => t.isEmpty)) {
      return;
    }
    final results = [
      for (var i = 0; i < fields.length; i++)
        AnswerChecker.isCorrect(_controllers[i].text, fields[i].expected,
            lang: fields[i].lang),
    ];
    final ok = results.every((r) => r);
    if (ok) {
      e.streak++;
      if (e.done) Repo.markLearned(widget.topic, e.item.id);
    } else {
      e.streak = 0;
    }
    setState(() => _results = results);
    _focusNext();
  }

  /// Muestra la respuesta correcta. Cuenta como fallo: el contador vuelve a 0.
  void _reveal() {
    final e = _current!;
    final fields = e.item.fields;
    for (var i = 0; i < fields.length; i++) {
      _controllers[i].text = fields[i].expected;
    }
    e.streak = 0;
    setState(() {
      _revealed = true;
      _results = List.filled(fields.length, false);
    });
    _focusNext();
  }

  void _focusNext() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _nextFocus.requestFocus();
    });
  }

  Future<bool> _confirmExit() async {
    final res = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t.exitTitle),
        content: Text(t.exitBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(t.keepGoing)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(t.exit)),
        ],
      ),
    );
    return res ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final learnedCount = _entries.where((e) => e.done).length;
    return PopScope(
      canPop: _finished,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await _confirmExit() && context.mounted) Navigator.pop(context);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_finished ? t.sessionDone : t.round(_round)),
          actions: [
            if (!_finished)
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Text('✓ $learnedCount / ${_entries.length}'),
                ),
              ),
          ],
        ),
        body: SafeArea(child: _finished ? _buildFinished() : _buildQuestion()),
      ),
    );
  }

  Widget _buildQuestion() {
    final e = _current!;
    final totalPoints = _entries.length * kRoundsToLearn;
    final points = _entries.fold<int>(0, (s, x) => s + min(x.streak, kRoundsToLearn));
    final ok = _results?.every((r) => r);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        LinearProgressIndicator(
          value: points / totalPoints,
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
        const SizedBox(height: 16),
        _StreakDots(streak: e.streak),
        const SizedBox(height: 12),
        QuestionView(
          item: e.item,
          controllers: _controllers,
          focusNodes: _focusNodes,
          results: _results,
          revealed: _revealed,
          onSubmit: _check,
        ),
        if (ok != null)
          _Feedback(ok: ok, revealed: _revealed, streak: e.streak, label: e.item.prompt),
        const SizedBox(height: 12),
        SizedBox(
          height: 52,
          child: _results == null
              ? CheckButtons(onCheck: _check, onReveal: _reveal)
              : FilledButton.icon(
                  focusNode: _nextFocus,
                  onPressed: _advance,
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(t.next),
                ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final x in _entries)
              Chip(
                avatar: x.done
                    ? const Icon(Icons.check, color: AppColors.success, size: 18)
                    : CircleAvatar(child: Text('${x.streak}')),
                label: Text(x.item.prompt),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildFinished() {
    final text = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Icon(Icons.emoji_events, size: 96, color: AppColors.warning),
        const SizedBox(height: 16),
        Text(
          t.finished(widget.topic, _entries.length),
          textAlign: TextAlign.center,
          style: text.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(t.finishedSub, textAlign: TextAlign.center),
        const SizedBox(height: 24),
        for (final e in _entries)
          ListTile(
            leading: const Icon(Icons.check_circle, color: AppColors.success),
            title: Text(e.item.summary),
          ),
        const SizedBox(height: 24),
        FilledButton(onPressed: () => Navigator.pop(context), child: Text(t.back)),
      ],
    );
  }
}

class _StreakDots extends StatelessWidget {
  final int streak;
  const _StreakDots({required this.streak});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < kRoundsToLearn; i++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Icon(
              i < streak ? Icons.star : Icons.star_border,
              color: i < streak ? AppColors.warning : scheme.outline,
            ),
          ),
      ],
    );
  }
}

class _Feedback extends StatelessWidget {
  final bool ok;
  final bool revealed;
  final int streak;
  final String label;
  const _Feedback({
    required this.ok,
    required this.revealed,
    required this.streak,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final String msg;
    if (revealed) {
      msg = t.revealedMsg(label);
    } else if (!ok) {
      msg = t.wrongMsg(label);
    } else if (streak >= kRoundsToLearn) {
      msg = t.learnedMsg(label);
    } else {
      msg = t.correctMsg(streak, kRoundsToLearn);
    }
    final color = revealed ? AppColors.warning : (ok ? AppColors.success : AppColors.error);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Row(
        children: [
          Icon(
            revealed ? Icons.visibility : (ok ? Icons.thumb_up : Icons.error_outline),
            color: color,
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(msg, style: const TextStyle(fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }
}
