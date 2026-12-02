import 'package:flutter/material.dart';

import '../l10n.dart';
import '../models.dart';

/// Muestra la palabra/verbo y los campos a rellenar. Si [results] no es null,
/// la pregunta ya se comprobó y se muestra qué estaba bien o mal. Si
/// [revealed] es true, el usuario pulsó "Ver respuesta" y los campos muestran
/// la respuesta correcta.
class QuestionView extends StatelessWidget {
  final QuizItem item;
  final List<TextEditingController> controllers;
  final List<FocusNode> focusNodes;
  final List<bool>? results;
  final bool revealed;
  final VoidCallback onSubmit;

  const QuestionView({
    super.key,
    required this.item,
    required this.controllers,
    required this.focusNodes,
    required this.results,
    required this.onSubmit,
    this.revealed = false,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final n = item.fields.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          color: scheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
            child: Column(
              children: [
                Text(
                  item.prompt,
                  textAlign: TextAlign.center,
                  style: text.displaySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                if (item.hint != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    item.hint!,
                    textAlign: TextAlign.center,
                    style: text.titleMedium?.copyWith(color: scheme.onPrimaryContainer),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        for (var i = 0; i < n; i++) ...[
          _field(i, n, text),
          const SizedBox(height: 16),
        ],
      ],
    );
  }

  Widget _field(int i, int n, TextTheme text) {
    final checked = results != null;
    final ok = checked && results![i];
    final Color? color = !checked
        ? null
        : revealed
            ? Colors.orange
            : (ok ? Colors.green : Colors.red);
    final expected = item.fields[i].expected;

    return TextField(
      controller: controllers[i],
      focusNode: focusNodes[i],
      readOnly: checked,
      autocorrect: false,
      enableSuggestions: false,
      textInputAction: i < n - 1 ? TextInputAction.next : TextInputAction.done,
      onSubmitted: (_) {
        if (checked) return;
        if (i < n - 1) {
          focusNodes[i + 1].requestFocus();
        } else {
          onSubmit();
        }
      },
      style: text.titleLarge,
      decoration: InputDecoration(
        labelText: item.fields[i].label,
        border: const OutlineInputBorder(),
        filled: checked,
        fillColor: color?.withValues(alpha: 0.12),
        suffixIcon: !checked
            ? null
            : Icon(
                revealed ? Icons.visibility : (ok ? Icons.check_circle : Icons.cancel),
                color: color,
              ),
        helperText: !checked || revealed
            ? null
            : (ok ? t.correctIs(expected) : t.rightAnswerIs(expected)),
        helperStyle: TextStyle(
          color: checked && !ok ? Colors.red : null,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// "Ver respuesta" + "Comprobar", uno al lado del otro.
class CheckButtons extends StatelessWidget {
  final VoidCallback onCheck;
  final VoidCallback onReveal;
  const CheckButtons({super.key, required this.onCheck, required this.onReveal});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onReveal,
            icon: const Icon(Icons.visibility),
            label: Text(t.showAnswer),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FilledButton.icon(
            onPressed: onCheck,
            icon: const Icon(Icons.check),
            label: Text(t.check),
          ),
        ),
      ],
    );
  }
}
