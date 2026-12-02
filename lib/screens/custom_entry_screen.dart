import 'package:flutter/material.dart';

import '../l10n.dart';
import '../models.dart';
import '../storage.dart';

/// El usuario escribe sus propios verbos o palabras. Se guardan para siempre
/// y se devuelven como `List<QuizItem>` para practicarlos.
class CustomEntryScreen extends StatefulWidget {
  final Topic topic;
  final int count;
  const CustomEntryScreen({super.key, required this.topic, required this.count});

  @override
  State<CustomEntryScreen> createState() => _CustomEntryScreenState();
}

class _CustomEntryScreenState extends State<CustomEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  late final List<List<TextEditingController>> _rows = List.generate(
    widget.count,
    (_) => List.generate(_labels.length, (_) => TextEditingController()),
  );

  bool get _isVerbs => widget.topic == Topic.verbs;

  List<String> get _labels => _isVerbs
      ? [t.verbInfinitive, t.pastLabel, t.participleLabel, t.meaningOptional]
      : [t.wordInEnglish, t.translation];

  @override
  void dispose() {
    for (final row in _rows) {
      for (final c in row) {
        c.dispose();
      }
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final ids = <String>[];
    final lang = Repo.lang;
    if (_isVerbs) {
      final verbs = [
        for (final r in _rows)
          Verb(r[0].text.trim(), r[1].text.trim(), r[2].text.trim(), {
            if (r[3].text.trim().isNotEmpty) lang: r[3].text.trim(),
          }),
      ];
      await Repo.addCustomVerbs(verbs);
      ids.addAll(verbs.map((v) => v.id));
    } else {
      final words = [
        for (final r in _rows) Word(r[0].text.trim(), {lang: r[1].text.trim()}),
      ];
      await Repo.addCustomWords(words);
      ids.addAll(words.map((w) => w.id));
    }
    if (!mounted) return;
    Navigator.pop(context, Repo.itemsFor(widget.topic, ids));
  }

  @override
  Widget build(BuildContext context) {
    final optional = _isVerbs ? 3 : -1;
    return Scaffold(
      appBar: AppBar(title: Text(t.writeTitle)),
      body: Form(
        key: _formKey,
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
          itemCount: _rows.length + 1,
          itemBuilder: (_, i) {
            if (i == 0) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(t.writeHint),
              );
            }
            final row = _rows[i - 1];
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('#$i', style: const TextStyle(fontWeight: FontWeight.bold)),
                    for (var f = 0; f < _labels.length; f++)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: TextFormField(
                          controller: row[f],
                          autocorrect: false,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            labelText: _labels[f],
                            border: const OutlineInputBorder(),
                            isDense: true,
                          ),
                          validator: (v) => f != optional && (v == null || v.trim().isEmpty)
                              ? t.required
                              : null,
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _save,
        icon: const Icon(Icons.play_arrow),
        label: Text(t.saveAndStart),
      ),
    );
  }
}
